import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:test/test.dart';
import 'package:yaml/yaml.dart';

const _websiteWorkflowPath = '.github/workflows/website.yml';
const _providerSwitcherPath =
    'website/src/components/landing/ProviderSwitcher.astro';

final _rawImportPattern = RegExp(
  r'''import\s+[^;'"]+\s+from\s+['"]([^'"]+)\?raw['"]''',
);

/// Extracts repo-relative `examples/...` paths imported with `?raw` from
/// [source] located at repo-relative [sourcePath].
Set<String> extractRawImportedExamplePaths(
  String source, {
  required String sourcePath,
}) {
  final dir = p.posix.dirname(sourcePath.replaceAll(r'\', '/'));
  final paths = <String>{};
  for (final match in _rawImportPattern.allMatches(source)) {
    final target = match.group(1)!;
    final resolved = p.posix.normalize(p.posix.join(dir, target));
    if (resolved.startsWith('examples/')) {
      paths.add(resolved);
    }
  }
  return paths;
}

bool _isCoveredByPathPatterns(String examplePath, Set<String> pathPatterns) {
  if (pathPatterns.contains('examples/**') ||
      pathPatterns.contains(examplePath)) {
    return true;
  }
  for (final pattern in pathPatterns) {
    if (pattern.endsWith('/**')) {
      final prefix = pattern.substring(0, pattern.length - 2);
      if (examplePath.startsWith(prefix)) return true;
    }
  }
  return false;
}

/// Violations in `.github/workflows/website.yml` path triggers.
///
/// Both `on.push.paths` and `on.pull_request.paths` must include `examples/**`
/// (or cover every path in [requiredExamplePaths] when provided) so changes to
/// quickstart examples imported raw by `ProviderSwitcher.astro` trigger website
/// CI.
List<String> websiteWorkflowTriggerViolations(
  String workflowYaml, {
  Iterable<String> requiredExamplePaths = const [],
}) {
  final violations = <String>[];
  final doc = loadYaml(workflowYaml);
  if (doc is! YamlMap) {
    return ['$_websiteWorkflowPath: expected top-level YAML mapping'];
  }
  final onConfig = doc['on'];
  if (onConfig is! YamlMap) {
    return ['$_websiteWorkflowPath: missing `on` mapping'];
  }
  final required = requiredExamplePaths.toSet().toList()..sort();
  for (final event in const ['push', 'pull_request']) {
    final eventConfig = onConfig[event];
    if (eventConfig is! YamlMap) {
      violations.add('$_websiteWorkflowPath: missing `on.$event` mapping');
      continue;
    }
    final paths = eventConfig['paths'];
    if (paths is! YamlList) {
      violations.add('$_websiteWorkflowPath: missing `on.$event.paths` list');
      continue;
    }
    final pathPatterns = {for (final entry in paths) entry.toString()};
    if (required.isEmpty) {
      if (!pathPatterns.contains('examples/**')) {
        violations.add(
          '$_websiteWorkflowPath: `on.$event.paths` must include '
          '`examples/**` so changes under `examples/**` trigger website CI',
        );
      }
      continue;
    }
    final uncovered = [
      for (final examplePath in required)
        if (!_isCoveredByPathPatterns(examplePath, pathPatterns)) examplePath,
    ];
    if (uncovered.isNotEmpty) {
      violations.add(
        '$_websiteWorkflowPath: `on.$event.paths` must include '
        '`examples/**` (or cover all raw-imported example paths; missing: '
        '${uncovered.join(', ')}) so changes to landing-page examples '
        'trigger website CI',
      );
    }
  }
  return violations;
}

void main() {
  test(
    'extractRawImportedExamplePaths resolves relative ?raw example imports',
    () {
      const sample = '''
---
import CodeWindow from "./CodeWindow.astro";
import notes from "../../README.md?raw";
import pubsub from "../../../../examples/pubsub_quickstart/lib/main.dart?raw";
import lambda from '../../../../examples/aws_lambda_quickstart/lib/main.dart?raw';
---
''';
      expect(
        extractRawImportedExamplePaths(
          sample,
          sourcePath: _providerSwitcherPath,
        ),
        unorderedEquals([
          'examples/pubsub_quickstart/lib/main.dart',
          'examples/aws_lambda_quickstart/lib/main.dart',
        ]),
      );
    },
  );

  test(
    'websiteWorkflowTriggerViolations catches workflows omitting examples/**',
    () {
      const oldWorkflow = '''
name: Website

on:
  push:
    branches: [main]
    paths:
      - "website/**"
      - "branding/**"
      - ".github/workflows/website.yml"
  pull_request:
    branches: [main]
    paths:
      - "website/**"
      - "branding/**"
      - ".github/workflows/website.yml"
''';
      final oldViolations = websiteWorkflowTriggerViolations(oldWorkflow);
      expect(oldViolations, hasLength(2));
      expect(oldViolations[0], contains('`on.push.paths`'));
      expect(oldViolations[0], contains('`examples/**`'));
      expect(oldViolations[1], contains('`on.pull_request.paths`'));
      expect(oldViolations[1], contains('`examples/**`'));

      const pushOnly = '''
on:
  push:
    paths:
      - "website/**"
      - "branding/**"
      - "examples/**"
      - ".github/workflows/website.yml"
  pull_request:
    paths:
      - "website/**"
      - "branding/**"
      - ".github/workflows/website.yml"
''';
      final pushOnlyViolations = websiteWorkflowTriggerViolations(pushOnly);
      expect(pushOnlyViolations, hasLength(1));
      expect(pushOnlyViolations.single, contains('`on.pull_request.paths`'));
      expect(pushOnlyViolations.single, contains('`examples/**`'));

      const pullRequestOnly = '''
on:
  push:
    paths:
      - "website/**"
      - "branding/**"
      - ".github/workflows/website.yml"
  pull_request:
    paths:
      - "website/**"
      - "branding/**"
      - "examples/**"
      - ".github/workflows/website.yml"
''';
      final prOnlyViolations = websiteWorkflowTriggerViolations(
        pullRequestOnly,
      );
      expect(prOnlyViolations, hasLength(1));
      expect(prOnlyViolations.single, contains('`on.push.paths`'));
      expect(prOnlyViolations.single, contains('`examples/**`'));

      const fixedWorkflow = '''
on:
  push:
    branches: [main]
    paths:
      - "website/**"
      - "branding/**"
      - "examples/**"
      - ".github/workflows/website.yml"
  pull_request:
    branches: [main]
    paths:
      - "website/**"
      - "branding/**"
      - "examples/**"
      - ".github/workflows/website.yml"
''';
      expect(websiteWorkflowTriggerViolations(fixedWorkflow), isEmpty);
    },
  );

  test('websiteWorkflowTriggerViolations checks coverage of raw-imported '
      'example paths', () {
    const requiredPaths = [
      'examples/pubsub_quickstart/lib/main.dart',
      'examples/aws_lambda_quickstart/lib/main.dart',
    ];
    const partialExplicit = '''
on:
  push:
    paths:
      - "website/**"
      - "examples/pubsub_quickstart/lib/main.dart"
  pull_request:
    paths:
      - "website/**"
      - "examples/pubsub_quickstart/lib/main.dart"
''';
    final partialViolations = websiteWorkflowTriggerViolations(
      partialExplicit,
      requiredExamplePaths: requiredPaths,
    );
    expect(partialViolations, hasLength(2));
    expect(
      partialViolations[0],
      contains('examples/aws_lambda_quickstart/lib/main.dart'),
    );
    expect(
      partialViolations[1],
      contains('examples/aws_lambda_quickstart/lib/main.dart'),
    );

    const allExplicit = '''
on:
  push:
    paths:
      - "website/**"
      - "examples/pubsub_quickstart/lib/main.dart"
      - "examples/aws_lambda_quickstart/lib/main.dart"
  pull_request:
    paths:
      - "website/**"
      - "examples/pubsub_quickstart/lib/main.dart"
      - "examples/aws_lambda_quickstart/lib/main.dart"
''';
    expect(
      websiteWorkflowTriggerViolations(
        allExplicit,
        requiredExamplePaths: requiredPaths,
      ),
      isEmpty,
    );

    const globWorkflow = '''
on:
  push:
    paths:
      - "website/**"
      - "examples/**"
  pull_request:
    paths:
      - "website/**"
      - "examples/**"
''';
    expect(
      websiteWorkflowTriggerViolations(
        globWorkflow,
        requiredExamplePaths: requiredPaths,
      ),
      isEmpty,
    );
  });

  test(
    '$_websiteWorkflowPath includes examples/** and covers every raw-imported '
    'example in $_providerSwitcherPath',
    () {
      final astro = File(_providerSwitcherPath).readAsStringSync();
      final importedPaths = extractRawImportedExamplePaths(
        astro,
        sourcePath: _providerSwitcherPath,
      );
      expect(
        importedPaths,
        isNotEmpty,
        reason:
            'Expected $_providerSwitcherPath to raw-import quickstart examples',
      );
      for (final examplePath in importedPaths) {
        expect(
          File(examplePath).existsSync(),
          isTrue,
          reason:
              '$_providerSwitcherPath raw-imports missing file: $examplePath',
        );
      }

      final workflow = File(_websiteWorkflowPath).readAsStringSync();
      expect(websiteWorkflowTriggerViolations(workflow), isEmpty);
      expect(
        websiteWorkflowTriggerViolations(
          workflow,
          requiredExamplePaths: importedPaths,
        ),
        isEmpty,
      );
    },
  );
}
