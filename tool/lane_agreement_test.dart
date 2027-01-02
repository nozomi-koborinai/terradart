import 'dart:io';

import 'package:terradart_codegen/src/codegen/providers/provider_registry.dart';
import 'package:terradart_migrate/terradart_migrate.dart';
import 'package:test/test.dart';
import 'package:yaml/yaml.dart';

import 'bump_plan.dart';
import 'lane_surface.dart';
import 'wrap_lanes.dart';

/// Structural checks for hand-kept package lists in `tool/bump_version.sh`:
/// - the `for pkg in ...; do` loop must match [workspacePackages]
/// - every multi-provider `terradart_(...)` regex alternation (>= 4 branches)
///   must include every suffix in [lanePackages]
/// - every lane's `packages/<pkg>/README.md` must appear in both the caret
///   bump loop and the stale-check `grep`
List<String> bumpVersionListViolations(
  String bumpScript,
  Set<String> workspacePackages,
  Set<String> lanePackages,
) {
  final violations = <String>[];
  final loopMatch = RegExp(
    r'^for pkg in ([^;]+); do',
    multiLine: true,
  ).firstMatch(bumpScript);
  if (loopMatch == null) {
    violations.add('tool/bump_version.sh has no `for pkg in ...; do` loop');
  } else {
    final listed = loopMatch
        .group(1)!
        .trim()
        .split(RegExp(r'\s+'))
        .where((s) => s.isNotEmpty)
        .toSet();
    final missing = workspacePackages.difference(listed).toList()..sort();
    final extra = listed.difference(workspacePackages).toList()..sort();
    if (missing.isNotEmpty) {
      violations.add(
        'tool/bump_version.sh `for pkg in` loop omits: ${missing.join(', ')}',
      );
    }
    if (extra.isNotEmpty) {
      violations.add(
        'tool/bump_version.sh `for pkg in` loop names unknown: '
        '${extra.join(', ')}',
      );
    }
  }

  final laneSuffixes = {
    for (final pkg in lanePackages)
      pkg.replaceFirst(RegExp(r'^terradart_'), ''),
  };
  final lines = bumpScript.split('\n');
  final altRe = RegExp(r'terradart_\(([a-z0-9_|]+)\)');
  for (var i = 0; i < lines.length; i++) {
    final line = lines[i];
    if (line.trimLeft().startsWith('#')) continue;
    for (final match in altRe.allMatches(line)) {
      final branches = match.group(1)!.split('|').toSet();
      if (branches.length < 4) continue;
      final missing = laneSuffixes.difference(branches).toList()..sort();
      if (missing.isNotEmpty) {
        violations.add(
          'tool/bump_version.sh:${i + 1}: `terradart_(${match.group(1)})` '
          'omits lane suffix(es): ${missing.join(', ')}',
        );
      }
    }
  }

  for (final pkg in lanePackages.toList()..sort()) {
    final readme = 'packages/$pkg/README.md';
    final count = RegExp(
      r'^\s*' + RegExp.escape(readme) + r'(?:\s+\\|\s+2>/dev/null)?\s*$',
      multiLine: true,
    ).allMatches(bumpScript).length;
    if (count < 2) {
      violations.add(
        'tool/bump_version.sh lists $readme only $count time(s) '
        '(expected in both the caret-bump loop and the stale-check grep)',
      );
    }
  }

  return violations;
}

/// Checks that `tool/sensitive_inputs_test.dart`'s `_catalogs` map covers
/// every lane package in `tool/providers.yaml`.
List<String> sensitiveInputsCatalogViolations(
  String sensitiveInputsTest,
  Set<String> lanePackages,
) {
  final match = RegExp(
    r'final _catalogs\s*=\s*<String,[^{]+\{([^}]*)\};',
    dotAll: true,
  ).firstMatch(sensitiveInputsTest);
  if (match == null) {
    return ['tool/sensitive_inputs_test.dart has no `_catalogs` map'];
  }
  final listed = {
    for (final m in RegExp(r"'([^']+)'\s*:").allMatches(match.group(1)!))
      m.group(1)!,
  };
  final missing = lanePackages.difference(listed).toList()..sort();
  return [
    for (final pkg in missing)
      'tool/sensitive_inputs_test.dart _catalogs omits lane package $pkg',
  ];
}

