import 'dart:convert';
import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:test/test.dart';
import 'package:yaml/yaml.dart';

import 'fixture_digests.dart';
import 'wrap_lanes.dart';

/// What `.cursor/hooks/before-write-guard.sh` answers for an edit of [path]:
/// the message the agent reads, or null when the edit goes through.
Future<String?> _denial(String path) async {
  final process = await Process.start('bash', [
    '.cursor/hooks/before-write-guard.sh',
  ]);
  process.stdin.writeln(
    jsonEncode({
      'tool_name': 'Write',
      'tool_input': {'file_path': p.absolute(path)},
    }),
  );
  await process.stdin.close();
  final out = await process.stdout.transform(utf8.decoder).join();
  expect(await process.exitCode, 0, reason: path);
  if (out.isEmpty) return null;
  final answer = jsonDecode(out) as Map<String, dynamic>;
  expect(answer['permission'], 'deny', reason: path);
  return answer['agent_message'] as String;
}

const _fixtures = 'packages/terradart_codegen/test/fixtures/wrap';

void main() {
  const wrap = 'dart tool/wrap_lanes.dart --gate regen';
  const denied = {
    'packages/terradart_google/lib/pubsub.dart': wrap,
    'packages/terradart_google/lib/terradart_google.dart': wrap,
    'packages/terradart_aws/lib/lambda.dart': wrap,
    'packages/terradart_google/lib/src/pubsub/google_pubsub_topic.dart': wrap,
    'packages/terradart_google/lib/src/pubsub/google_not_written_yet.dart':
        wrap,
    'packages/terradart_google/lib/src/_catalog.g.dart': wrap,
    'packages/terradart_aws/lib/src/_provider_version.g.dart': wrap,
    'packages/terradart_migrate/lib/src/manifest/aws.g.dart': wrap,
    'packages/terradart_codegen/test/golden/'
            'google_pubsub_topic.factory.expected.dart.golden':
        'dart tool/refresh_goldens.dart',
    'packages/terradart_google/test/golden/pubsub_topic.tf.json':
        'dart tool/refresh_goldens.dart',
    '$_fixtures/expected_output/pubsub/google_pubsub_topic.dart.golden':
        'dart tool/refresh_goldens.dart',
    '$_fixtures/source_aws/$fixtureDigestsFile': wrap,
    '$_fixtures/source_aws/hints/aws_not_written_yet.yaml': wrap,
    '$_fixtures/source/discovery/pubsub.v1.json': wrap,
    'packages/terradart_cli/lib/src/assets/help_topics.g.dart': 'first lines',
    'examples/aws_leftover_quickstart/lib/main.dart': 'first lines',
    'website/src/content/docs/docs/coverage/aws.md':
        'dart tool/render_coverage_page.dart',
    '.github/workflows/ci.yml': 'CI workflow',
  };
  for (final MapEntry(key: path, value: hint) in denied.entries) {
    test('denies $path', () async {
      expect(await _denial(path), contains(hint));
    });
  }

  test('denies one file of every fixture part of every lane', () async {
    final lanes = parseWrapLanes(File(providersPath).readAsStringSync());
    for (final lane in lanes) {
      final record = loadYaml(
        File(p.join(lane.schemaDir, fixtureDigestsFile)).readAsStringSync(),
      );
      final files = ((record as YamlMap)['files'] as YamlMap).keys
          .cast<String>();
      for (final part in FixturePart.values) {
        final file = files.where((f) => FixturePart.of(f) == part).firstOrNull;
        if (file == null) continue;
        final path = '${lane.schemaDir}/$file';
        expect(await _denial(path), contains(wrap), reason: path);
      }
    }
  });

  for (final path in const [
    'packages/terradart_codegen/lib/src/codegen/barrels/barrels.yaml',
    'packages/terradart_codegen/lib/src/codegen/wrapper_overrides/yaml/'
        'google_pubsub_topic.yaml',
    'packages/terradart_google/lib/catalog.dart',
    'packages/terradart_google/lib/provider.dart',
    'packages/terradart_google/lib/src/google_provider.dart',
    'packages/terradart_google/lib/src/firestore/firestore_fields.dart',
    'packages/terradart_google/lib/src/iam/iam_principal.dart',
    'packages/terradart_google/test/goldens_test.dart',
    'packages/terradart_appwrite/lib/src/auth/appwrite_permission.dart',
    'packages/terradart_migrate/lib/src/manifest/time.dart',
    'packages/terradart_codegen/test/fixtures/schema/'
        'google_pubsub_topic_v7.schema.json',
    '$_fixtures/source/mm/README.md',
    'examples/pubsub_quickstart/lib/main.dart',
    'tool/providers.yaml',
  ]) {
    test('allows $path', () async {
      expect(File(path).existsSync(), isTrue);
      expect(await _denial(path), isNull);
    });
  }
}
