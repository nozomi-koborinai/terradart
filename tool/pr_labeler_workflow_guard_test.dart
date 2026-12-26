import 'dart:io';

import 'package:test/test.dart';
import 'package:yaml/yaml.dart';

const _prLabelerWorkflowPath = '.github/workflows/pr-labeler.yml';

void _checkConcurrencyBlock(
  Object? concurrency,
  String scope,
  List<String> violations,
) {
  if (concurrency == null) return;
  if (concurrency is! YamlMap) {
    violations.add(
      '$_prLabelerWorkflowPath: `$scope` must be a mapping with `queue: max` '
      '(shorthand string concurrency defaults to `queue: single`, which cancels '
      'pending runs)',
    );
    return;
  }

  final cancelInProgress = concurrency['cancel-in-progress'];
  if (cancelInProgress != null && cancelInProgress != false) {
    violations.add(
      '$_prLabelerWorkflowPath: `$scope.cancel-in-progress` must be `false` '
      'or omitted so `type from title` is never cancelled',
    );
  }

  final queue = concurrency['queue'];
  if (queue != 'max') {
    violations.add(
      '$_prLabelerWorkflowPath: `$scope.queue` must be `max` (GitHub defaults '
      'to `single`, which cancels pending runs in the concurrency group)',
    );
  }
}

/// Returns violations when `.github/workflows/pr-labeler.yml` configures
/// concurrency in a way that can cancel in-progress or pending runs of the
/// required `type from title` check.
List<String> prLabelerConcurrencyViolations(String workflowYaml) {
  final Object? doc;
  try {
    doc = loadYaml(workflowYaml);
  } on YamlException catch (e) {
    return ['$_prLabelerWorkflowPath: invalid YAML (${e.message})'];
  }
  if (doc is! YamlMap) {
    return ['$_prLabelerWorkflowPath: expected top-level YAML mapping'];
  }

  final violations = <String>[];
  _checkConcurrencyBlock(doc['concurrency'], 'concurrency', violations);

  final jobs = doc['jobs'];
  if (jobs is! YamlMap) {
    violations.add('$_prLabelerWorkflowPath: missing `jobs` mapping');
    return violations;
  }
  final typeJob = jobs['type'];
  if (typeJob is! YamlMap) {
    violations.add('$_prLabelerWorkflowPath: missing `jobs.type` mapping');
    return violations;
  }
  _checkConcurrencyBlock(
    typeJob['concurrency'],
    'jobs.type.concurrency',
    violations,
  );
  return violations;
}

void main() {
  test('prLabelerConcurrencyViolations flags cancel-in-progress: true and '
      'non-max queues', () {
    const cancelsInProgress = '''
concurrency:
  group: pr-labeler-\${{ github.event.pull_request.number }}
  cancel-in-progress: true
jobs:
  type:
    name: type from title
''';
    expect(
      prLabelerConcurrencyViolations(cancelsInProgress),
      containsAll([
        contains('`concurrency.cancel-in-progress`'),
        contains('`concurrency.queue`'),
      ]),
    );

    const cancelsPending = '''
concurrency:
  group: pr-labeler-\${{ github.event.pull_request.number }}
  cancel-in-progress: false
jobs:
  type:
    name: type from title
''';
    expect(prLabelerConcurrencyViolations(cancelsPending), [
      contains('`concurrency.queue`'),
    ]);

    const singleQueue = '''
concurrency:
  group: pr-labeler-\${{ github.event.pull_request.number }}
  cancel-in-progress: false
  queue: single
jobs:
  type:
    name: type from title
''';
    expect(prLabelerConcurrencyViolations(singleQueue), [
      contains('`concurrency.queue`'),
    ]);

    const shorthand = '''
concurrency: pr-labeler-\${{ github.event.pull_request.number }}
jobs:
  type:
    name: type from title
''';
    expect(prLabelerConcurrencyViolations(shorthand), [
      contains('shorthand string concurrency'),
    ]);

    const expressionCancel = '''
concurrency:
  group: pr-labeler-\${{ github.event.pull_request.number }}
  cancel-in-progress: \${{ github.event_name == 'pull_request' }}
  queue: max
jobs:
  type:
    name: type from title
''';
    expect(prLabelerConcurrencyViolations(expressionCancel), [
      contains('`concurrency.cancel-in-progress`'),
    ]);

    const jobLevelCancels = '''
jobs:
  type:
    name: type from title
    concurrency:
      group: pr-labeler-type-\${{ github.event.pull_request.number }}
      cancel-in-progress: true
''';
    expect(
      prLabelerConcurrencyViolations(jobLevelCancels),
      containsAll([
        contains('`jobs.type.concurrency.cancel-in-progress`'),
        contains('`jobs.type.concurrency.queue`'),
      ]),
    );
  });

  test('prLabelerConcurrencyViolations accepts queue: max without '
      'cancel-in-progress: true and workflows without concurrency', () {
    const queuedExplicitFalse = '''
concurrency:
  group: pr-labeler-\${{ github.event.pull_request.number }}
  cancel-in-progress: false
  queue: max
jobs:
  type:
    name: type from title
''';
    expect(prLabelerConcurrencyViolations(queuedExplicitFalse), isEmpty);

    const queuedImplicitFalse = '''
concurrency:
  group: pr-labeler-\${{ github.event.pull_request.number }}
  queue: max
jobs:
  type:
    name: type from title
''';
    expect(prLabelerConcurrencyViolations(queuedImplicitFalse), isEmpty);

    const noConcurrency = '''
jobs:
  type:
    name: type from title
''';
    expect(prLabelerConcurrencyViolations(noConcurrency), isEmpty);
  });

  test('$_prLabelerWorkflowPath never cancels `type from title` runs and keeps '
      'pull_request triggers', () {
    final raw = File(_prLabelerWorkflowPath).readAsStringSync();
    expect(prLabelerConcurrencyViolations(raw), isEmpty);

    final doc = loadYaml(raw) as YamlMap;
    final jobs = doc['jobs'] as YamlMap;
    final typeJob = jobs['type'] as YamlMap;
    expect(typeJob['name'], 'type from title');

    final onConfig = doc['on'] as YamlMap;
    final prConfig = onConfig['pull_request'] as YamlMap;
    final types = (prConfig['types'] as YamlList)
        .map((e) => e.toString())
        .toList();
    expect(
      types,
      containsAll(const ['opened', 'synchronize', 'reopened', 'edited']),
    );
  });
}
