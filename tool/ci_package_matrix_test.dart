import 'dart:io';

import 'package:test/test.dart';
import 'package:yaml/yaml.dart';

import 'lane_surface.dart';
import 'test_support.dart';
import 'wrap_lanes.dart';

/// Violations in `RELEASE.md`'s `for pkg in ...; do` loops against
/// [workspacePackages].
List<String> releaseChecklistLoopViolations(
  String releaseMd,
  Set<String> workspacePackages,
) {
  final matches = RegExp(
    r'for pkg in ([^;]+); do',
  ).allMatches(releaseMd).toList();
  if (matches.isEmpty) {
    return ['RELEASE.md has no `for pkg in ...; do` loops'];
  }
  final violations = <String>[];
  for (var i = 0; i < matches.length; i++) {
    final listed = matches[i]
        .group(1)!
        .trim()
        .split(RegExp(r'\s+'))
        .where((s) => s.isNotEmpty)
        .toSet();
    final missing = workspacePackages.difference(listed).toList()..sort();
    final extra = listed.difference(workspacePackages).toList()..sort();
    if (missing.isNotEmpty) {
      violations.add(
        'RELEASE.md loop #${i + 1} omits workspace package(s): '
        '${missing.join(', ')}',
      );
    }
    if (extra.isNotEmpty) {
      violations.add(
        'RELEASE.md loop #${i + 1} names unknown package(s): '
        '${extra.join(', ')}',
      );
    }
  }
  return violations;
}

/// Violations in `tool/hook_lib.sh`'s `HOOK_HANDWRITTEN_PACKAGES` array:
/// together with [lanePackages] (from `tool/providers.yaml`), it must
/// partition [workspacePackages].
List<String> hookHandwrittenPackagesViolations(
  String hookLibSh,
  Set<String> workspacePackages,
  Set<String> lanePackages,
) {
  final match = RegExp(
    r'HOOK_HANDWRITTEN_PACKAGES=\(([^)]*)\)',
    dotAll: true,
  ).firstMatch(hookLibSh);
  if (match == null) {
    return ['tool/hook_lib.sh has no HOOK_HANDWRITTEN_PACKAGES=(...) array'];
  }
  final handwritten = <String>{};
  for (final raw in match.group(1)!.split(RegExp(r'\s+'))) {
    final trimmed = raw.trim();
    if (trimmed.isEmpty) continue;
    handwritten.add(trimmed.split('/').last);
  }
  final violations = <String>[];
  final overlap = handwritten.intersection(lanePackages).toList()..sort();
  if (overlap.isNotEmpty) {
    violations.add(
      'HOOK_HANDWRITTEN_PACKAGES overlaps provider lane package(s): '
      '${overlap.join(', ')}',
    );
  }
  final union = {...handwritten, ...lanePackages};
  final missing = workspacePackages.difference(union).toList()..sort();
  if (missing.isNotEmpty) {
    violations.add(
      'HOOK_HANDWRITTEN_PACKAGES + providers.yaml omits workspace package(s): '
      '${missing.join(', ')}',
    );
  }
  final extra = union.difference(workspacePackages).toList()..sort();
  if (extra.isNotEmpty) {
    violations.add(
      'HOOK_HANDWRITTEN_PACKAGES + providers.yaml names unknown package(s): '
      '${extra.join(', ')}',
    );
  }
  return violations;
}

