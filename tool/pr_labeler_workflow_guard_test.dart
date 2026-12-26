import 'dart:io';

import 'package:test/test.dart';
import 'package:yaml/yaml.dart';

void main() {
  test('.github/workflows/pr-labeler.yml queues runs without cancelling '
      '`type from title`', () {
    final doc =
        loadYaml(File('.github/workflows/pr-labeler.yml').readAsStringSync())
            as YamlMap;

    final concurrency = doc['concurrency'] as YamlMap;
    expect(concurrency['cancel-in-progress'], isFalse);
    expect(concurrency['queue'], 'max');

    final typeJob = (doc['jobs'] as YamlMap)['type'] as YamlMap;
    expect(typeJob['name'], 'type from title');

    final prTypes =
        ((doc['on'] as YamlMap)['pull_request'] as YamlMap)['types']
            as YamlList;
    expect(prTypes, contains('edited'));
  });
}
