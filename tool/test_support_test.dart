import 'package:test/test.dart';
import 'package:yaml/yaml.dart';

import 'test_support.dart';

void main() {
  test('workflowJobNeeds handles string, list, and absent needs', () {
    final doc =
        loadYaml('''
single:
  needs: build
multi:
  needs: [lint, test]
none: {}
''')
            as YamlMap;
    expect(workflowJobNeeds(doc['single'] as YamlMap), ['build']);
    expect(workflowJobNeeds(doc['multi'] as YamlMap), ['lint', 'test']);
    expect(workflowJobNeeds(doc['none'] as YamlMap), isEmpty);
  });

  test('workflowPathTriggerViolations catches pre-#1084 cookbook and pre-#1087 '
      'website path omissions on push and pull_request', () {
    const omittedBoth = '''
on:
  push:
    paths: ["cookbook/**"]
  pull_request:
    paths: ["cookbook/**"]
''';
    expect(
      workflowPathTriggerViolations(
        omittedBoth,
        workflowPath: '.github/workflows/cookbook.yml',
        requiredPatterns: const ['packages/**'],
      ),
      [
        allOf(contains('`on.push.paths`'), contains('`packages/**`')),
        allOf(contains('`on.pull_request.paths`'), contains('`packages/**`')),
      ],
    );

    const pushOnly = '''
on:
  push:
    paths: ["website/**", "examples/**"]
  pull_request:
    paths: ["website/**"]
''';
    expect(
      workflowPathTriggerViolations(
        pushOnly,
        workflowPath: '.github/workflows/website.yml',
        requiredPatterns: const ['examples/**'],
      ),
      [allOf(contains('`on.pull_request.paths`'), contains('`examples/**`'))],
    );

    const prOnly = '''
on:
  push:
    paths: ["website/**"]
  pull_request:
    paths: ["website/**", "examples/**"]
''';
    expect(
      workflowPathTriggerViolations(
        prOnly,
        workflowPath: '.github/workflows/website.yml',
        requiredPatterns: const ['examples/**'],
      ),
      [allOf(contains('`on.push.paths`'), contains('`examples/**`'))],
    );
  });

  test('workflowPathTriggerViolations checks exact and /** glob coverage for '
      'requiredCoveredPaths', () {
    const requiredPaths = [
      'examples/pubsub_quickstart/lib/main.dart',
      'examples/aws_lambda_quickstart/lib/main.dart',
    ];
    const partial = '''
on:
  push:
    paths: ["examples/pubsub_quickstart/lib/main.dart"]
  pull_request:
    paths: ["examples/pubsub_quickstart/lib/main.dart"]
''';
    expect(
      workflowPathTriggerViolations(
        partial,
        workflowPath: '.github/workflows/website.yml',
        requiredCoveredPaths: requiredPaths,
      ),
      [
        contains('examples/aws_lambda_quickstart/lib/main.dart'),
        contains('examples/aws_lambda_quickstart/lib/main.dart'),
      ],
    );

    const allExplicit = '''
on:
  push:
    paths:
      - "examples/pubsub_quickstart/lib/main.dart"
      - "examples/aws_lambda_quickstart/lib/main.dart"
  pull_request:
    paths:
      - "examples/pubsub_quickstart/lib/main.dart"
      - "examples/aws_lambda_quickstart/lib/main.dart"
''';
    expect(
      workflowPathTriggerViolations(
        allExplicit,
        workflowPath: '.github/workflows/website.yml',
        requiredCoveredPaths: requiredPaths,
      ),
      isEmpty,
    );

    const coveredByGlob = '''
on:
  push:
    paths: ["website/**", "examples/**"]
  pull_request:
    paths: ["website/**", "examples/**"]
''';
    expect(
      workflowPathTriggerViolations(
        coveredByGlob,
        workflowPath: '.github/workflows/website.yml',
        requiredPatterns: const ['examples/**'],
        requiredCoveredPaths: requiredPaths,
      ),
      isEmpty,
    );
  });
}