void main() {
  final yaml = File(providersPath).readAsStringSync();
  final lanes = parseWrapLanes(yaml);
  final bumpNames = parseBumpLanes(yaml).map((lane) => lane.lane.name).toSet();

  String packageOf(WrapLane lane) => lane.outputPackage.split('/').last;

  void expectMentions(String path, String package) {
    final text = File(path).readAsStringSync();
    expect(
      RegExp('\\b${RegExp.escape(package)}\\b').hasMatch(text),
      isTrue,
      reason: '$path does not mention $package',
    );
  }

  test('every lane has a type prefix and a coverage title', () {
    for (final lane in lanes) {
      expect(lane.typePrefix, isNotNull, reason: lane.name);
      expect(lane.siteTitle, isNotNull, reason: lane.name);
    }
  });

  test('typePrefix matches ProviderRules', () {
    for (final lane in lanes) {
      final rules = providerRulesById[lane.source];
      expect(rules, isNotNull, reason: '${lane.name} ${lane.source}');
      expect(rules!.terraformTypePrefix, lane.typePrefix, reason: lane.name);
    }
  });

  test('every lane manifest is registered', () {
    final registered = allMigrateManifests.map((m) => m.package).toSet();
    for (final lane in lanes) {
      expect(registered, contains(packageOf(lane)), reason: lane.name);
    }
  });

  test('publish.yml names every lane package', () {
    for (final lane in lanes) {
      expectMentions('.github/workflows/publish.yml', packageOf(lane));
    }
  });

  test('publish.yml verifies each lane package with the wrap gate CI runs', () {
    YamlMap jobsOf(String path) =>
        (loadYaml(File(path).readAsStringSync()) as YamlMap)['jobs'] as YamlMap;
    List<String> runsOf(YamlMap job) => [
      for (final step in (job['steps'] as YamlList).cast<YamlMap>())
        if (step['run'] case final String run) run.trim(),
    ];

    final ci = jobsOf('.github/workflows/ci.yml');
    expect(
      runsOf(ci['wrap_check'] as YamlMap),
      contains('dart tool/wrap_lanes.dart --gate wrap'),
    );
    expect((ci['ci_gate'] as YamlMap)['needs'], contains('wrap_check'));

    final action =
        loadYaml(
              File(
                '.github/actions/publish-package/action.yml',
              ).readAsStringSync(),
            )
            as YamlMap;
    final actionSteps = ((action['runs'] as YamlMap)['steps'] as YamlList)
        .cast<YamlMap>()
        .toList();
    final actionRuns = [
      for (final step in actionSteps)
        if (step['run'] case final String run) run.trim(),
    ];
    final verifyIndex = actionRuns.indexWhere(
      (r) => r.contains('dart tool/wrap_lanes.dart --gate wrap --lane'),
    );
    final publishIndex = actionRuns.indexOf('dart pub publish --force');
    expect(
      verifyIndex,
      isNonNegative,
      reason: 'publish-package action skips the wrap gate',
    );
    expect(
      verifyIndex,
      lessThan(publishIndex),
      reason: 'publish-package action publishes before the wrap gate',
    );

    final publish = jobsOf('.github/workflows/publish.yml');
    for (final lane in lanes) {
      final package = packageOf(lane);
      final jobs = [
        for (final job in publish.values.cast<YamlMap>())
          if (job['name'] == 'publish $package') job,
      ];
      expect(jobs, hasLength(1), reason: 'publish $package');
      final steps = (jobs.single['steps'] as YamlList).cast<YamlMap>().toList();
      final actionStep = steps.firstWhere(
        (s) => s['uses'] == './.github/actions/publish-package',
        orElse: () => fail('$package does not use publish-package action'),
      );
      final inputs = actionStep['with'] as YamlMap;
      expect(inputs['package'], package, reason: 'publish $package');
      expect(
        inputs['lane'],
        lane.name,
        reason: '$package must pass lane: ${lane.name} to run the wrap gate',
      );
    }
  });

  test('the release bump and the migrator pubspec name every lane package', () {
    final workspacePackages = workspacePackageNames(
      File('pubspec.yaml').readAsStringSync(),
    ).toSet();
    final lanePackages = {for (final lane in lanes) packageOf(lane)};
    expect(
      bumpVersionListViolations(
        File('tool/bump_version.sh').readAsStringSync(),
        workspacePackages,
        lanePackages,
      ),
      isEmpty,
    );
    for (final lane in lanes) {
      expectMentions(
        'packages/terradart_migrate/pubspec.yaml',
        packageOf(lane),
      );
    }
  });

  test('sensitive_inputs_test covers every lane catalog', () {
    final lanePackages = {for (final lane in lanes) packageOf(lane)};
    expect(
      sensitiveInputsCatalogViolations(
        File('tool/sensitive_inputs_test.dart').readAsStringSync(),
        lanePackages,
      ),
      isEmpty,
    );
  });

  test('labeler.yml covers each lane path from the yaml', () {
    final labeler = File('.github/labeler.yml').readAsStringSync();
    final globs = [
      for (final match in RegExp(r"'([^']+)'").allMatches(labeler))
        match.group(1)!,
    ];
    bool covered(String path) => globs.any((glob) {
      if (!glob.endsWith('/**')) return false;
      final prefix = glob.substring(0, glob.length - 3);
      return path == prefix || path.startsWith('$prefix/');
    });
    for (final lane in lanes) {
      expect(covered(lane.outputPackage), isTrue, reason: lane.outputPackage);
      expect(covered(lane.overridesRoot), isTrue, reason: lane.overridesRoot);
      expect(covered(lane.schemaDir), isTrue, reason: lane.schemaDir);
    }
  });

  test('every lane manifest carries the sensitive fields of its catalog', () {
    final sensitive = RegExp(
      r'^    sensitiveFields: <String>\[([^\]]*)\],$',
      multiLine: true,
    );
    final path = RegExp("'([^']*)'");
    for (final lane in lanes) {
      final catalog = File(
        '${lane.outputPackage}/lib/src/_catalog.g.dart',
      ).readAsStringSync();
      final entries = parseCatalogEntries(catalog);
      final fields = [
        for (final m in sensitive.allMatches(catalog))
          [for (final f in path.allMatches(m[1]!)) f[1]!],
      ];
      expect(entries, isNotEmpty, reason: lane.name);
      expect(fields, hasLength(entries.length), reason: lane.name);
      final manifest = manifestForPackage(packageOf(lane))!;
      expect(manifest.entries, hasLength(entries.length), reason: lane.name);
      for (final (i, e) in entries.indexed) {
        final entry = manifest.entryFor(
          e.tfType,
          CatalogKind.values.byName(e.kind),
        );
        expect(
          entry?.sensitiveFields,
          fields[i],
          reason: '${lane.name} ${e.kind} ${e.tfType}',
        );
      }
    }
  });

  test('the migrator recipe key is the registry source name', () {
    final emitter = File(
      'packages/terradart_migrate/lib/src/emit/stack_emitter.dart',
    ).readAsStringSync();
    for (final lane in lanes) {
      final block = lane.source.split('/').last;
      expect(emitter, contains("'$block':"), reason: lane.name);
    }
  });

  test('schema-bump workflow_dispatch options are the bump lanes', () {
    final workflow = File(
      '.github/workflows/schema-bump.yml',
    ).readAsStringSync();
    final listed = RegExp(r'options:\s*\[([^\]]*)\]')
        .firstMatch(workflow)!
        .group(1)!
        .split(',')
        .map((part) => part.trim())
        .toSet();
    expect(listed, {...bumpNames, 'all'});
  });

  test('the CI package matrix is the workspace list', () {
    final ci = File('.github/workflows/ci.yml').readAsStringSync();
    expect(ci, contains('fromJson(needs.workspace_packages.outputs.packages)'));
    expect(ci, isNot(contains('package: [terradart_')));
  });

  test('docs and the site name every lane a reader can import', () {
    const docs = ['README.md', 'CONTRIBUTING.md', 'skills/terradart/SKILL.md'];
    final astro = File('website/astro.config.mjs').readAsStringSync();
    final providers = File('website/src/lib/providers.ts').readAsStringSync();
    for (final lane in lanes) {
      final package = packageOf(lane);
      for (final path in docs) {
        expectMentions(path, package);
      }
      expect(astro, contains('docs/coverage/${lane.name}'), reason: lane.name);
      final guideName = lane.providerGuide ?? lane.name;
      final guide = File(
        'website/src/content/docs/docs/providers/$guideName.md',
      );
      expect(guide.existsSync(), isTrue, reason: guide.path);
      expect(providers, contains('id: "$guideName"'), reason: lane.name);
      if (lane.providerGuide == null) {
        expect(providers, contains(package), reason: lane.name);
      }
    }
  });
}