void main() {
  final packages =
      Directory('packages')
          .listSync()
          .whereType<Directory>()
          .where((d) => File('${d.path}/pubspec.yaml').existsSync())
          .map((d) => d.uri.pathSegments.where((s) => s.isNotEmpty).last)
          .toList()
        ..sort();
  final jobs =
      (loadYaml(File('.github/workflows/ci.yml').readAsStringSync())
              as YamlMap)['jobs']
          as YamlMap;
  const fromWorkspace =
      r'${{ fromJson(needs.workspace_packages.outputs.packages) }}';

  test('the workspace list is every package directory', () {
    expect(
      [...workspacePackageNames(File('pubspec.yaml').readAsStringSync())]
        ..sort(),
      packages,
    );
  });

  for (final name in ['test', 'publish_dry_run']) {
    test('ci.yml $name covers every package', () {
      final job = jobs[name] as YamlMap;
      final matrix = (job['strategy'] as YamlMap)['matrix'] as YamlMap;
      expect(matrix['package'], fromWorkspace);
      expect(
        workflowJobNeeds(job),
        contains('workspace_packages'),
        reason: name,
      );
    });
  }

  test('ci.yml shards terraform_validate from changes.outputs.shards', () {
    final job = jobs['terraform_validate'] as YamlMap;
    final matrix = (job['strategy'] as YamlMap)['matrix'] as YamlMap;
    expect(matrix['shard'], r'${{ fromJSON(needs.changes.outputs.shards) }}');
    expect(
      workflowJobNeeds(job),
      unorderedEquals(['changes', 'plugin_cache_key', 'tofu_plugin_cache']),
    );
  });

  test('terraform_validate and migrate_* do not block on test', () {
    for (final name in [
      'terraform_validate',
      'terraform_validate_gate',
      'migrate_roundtrip',
      'migrate_fixtures',
      'migrate_moved',
    ]) {
      final job = jobs[name] as YamlMap;
      expect(
        workflowJobNeeds(job),
        isNot(contains('test')),
        reason: '$name must not wait on test',
      );
    }
    expect(workflowJobNeeds(jobs['migrate_fixtures'] as YamlMap), [
      'plugin_cache_key',
    ]);
    expect(workflowJobNeeds(jobs['migrate_moved'] as YamlMap), [
      'plugin_cache_key',
    ]);
    expect(
      workflowJobNeeds(jobs['terraform_validate_gate'] as YamlMap),
      unorderedEquals([
        'changes',
        'plugin_cache_key',
        'tofu_plugin_cache',
        'terraform_validate',
      ]),
    );
  });

  test(
    'ci_gate still requires test, migrate_*, and terraform_validate_gate',
    () {
      final gateNeeds = workflowJobNeeds(jobs['ci_gate'] as YamlMap);
      expect(
        gateNeeds,
        containsAll([
          'test',
          'migrate_roundtrip',
          'migrate_fixtures',
          'migrate_moved',
          'terraform_validate_gate',
        ]),
      );
    },
  );

  test('ci_gate waits for every job except the macOS CLI e2e', () {
    final waitedFor = <String>{};
    final queue = workflowJobNeeds(jobs['ci_gate'] as YamlMap).toList();
    while (queue.isNotEmpty) {
      final id = queue.removeLast();
      if (waitedFor.add(id)) {
        queue.addAll(workflowJobNeeds(jobs[id] as YamlMap));
      }
    }
    expect(jobs.keys.toSet().difference(waitedFor), {
      'ci_gate',
      'cli_e2e_macos',
    });
  });

  test('the CLI e2e runs the same steps on Linux, Windows and macOS', () {
    final gated = jobs['cli_e2e'] as YamlMap;
    final macos = jobs['cli_e2e_macos'] as YamlMap;
    expect(((gated['strategy'] as YamlMap)['matrix'] as YamlMap)['os'], [
      'ubuntu-latest',
      'windows-latest',
    ]);
    expect(macos['runs-on'], 'macos-latest');
    expect(macos['steps'], gated['steps']);
  });

  test('RELEASE.md loops cover every workspace package', () {
    final releaseMd = File('RELEASE.md').readAsStringSync();
    expect(
      releaseChecklistLoopViolations(releaseMd, packages.toSet()),
      isEmpty,
    );
  });

  test('HOOK_HANDWRITTEN_PACKAGES and providers.yaml partition workspace', () {
    final hookLib = File('tool/hook_lib.sh').readAsStringSync();
    final lanePackages = {
      for (final lane in parseWrapLanes(File(providersPath).readAsStringSync()))
        lane.outputPackage.split('/').last,
    };
    expect(
      hookHandwrittenPackagesViolations(
        hookLib,
        packages.toSet(),
        lanePackages,
      ),
      isEmpty,
    );
  });
}
