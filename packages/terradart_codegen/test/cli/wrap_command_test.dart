import 'dart:convert';
import 'dart:io';
import 'dart:isolate';

import 'package:args/command_runner.dart';
import 'package:dart_style/dart_style.dart';
import 'package:path/path.dart' as p;
import 'package:pub_semver/pub_semver.dart';
import 'package:terradart_codegen/src/cli/cli_runner.dart';
import 'package:terradart_codegen/src/cli/exit_codes.dart';
import 'package:terradart_codegen/src/codegen/barrels/barrel_emitter.dart';
import 'package:terradart_codegen/src/codegen/barrels/barrel_manifest.dart';
import 'package:terradart_codegen/src/codegen/catalog_entry_builder.dart';
import 'package:terradart_codegen/src/codegen/package_formatter.dart';
import 'package:terradart_codegen/src/codegen/sealed_name_debt.dart';
import 'package:terradart_codegen/src/codegen/wrapper_emitter.dart';
import 'package:terradart_codegen/src/codegen/wrapper_overrides/yaml_loader.dart';
import 'package:terradart_codegen/src/parser/schema_parser.dart';
import 'package:test/test.dart';

import '../../../terradart_core/test/helpers/golden.dart';
import '../support/test_helpers.dart';

String _libSrcOut(Directory tmp) => p.join(tmp.path, 'lib', 'src');

void _writePubspec(Directory root, String name) {
  root.createSync(recursive: true);
  File(
    p.join(root.path, 'pubspec.yaml'),
  ).writeAsStringSync('name: $name\nenvironment:\n  sdk: ^3.12.0\n');
}

({String overridesDir, String barrelsManifest}) _prepareGoogleSubset(
  Directory dir, {
  List<String> stems = const [
    'google_pubsub_topic',
    'google_cloud_scheduler_job',
    'data_google_pubsub_topic',
  ],
}) {
  final overridesDir = Directory(p.join(dir.path, '_subset_overrides'))
    ..createSync(recursive: true);
  final committedYaml = p.join(
    'lib',
    'src',
    'codegen',
    'wrapper_overrides',
    'yaml',
  );
  for (final stem in stems) {
    File(
      p.join(committedYaml, '$stem.yaml'),
    ).copySync(p.join(overridesDir.path, '$stem.yaml'));
  }
  final barrels = StringBuffer('''
umbrellaFile: terradart_google
umbrellaDoc: |-
  /// Google umbrella.
umbrellaExtraExports: []
barrels:
''');
  final barrelDocs = {
    'google_pubsub_topic': ('pubsub', 'Pub/Sub.'),
    'google_cloud_scheduler_job': ('cloud_scheduler', 'Cloud Scheduler.'),
    'data_google_pubsub_topic': ('data', 'Data sources.'),
  };
  final writtenBarrels = <String>{};
  for (final stem in stems) {
    final (barrel, doc) = barrelDocs[stem]!;
    if (!writtenBarrels.add(barrel)) continue;
    barrels.writeln('  $barrel:');
    barrels.writeln('    doc: |-');
    barrels.writeln('      /// $doc');
  }
  final manifest = File(p.join(dir.path, '_subset_barrels.yaml'))
    ..writeAsStringSync(barrels.toString());
  return (overridesDir: overridesDir.path, barrelsManifest: manifest.path);
}

void main() {
  group('WrapCommand args parse', () {
    test('wrap command is registered', () {
      final runner = buildCliRunner();
      final wrap = runner.commands['wrap'];
      expect(wrap, isNotNull);
      expect(wrap!.name, 'wrap');
    });

    test('--source missing returns dataError', () async {
      final runner = buildCliRunner();
      final code = await runner.run(['wrap', '--provider', 'hashicorp/google']);
      expect(code, CliExitCodes.dataError);
    });

    test('invalid --provider format throws UsageException', () {
      final runner = buildCliRunner();
      expect(
        () => runner.run(['wrap', '--provider', 'INVALID', '--source', '/tmp']),
        throwsA(isA<UsageException>()),
      );
    });
  });

  group('WrapCommand integration', () {
    late Directory tmpOut;
    late int? wrapCode;

    setUpAll(() async {
      tmpOut = await Directory.systemTemp.createTemp('phase4_wrap_');
      wrapCode = await buildCliRunner().run([
        'wrap',
        '--provider',
        'hashicorp/google',
        '--mm-groups',
        '--discovery-enums',
        '--required-apis',
        p.join('..', '..', 'tool', 'required_apis.yaml'),
        '--source',
        p.join('test', 'fixtures', 'wrap', 'source'),
        '--output',
        _libSrcOut(tmpOut),
      ]);
    });

    tearDownAll(() async {
      if (tmpOut.existsSync()) await tmpOut.delete(recursive: true);
    });

    test('emits exactly the generated files committed to terradart_google '
        '(wrappers, _catalog.g.dart, _provider_version.g.dart, barrels, '
        'umbrella)', () {
      expect(wrapCode, 0);

      final files = <String>[];
      for (final ent in Directory(tmpOut.path).listSync(recursive: true)) {
        if (ent is File && ent.path.endsWith('.dart')) {
          files.add(p.relative(ent.path, from: tmpOut.path));
        }
      }
      final committedRoot = p.join('..', 'terradart_google');
      final committed = <String>[
        for (final ent in Directory(
          p.join(committedRoot, 'lib'),
        ).listSync(recursive: true))
          if (ent is File &&
              ent.path.endsWith('.dart') &&
              ent.readAsLinesSync().first.startsWith(
                '// GENERATED FILE - DO NOT EDIT',
              ))
            p.relative(ent.path, from: committedRoot),
      ];
      expect(files.toSet(), committed.toSet());
      expect(files, contains(p.join('lib', 'src', '_catalog.g.dart')));
      expect(files, contains(p.join('lib', 'src', '_provider_version.g.dart')));
      expect(
        files,
        contains(p.join('lib', 'src', 'pubsub', 'google_pubsub_topic.dart')),
      );
      expect(
        files,
        contains(p.join('lib', 'src', 'data', 'google_project.dart')),
      );
      expect(files, contains(p.join('lib', 'pubsub.dart')));
      expect(files, contains(p.join('lib', 'data.dart')));
      expect(files, contains(p.join('lib', 'cloud_sql.dart')));
      expect(files, isNot(contains(p.join('lib', 'sql.dart'))));
      expect(files, contains(p.join('lib', 'terradart_google.dart')));
      expect(
        files,
        isNot(
          contains(
            p.join(
              'lib',
              'src',
              'generated',
              'data_google_project.schema.dart',
            ),
          ),
        ),
      );
    });

    test('all generated files start with the generated marker', () {
      expect(wrapCode, 0);
      for (final ent in Directory(tmpOut.path).listSync(recursive: true)) {
        if (ent is File && ent.path.endsWith('.dart')) {
          final firstLine = ent.readAsLinesSync().first;
          expect(
            firstLine,
            '// GENERATED FILE - DO NOT EDIT',
            reason: ent.path,
          );
        }
      }
    });
  });

  group('WrapCommand --check', () {
    List<String> subsetArgs(
      Directory tmp,
      ({String overridesDir, String barrelsManifest}) subset, [
      List<String> extra = const [],
    ]) => [
      'wrap',
      '--provider',
      'hashicorp/google',
      '--mm-groups',
      '--discovery-enums',
      '--source',
      p.join('test', 'fixtures', 'wrap', 'source'),
      '--output',
      _libSrcOut(tmp),
      '--overrides-root',
      subset.overridesDir,
      '--barrels-manifest',
      subset.barrelsManifest,
      ...extra,
    ];

    test('exit 0 when generated matches existing', () async {
      final tmpOut = await Directory.systemTemp.createTemp('phase4_check_');
      try {
        final subset = _prepareGoogleSubset(tmpOut);
        await buildCliRunner().run(subsetArgs(tmpOut, subset));
        final code = await buildCliRunner().run(
          subsetArgs(tmpOut, subset, ['--check']),
        );
        expect(code, 0);
      } finally {
        await tmpOut.delete(recursive: true);
      }
    });

    test('exit non-zero when one file differs', () async {
      final tmpOut = await Directory.systemTemp.createTemp('phase4_check_');
      try {
        final subset = _prepareGoogleSubset(tmpOut);
        await buildCliRunner().run(subsetArgs(tmpOut, subset));
        final f = File(
          p.join(_libSrcOut(tmpOut), 'pubsub', 'google_pubsub_topic.dart'),
        );
        var src = f.readAsStringSync();
        src = src.replaceFirst(
          'class GooglePubsubTopic',
          'class GooglePubsubTopicMUTATED',
        );
        f.writeAsStringSync(src);
        final code = await buildCliRunner().run(
          subsetArgs(tmpOut, subset, ['--check']),
        );
        expect(code, isNot(0));
      } finally {
        await tmpOut.delete(recursive: true);
      }
    });

    test('aggregates multiple file diffs (still non-zero)', () async {
      final tmpOut = await Directory.systemTemp.createTemp('phase4_check_');
      try {
        final subset = _prepareGoogleSubset(tmpOut);
        await buildCliRunner().run(subsetArgs(tmpOut, subset));
        for (final rel in [
          p.join('src', 'pubsub', 'google_pubsub_topic.dart'),
          p.join('src', 'data', 'google_pubsub_topic.dart'),
          'pubsub.dart',
        ]) {
          final f = File(p.join(tmpOut.path, 'lib', rel));
          f.writeAsStringSync('${f.readAsStringSync()}\n// trailing edit\n');
        }
        final code = await buildCliRunner().run(
          subsetArgs(tmpOut, subset, ['--check']),
        );
        expect(code, isNot(0));
      } finally {
        await tmpOut.delete(recursive: true);
      }
    });
  });

  group('WrapCommand orphaned generated files', () {
    const generatedOrphan =
        '// GENERATED FILE - DO NOT EDIT\n'
        '// Run `terradart wrap` to regenerate.\n'
        'final class GoogleRemovedThing {}\n';
    const handWritten = '// hand-written, not generated\nclass Foo {}\n';

    List<String> wrapArgs(Directory tmp, [List<String> extra = const []]) => [
      'wrap',
      '--provider',
      'hashicorp/google',
      '--mm-groups',
      '--discovery-enums',
      '--source',
      p.join('test', 'fixtures', 'wrap', 'source'),
      '--output',
      _libSrcOut(tmp),
      ...extra,
    ];

    List<String> subsetWrapArgs(
      Directory tmp,
      ({String overridesDir, String barrelsManifest}) subset, [
      List<String> extra = const [],
    ]) => wrapArgs(tmp, [
      '--overrides-root',
      subset.overridesDir,
      '--barrels-manifest',
      subset.barrelsManifest,
      ...extra,
    ]);

    test(
      '--check fails on a generated wrapper and barrel nothing emits',
      () async {
        final tmpOut = await Directory.systemTemp.createTemp('orphan_check_');
        try {
          final subset = _prepareGoogleSubset(tmpOut);
          expect(await buildCliRunner().run(subsetWrapArgs(tmpOut, subset)), 0);
          final wrapper =
              File(
                  p.join(
                    _libSrcOut(tmpOut),
                    'removed',
                    'google_removed_thing.dart',
                  ),
                )
                ..createSync(recursive: true)
                ..writeAsStringSync(generatedOrphan);
          final barrel = File(p.join(tmpOut.path, 'lib', 'removed.dart'))
            ..writeAsStringSync(generatedOrphan);

          expect(
            await buildCliRunner().run(
              subsetWrapArgs(tmpOut, subset, ['--check']),
            ),
            CliExitCodes.dataError,
          );
          expect(wrapper.existsSync(), isTrue, reason: '--check never writes');
          expect(barrel.existsSync(), isTrue, reason: '--check never writes');
        } finally {
          await tmpOut.delete(recursive: true);
        }
      },
    );

    test(
      'a full wrap deletes orphans and leaves hand-written files alone',
      () async {
        final tmpOut = await Directory.systemTemp.createTemp('orphan_regen_');
        try {
          final subset = _prepareGoogleSubset(tmpOut);
          expect(await buildCliRunner().run(subsetWrapArgs(tmpOut, subset)), 0);
          final orphanDir = Directory(p.join(_libSrcOut(tmpOut), 'removed'));
          final wrapper =
              File(p.join(orphanDir.path, 'google_removed_thing.dart'))
                ..createSync(recursive: true)
                ..writeAsStringSync(generatedOrphan);
          final barrel = File(p.join(tmpOut.path, 'lib', 'removed.dart'))
            ..writeAsStringSync(generatedOrphan);
          final manual = File(p.join(_libSrcOut(tmpOut), 'apis.dart'))
            ..writeAsStringSync(handWritten);
          final manualBarrel = File(p.join(tmpOut.path, 'lib', 'provider.dart'))
            ..writeAsStringSync(handWritten);

          expect(await buildCliRunner().run(subsetWrapArgs(tmpOut, subset)), 0);
          expect(wrapper.existsSync(), isFalse);
          expect(orphanDir.existsSync(), isFalse);
          expect(barrel.existsSync(), isFalse);
          expect(manual.readAsStringSync(), handWritten);
          expect(manualBarrel.readAsStringSync(), handWritten);
          expect(
            await buildCliRunner().run(
              subsetWrapArgs(tmpOut, subset, ['--check']),
            ),
            0,
          );
        } finally {
          await tmpOut.delete(recursive: true);
        }
      },
      timeout: const Timeout(Duration(minutes: 3)),
    );

    test('--only never judges or deletes the rest of the tree', () async {
      final tmpOut = await Directory.systemTemp.createTemp('orphan_only_');
      try {
        final wrapper =
            File(
                p.join(
                  _libSrcOut(tmpOut),
                  'removed',
                  'google_removed_thing.dart',
                ),
              )
              ..createSync(recursive: true)
              ..writeAsStringSync(generatedOrphan);
        expect(
          await buildCliRunner().run(
            wrapArgs(tmpOut, ['--only', 'google_pubsub_topic']),
          ),
          0,
        );
        expect(wrapper.existsSync(), isTrue);
      } finally {
        await tmpOut.delete(recursive: true);
      }
    });

    test(
      '--only never takes a reference target from a data-source wrapper',
      () async {
        final tmpOut = await Directory.systemTemp.createTemp('refs_only_');
        try {
          File(p.join(_libSrcOut(tmpOut), 'data', 'google_pubsub_topic.dart'))
            ..createSync(recursive: true)
            ..writeAsStringSync(generatedOrphan);
          final ledger = File(p.join(tmpOut.path, 'refs.yaml'))
            ..writeAsStringSync('''
hashicorp/google:
  - target: google_pubsub_topic
    attribute: id
    slots: '^topic\$'
''');
          final err = StringBuffer();
          final code = await IOOverrides.runZoned(
            () => buildCliRunner().run(
              wrapArgs(tmpOut, [
                '--only',
                'google_pubsub_subscription',
                '--reference-targets',
                ledger.path,
                '--typed-references',
              ]),
            ),
            stderr: () => _BufferSink(err),
          );
          expect(code, CliExitCodes.dataError);
          expect(
            err.toString(),
            contains('google_pubsub_topic: target is not a curated resource'),
          );
        } finally {
          await tmpOut.delete(recursive: true);
        }
      },
    );

    group('a matched input a hand-written helper keeps a string', () {
      const untyped =
          'reference input not typed: google_network_connectivity_spoke'
          '.linked_producer_vpc_network.network';

      Future<({int? code, String err})> wrapSpoke({String exclude = ''}) async {
        final tmpOut = await Directory.systemTemp.createTemp('refs_untyped_');
        try {
          File(
              p.join(
                _libSrcOut(tmpOut),
                'compute',
                'google_compute_network.dart',
              ),
            )
            ..createSync(recursive: true)
            ..writeAsStringSync(generatedOrphan);
          final ledger = File(p.join(tmpOut.path, 'refs.yaml'))
            ..writeAsStringSync('''
hashicorp/google:
  - target: google_compute_network
    attribute: id
    slots: '(^|\\.)network\$'
$exclude''');
          final overridesDir = Directory(p.join(tmpOut.path, 'overrides'))
            ..createSync();
          File(
            p.join(overridesDir.path, 'google_network_connectivity_spoke.yaml'),
          ).writeAsStringSync('''
outputDir: network
prelude: |
  final class ProducerVpc {
    const ProducerVpc({required this.network, required this.peering});
    final TfArg<String> network;
    final TfArg<String> peering;
    Map<String, Object?> encode() =>
        {'network': network.toTfJson(), 'peering': peering.toTfJson()};
  }
customSlots:
  linked_producer_vpc_network:
    paramDeclaration: 'ProducerVpc? linkedProducerVpcNetwork'
    argMapEntry: "if (linkedProducerVpcNetwork != null) 'linked_producer_vpc_network': TfArg.literal([linkedProducerVpcNetwork.encode()]),"
paramOrder:
  - name
  - location
  - hub
  - linked_producer_vpc_network
''');
          final err = StringBuffer();
          final code = await IOOverrides.runZoned(
            () => buildCliRunner().run(
              wrapArgs(tmpOut, [
                '--overrides-root',
                overridesDir.path,
                '--only',
                'google_network_connectivity_spoke',
                '--reference-targets',
                ledger.path,
                '--typed-references',
              ]),
            ),
            stderr: () => _BufferSink(err),
          );
          return (code: code, err: err.toString());
        } finally {
          await tmpOut.delete(recursive: true);
        }
      }

      test('fails the wrap (E406)', () async {
        final run = await wrapSpoke();
        expect(run.code, CliExitCodes.dataError);
        expect(run.err, contains('[E406] terradart wrap: $untyped'));
      });

      test('passes once the rule excludes it', () async {
        final run = await wrapSpoke(
          exclude: '''
    exclude:
      - google_network_connectivity_spoke.linked_producer_vpc_network.network
''',
        );
        expect(run.code, 0);
        expect(run.err, isNot(contains(untyped)));
      });
    });
  });

  group('WrapCommand --force', () {
    test('refuses to overwrite non-generated file by default (E401)', () async {
      final tmpOut = await Directory.systemTemp.createTemp('phase4_force_');
      try {
        final dir = Directory(p.join(_libSrcOut(tmpOut), 'pubsub'));
        dir.createSync(recursive: true);
        const preExisting = '// hand-written, not generated\nclass Foo {}\n';
        final f = File(p.join(dir.path, 'google_pubsub_topic.dart'));
        f.writeAsStringSync(preExisting);

        final code = await buildCliRunner().run([
          'wrap',
          '--provider',
          'hashicorp/google',
          '--mm-groups',
          '--discovery-enums',
          '--source',
          p.join('test', 'fixtures', 'wrap', 'source'),
          '--output',
          _libSrcOut(tmpOut),
          '--only',
          'google_pubsub_topic',
        ]);
        expect(code, isNot(0));
        expect(f.readAsStringSync(), preExisting);
      } finally {
        await tmpOut.delete(recursive: true);
      }
    });

    test('--force overwrites the non-generated file', () async {
      final tmpOut = await Directory.systemTemp.createTemp('phase4_force_');
      try {
        final dir = Directory(p.join(_libSrcOut(tmpOut), 'pubsub'));
        dir.createSync(recursive: true);
        final f = File(p.join(dir.path, 'google_pubsub_topic.dart'));
        f.writeAsStringSync('// hand-written, not generated\nclass Foo {}\n');

        final code = await buildCliRunner().run([
          'wrap',
          '--provider',
          'hashicorp/google',
          '--mm-groups',
          '--discovery-enums',
          '--source',
          p.join('test', 'fixtures', 'wrap', 'source'),
          '--output',
          _libSrcOut(tmpOut),
          '--only',
          'google_pubsub_topic',
          '--force',
        ]);
        expect(code, 0);
        expect(f.readAsStringSync().startsWith('// GENERATED FILE'), isTrue);
      } finally {
        await tmpOut.delete(recursive: true);
      }
    });
  });

  group('WrapCommand --only', () {
    test('emits the resource wrapper plus its data-source twin', () async {
      final tmpOut = await Directory.systemTemp.createTemp('phase4_only_');
      try {
        final code = await buildCliRunner().run([
          'wrap',
          '--provider',
          'hashicorp/google',
          '--mm-groups',
          '--discovery-enums',
          '--source',
          p.join('test', 'fixtures', 'wrap', 'source'),
          '--output',
          _libSrcOut(tmpOut),
          '--only',
          'google_pubsub_topic',
        ]);
        expect(code, 0);

        final files = <String>[];
        for (final ent in Directory(tmpOut.path).listSync(recursive: true)) {
          if (ent is File && ent.path.endsWith('.dart')) {
            files.add(p.relative(ent.path, from: tmpOut.path));
          }
        }
        expect(files, hasLength(2));
        expect(
          files,
          contains(p.join('lib', 'src', 'pubsub', 'google_pubsub_topic.dart')),
        );
        expect(
          files,
          contains(p.join('lib', 'src', 'data', 'google_pubsub_topic.dart')),
        );
        expect(files, isNot(contains(p.join('lib', 'src', '_catalog.g.dart'))));
        expect(files, isNot(contains(p.join('lib', 'pubsub.dart'))));
      } finally {
        await tmpOut.delete(recursive: true);
      }
    });

    test('--only data_<type> emits only the data-source wrapper', () async {
      final tmpOut = await Directory.systemTemp.createTemp('phase4_only_data_');
      try {
        final code = await buildCliRunner().run([
          'wrap',
          '--provider',
          'hashicorp/google',
          '--mm-groups',
          '--discovery-enums',
          '--source',
          p.join('test', 'fixtures', 'wrap', 'source'),
          '--output',
          _libSrcOut(tmpOut),
          '--only',
          'data_google_pubsub_topic',
        ]);
        expect(code, 0);

        final files = <String>[];
        for (final ent in Directory(tmpOut.path).listSync(recursive: true)) {
          if (ent is File && ent.path.endsWith('.dart')) {
            files.add(p.relative(ent.path, from: tmpOut.path));
          }
        }
        expect(files, hasLength(1));
        expect(
          files,
          contains(p.join('lib', 'src', 'data', 'google_pubsub_topic.dart')),
        );
      } finally {
        await tmpOut.delete(recursive: true);
      }
    });

    test('unknown --only target exits with dataError', () async {
      final tmpOut = await Directory.systemTemp.createTemp('phase4_only_');
      try {
        final code = await buildCliRunner().run([
          'wrap',
          '--provider',
          'hashicorp/google',
          '--mm-groups',
          '--discovery-enums',
          '--source',
          p.join('test', 'fixtures', 'wrap', 'source'),
          '--output',
          _libSrcOut(tmpOut),
          '--only',
          'google_no_such_resource',
        ]);
        expect(code, CliExitCodes.dataError);
      } finally {
        await tmpOut.delete(recursive: true);
      }
    });
  });

  group('WrapCommand MM YAML', () {
    test('malformed MM YAML exits with dataError (E405)', () async {
      final tmpSrc = await Directory.systemTemp.createTemp('phase4_mm_bad_');
      final tmpOut = await Directory.systemTemp.createTemp('phase4_mm_out_');
      try {
        final fixtureSchema = File(
          p.join('test', 'fixtures', 'wrap', 'source', 'schema.json'),
        );
        File(
          p.join(tmpSrc.path, 'schema.json'),
        ).writeAsStringSync(fixtureSchema.readAsStringSync());
        final mmDir = Directory(p.join(tmpSrc.path, 'mm'));
        mmDir.createSync(recursive: true);
        File(
          p.join(mmDir.path, 'google_pubsub_schema.yaml'),
        ).writeAsStringSync('{ : : :');

        final errBuf = StringBuffer();
        final code = await IOOverrides.runZoned(
          () => buildCliRunner().run([
            'wrap',
            '--provider',
            'hashicorp/google',
            '--mm-groups',
            '--source',
            tmpSrc.path,
            '--output',
            _libSrcOut(tmpOut),
          ]),
          stderr: () => _BufferSink(errBuf),
        );
        expect(code, CliExitCodes.dataError);
        expect(errBuf.toString(), contains('[E405]'));
        expect(errBuf.toString(), contains('malformed MM YAML'));
      } finally {
        await tmpSrc.delete(recursive: true);
        await tmpOut.delete(recursive: true);
      }
    });

    test('valid MM enum_values flow through wrap into a derived Dart enum '
        '(happy path)', () async {
      final tmpSrc = await Directory.systemTemp.createTemp('phase4_mm_ok_src_');
      final tmpOut = await Directory.systemTemp.createTemp('phase4_mm_ok_out_');
      try {
        final fixtureSchema = File(
          p.join('test', 'fixtures', 'wrap', 'source', 'schema.json'),
        );
        File(
          p.join(tmpSrc.path, 'schema.json'),
        ).writeAsStringSync(fixtureSchema.readAsStringSync());

        final fixtureMm = File(
          p.join(
            'test',
            'fixtures',
            'wrap',
            'source',
            'mm',
            'google_pubsub_schema.yaml',
          ),
        );
        final mmDir = Directory(p.join(tmpSrc.path, 'mm'));
        mmDir.createSync(recursive: true);
        File(
          p.join(mmDir.path, 'google_pubsub_schema.yaml'),
        ).writeAsStringSync(fixtureMm.readAsStringSync());

        final code = await buildCliRunner().run([
          'wrap',
          '--provider',
          'hashicorp/google',
          '--mm-groups',
          '--source',
          tmpSrc.path,
          '--output',
          _libSrcOut(tmpOut),
          '--only',
          'google_pubsub_schema',
        ]);
        expect(code, CliExitCodes.success);

        final outFile = File(
          p.join(_libSrcOut(tmpOut), 'pubsub', 'google_pubsub_schema.dart'),
        );
        expect(outFile.existsSync(), isTrue);
        final contents = outFile.readAsStringSync();
        expect(
          contents,
          contains('extension type const PubsubSchemaType._(TfArg<String> _)'),
        );
        expect(contents, contains("TfArgLiteral('TYPE_UNSPECIFIED')"));
      } finally {
        await tmpSrc.delete(recursive: true);
        await tmpOut.delete(recursive: true);
      }
    });
  });

  group('WrapCommand --discovery-enums', () {
    late Directory tmpSrc;
    late Directory tmpOut;
    setUp(() async {
      tmpSrc = await Directory.systemTemp.createTemp('wrap_discovery_src_');
      tmpOut = await Directory.systemTemp.createTemp('wrap_discovery_out_');
      File(p.join(tmpSrc.path, 'schema.json')).writeAsStringSync(
        File(
          p.join('test', 'fixtures', 'wrap', 'source', 'schema.json'),
        ).readAsStringSync(),
      );
    });
    tearDown(() async {
      await tmpSrc.delete(recursive: true);
      await tmpOut.delete(recursive: true);
    });

    Future<(int?, String)> wrap(List<String> flags) async {
      final errBuf = StringBuffer();
      final code = await IOOverrides.runZoned(
        () => buildCliRunner().run([
          'wrap',
          '--provider',
          'hashicorp/google',
          ...flags,
          '--discovery-enums',
          '--source',
          tmpSrc.path,
          '--output',
          _libSrcOut(tmpOut),
          '--only',
          'google_pubsub_schema',
        ]),
        stderr: () => _BufferSink(errBuf),
      );
      return (code, errBuf.toString());
    }

    test('needs --mm-groups or --mm-hints', () async {
      final (code, err) = await wrap(const []);
      expect(code, CliExitCodes.dataError);
      expect(err, contains('needs --mm-groups or --mm-hints'));
    });

    test('fails closed without a Discovery copy (E405)', () async {
      final (code, err) = await wrap(const ['--mm-groups']);
      expect(code, CliExitCodes.dataError);
      expect(err, allOf(contains('[E405]'), contains('roots.yaml')));
    });

    test('fails on a malformed Discovery copy (E405)', () async {
      final dir = Directory(p.join(tmpSrc.path, 'discovery'))..createSync();
      File(p.join(dir.path, 'roots.yaml')).writeAsStringSync('{}');
      File(p.join(dir.path, 'pubsub.v1.json')).writeAsStringSync('{}');
      final (code, err) = await wrap(const ['--mm-groups']);
      expect(code, CliExitCodes.dataError);
      expect(err, allOf(contains('[E405]'), contains('malformed Discovery')));
    });

    test('wraps against a valid copy', () async {
      final dir = Directory(p.join(tmpSrc.path, 'discovery'))..createSync();
      File(p.join(dir.path, 'roots.yaml')).writeAsStringSync('{}');
      final (code, err) = await wrap(const ['--mm-groups']);
      expect(code, CliExitCodes.success, reason: err);
    });
  });

  group('WrapCommand fixture-driven', () {
    test(
      'output matches expected_output exactly (13 files; Plan 5.X)',
      () async {
        final tmpOut = await Directory.systemTemp.createTemp('phase4_fix_');
        _writePubspec(tmpOut, 'terradart_google');
        try {
          final fixtureDir = Directory(
            p.join('test', 'fixtures', 'wrap', 'expected_output'),
          );
          for (final fixFile
              in fixtureDir.listSync(recursive: true).whereType<File>()) {
            final stem = p.basename(fixFile.path).split('.').first;
            final code = await buildCliRunner().run([
              'wrap',
              '--provider',
              'hashicorp/google',
              '--source',
              p.join('test', 'fixtures', 'wrap', 'source'),
              '--output',
              _libSrcOut(tmpOut),
              '--only',
              stem,
            ]);
            expect(code, 0, reason: stem);
          }

          var checked = 0;
          for (final fixFile
              in fixtureDir.listSync(recursive: true).whereType<File>()) {
            final rel = p.relative(fixFile.path, from: fixtureDir.path);
            final actualRel = rel.endsWith('.golden')
                ? rel.substring(0, rel.length - '.golden'.length)
                : rel;
            final actualPath = p.join(_libSrcOut(tmpOut), actualRel);
            expectGolden(File(actualPath).readAsStringSync(), fixFile.path);
            checked++;
          }
          expect(
            checked,
            13,
            reason:
                'fixture must hold exactly 13 files (Plan 5.X: dropped '
                'generated/data_google_project.schema.dart.golden along with '
                'the rest of Layer 1)',
          );
        } finally {
          await tmpOut.delete(recursive: true);
        }
      },
    );
  });

  group('WrapCommand deriveNestedTypes (dark launch)', () {
    test('a temp deriveNestedTypes:true override derives a typed nested '
        'class, narrows the ctor param, and flows into the catalog + a '
        'barrel', () async {
      const terraformType = 'google_app_engine_domain_mapping';
      final tmpOverrideDir = await Directory.systemTemp.createTemp(
        'phase4_nested_types_',
      );
      try {
        await File(
          p.join(tmpOverrideDir.path, '$terraformType.yaml'),
        ).writeAsString('''
outputDir: app
deriveNestedTypes: true
paramOrder:
  - domain_name
  - ssl_settings
''');
        final loaded = YamlOverrideLoader(
          rootDir: tmpOverrideDir.path,
        ).load().resources;
        expect(loaded.keys, [terraformType]);

        final schemaSrc = File(
          p.join('test', 'fixtures', 'wrap', 'source', 'schema.json'),
        ).readAsStringSync();
        final ir = const SchemaJsonParser().parseString(schemaSrc);
        final def = ir.resources[terraformType]!;

        final emitter = WrapperEmitter(
          overrides: loaded,
          rawResourceSchemas: {
            terraformType: rawResourceBlockFromJson(schemaSrc, terraformType),
          },
        );
        final raw = emitter.emit(def, providerSource: 'hashicorp/google');
        final formatter = packageFormatter('../terradart_google');
        final formatted = formatter.format(raw);

        expect(
          formatted,
          contains('final class AppEngineDomainMappingSslSettings {'),
        );
        expect(
          formatted,
          contains(
            'extension type const AppEngineDomainMappingSslManagementType._(',
          ),
        );
        expect(formatted, contains('implements TfArg<String> {'));

        expect(
          formatted,
          contains('AppEngineDomainMappingSslSettings? sslSettings'),
        );
        expect(
          formatted,
          isNot(contains('TfArg<Map<String, dynamic>>? sslSettings')),
        );

        expect(formatted, contains('if (sslSettings != null)'));
        expect(formatted, contains('TfArg.literal(sslSettings.encode())'));

        final entry = buildCatalogEntry(
          tfType: terraformType,
          override: loaded[terraformType]!,
          def: def,
          kind: 'resource',
          emittedSource: formatted,
        );
        expect(
          entry.nestedTypes,
          containsAll([
            'AppEngineDomainMappingSslSettings',
            'AppEngineDomainMappingSslManagementType',
          ]),
        );

        final barrelFiles = buildBarrelFiles(
          entries: [entry],
          manifest: const BarrelManifest(
            umbrellaDoc: '/// Umbrella.',
            umbrellaExtraExports: [],
            barrels: {'app': BarrelSpec(doc: '/// App Engine.')},
          ),
        );
        expect(
          barrelFiles['app'],
          contains('AppEngineDomainMappingSslSettings'),
        );
        expect(
          barrelFiles['app'],
          contains('AppEngineDomainMappingSslManagementType'),
        );
      } finally {
        await tmpOverrideDir.delete(recursive: true);
      }
    });
  });

  group('WrapCommand provider parameterization', () {
    test('wraps a non-google provider from a custom overrides root and '
        'barrels manifest, without an mm/ directory', () async {
      final tmp = await Directory.systemTemp.createTemp('wrap_beta_');
      try {
        final sourceDir = Directory(p.join(tmp.path, 'source'))..createSync();
        File(p.join(sourceDir.path, 'schema.json')).writeAsStringSync(
          jsonEncode({
            'format_version': '1.0',
            'provider_schemas': {
              'registry.terraform.io/hashicorp/google-beta': {
                'resource_schemas': {
                  'google_project_service_identity': {
                    'version': 0,
                    'block': {
                      'attributes': {
                        'id': {'type': 'string', 'computed': true},
                        'project': {
                          'type': 'string',
                          'optional': true,
                          'computed': true,
                        },
                        'service': {'type': 'string', 'required': true},
                        'email': {'type': 'string', 'computed': true},
                      },
                    },
                  },
                },
              },
            },
          }),
        );

        final overridesDir = Directory(p.join(tmp.path, 'overrides'))
          ..createSync();
        File(
          p.join(overridesDir.path, 'google_project_service_identity.yaml'),
        ).writeAsStringSync('''
outputDir: project
deriveClassDoc: true
deriveOutputGetters: true

paramOrder:
  - service
  - project
''');

        final manifestFile = File(p.join(tmp.path, 'barrels_beta.yaml'))
          ..writeAsStringSync('''
umbrellaFile: terradart_google_beta
umbrellaDoc: |-
  /// google-beta curated surface umbrella.
umbrellaExtraExports: []
barrels:
  project:
    doc: |-
      /// Project-level beta resources.
''');

        final runner = buildCliRunner();
        final code = await runner.run([
          'wrap',
          '--provider',
          'hashicorp/google-beta',
          '--source',
          sourceDir.path,
          '--output',
          _libSrcOut(tmp),
          '--overrides-root',
          overridesDir.path,
          '--barrels-manifest',
          manifestFile.path,
          '--resource-provider',
          'google-beta',
        ]);
        expect(code, 0);

        final wrapper = File(
          p.join(
            _libSrcOut(tmp),
            'project',
            'google_project_service_identity.dart',
          ),
        ).readAsStringSync();
        expect(
          wrapper,
          contains("String get defaultProvider => 'google-beta';"),
          reason:
              'beta resources share the google_* prefix and must pin '
              'defaultProvider',
        );

        final files = <String>[];
        for (final ent in Directory(tmp.path).listSync(recursive: true)) {
          if (ent is File && ent.path.endsWith('.dart')) {
            files.add(p.relative(ent.path, from: tmp.path));
          }
        }
        expect(
          files,
          contains(
            p.join(
              'lib',
              'src',
              'project',
              'google_project_service_identity.dart',
            ),
          ),
        );
        expect(files, contains(p.join('lib', 'project.dart')));
        expect(files, contains(p.join('lib', 'terradart_google_beta.dart')));
        expect(files, isNot(contains(p.join('lib', 'terradart_google.dart'))));
      } finally {
        await tmp.delete(recursive: true);
      }
    });

    test('umbrellaFile defaults to terradart_google when absent', () {
      const manifest = BarrelManifest(
        umbrellaDoc: '/// Umbrella.',
        umbrellaExtraExports: [],
        barrels: {'app': BarrelSpec(doc: '/// App.')},
      );
      expect(manifest.umbrellaFile, 'terradart_google');
    });
  });
  group('WrapCommand --migrate-manifest', () {
    test(
      'writes the manifest to the given file, named after the package',
      () async {
        final tmpOut = await Directory.systemTemp.createTemp(
          'migrate_manifest_',
        );
        try {
          final subset = _prepareGoogleSubset(tmpOut);
          final manifestPath = p.join(
            tmpOut.path,
            'migrate',
            'lib',
            'src',
            'manifest',
            'g.dart',
          );
          _writePubspec(
            Directory(p.join(tmpOut.path, 'migrate')),
            'terradart_migrate',
          );
          final baseArgs = [
            'wrap',
            '--provider',
            'hashicorp/google',
            '--mm-groups',
            '--discovery-enums',
            '--source',
            p.join('test', 'fixtures', 'wrap', 'source'),
            '--output',
            _libSrcOut(tmpOut),
            '--overrides-root',
            subset.overridesDir,
            '--barrels-manifest',
            subset.barrelsManifest,
            '--migrate-manifest',
            manifestPath,
            '--migrate-package',
            'terradart_google',
          ];
          final code = await buildCliRunner().run(baseArgs);
          expect(code, CliExitCodes.success);

          final manifest = File(manifestPath);
          expect(manifest.existsSync(), isTrue);
          final src = manifest.readAsStringSync();
          expect(src, startsWith('// GENERATED FILE - DO NOT EDIT\n'));
          expect(src, contains("import '../migrate_manifest.dart';"));
          expect(src, contains('const MigrateManifest googleMigrateManifest'));
          expect(src, contains("package: 'terradart_google',"));
          expect(src, contains("tfType: 'google_pubsub_topic'"));
          expect(
            src,
            contains("'CloudSchedulerJobPubsubTarget': MigrateHelper("),
          );
          expect(
            File(
              p.join(_libSrcOut(tmpOut), '_migrate_manifest.g.dart'),
            ).existsSync(),
            isFalse,
          );
          expect(
            File(p.join(_libSrcOut(tmpOut), '_catalog.g.dart')).existsSync(),
            isTrue,
          );
          final formatted = DartFormatter(
            languageVersion: Version(3, 12, 0),
          ).format(src);
          expect(formatted, src);

          final checkCode = await buildCliRunner().run([
            ...baseArgs,
            '--check',
          ]);
          expect(checkCode, CliExitCodes.success);
          manifest.writeAsStringSync('$src// drift\n');
          final driftCode = await buildCliRunner().run([
            ...baseArgs,
            '--check',
          ]);
          expect(driftCode, CliExitCodes.dataError);
        } finally {
          await tmpOut.delete(recursive: true);
        }
      },
      timeout: const Timeout(Duration(minutes: 3)),
    );

    test(
      'the package name defaults to the pubspec two levels above --output',
      () async {
        final tmpOut = await Directory.systemTemp.createTemp(
          'migrate_pubspec_',
        );
        try {
          final subset = _prepareGoogleSubset(
            tmpOut,
            stems: const ['google_pubsub_topic'],
          );
          File(
            p.join(tmpOut.path, 'pubspec.yaml'),
          ).writeAsStringSync('name: terradart_fake_beta\nversion: 0.0.1\n');
          final manifestPath = p.join(tmpOut.path, 'fake_beta.g.dart');
          final code = await buildCliRunner().run([
            'wrap',
            '--provider',
            'hashicorp/google',
            '--mm-groups',
            '--discovery-enums',
            '--source',
            p.join('test', 'fixtures', 'wrap', 'source'),
            '--output',
            _libSrcOut(tmpOut),
            '--overrides-root',
            subset.overridesDir,
            '--barrels-manifest',
            subset.barrelsManifest,
            '--migrate-manifest',
            manifestPath,
          ]);
          expect(code, CliExitCodes.success);
          final src = File(manifestPath).readAsStringSync();
          expect(
            src,
            contains('const MigrateManifest fakeBetaMigrateManifest'),
          );
          expect(src, contains("package: 'terradart_fake_beta',"));
        } finally {
          await tmpOut.delete(recursive: true);
        }
      },
    );

    test('fails clearly when no package name can be determined', () async {
      final tmpOut = await Directory.systemTemp.createTemp('migrate_nopkg_');
      try {
        final code = await buildCliRunner().run([
          'wrap',
          '--provider',
          'hashicorp/google',
          '--mm-groups',
          '--discovery-enums',
          '--source',
          p.join('test', 'fixtures', 'wrap', 'source'),
          '--output',
          _libSrcOut(tmpOut),
          '--migrate-manifest',
          p.join(tmpOut.path, 'x.g.dart'),
        ]);
        expect(code, CliExitCodes.dataError);
        expect(File(p.join(tmpOut.path, 'x.g.dart')).existsSync(), isFalse);
      } finally {
        await tmpOut.delete(recursive: true);
      }
    });

    test(
      '--only skips the manifest like every whole-registry artifact',
      () async {
        final tmpOut = await Directory.systemTemp.createTemp('migrate_only_');
        try {
          final manifestPath = p.join(tmpOut.path, 'google.g.dart');
          final code = await buildCliRunner().run([
            'wrap',
            '--provider',
            'hashicorp/google',
            '--mm-groups',
            '--discovery-enums',
            '--source',
            p.join('test', 'fixtures', 'wrap', 'source'),
            '--output',
            _libSrcOut(tmpOut),
            '--only',
            'google_pubsub_schema',
            '--migrate-manifest',
            manifestPath,
            '--migrate-package',
            'terradart_google',
          ]);
          expect(code, CliExitCodes.success);
          expect(File(manifestPath).existsSync(), isFalse);
        } finally {
          await tmpOut.delete(recursive: true);
        }
      },
    );
  });

  group('WrapCommand --required-apis', () {
    late Directory tmp;
    late File ledger;
    late List<String> args;
    late String manifestPath;
    setUp(() async {
      tmp = await Directory.systemTemp.createTemp('wrap_required_apis_');
      final subset = _prepareGoogleSubset(
        tmp,
        stems: const ['google_pubsub_topic'],
      );
      File(
        p.join(subset.overridesDir, 'google_project_service.yaml'),
      ).writeAsStringSync('''
outputDir: project
dartTypeOverrides:
  service: GoogleApi
extraImports:
  - "import 'google_api.dart' show GoogleApi;"
paramOrder:
  - service
''');
      File(subset.barrelsManifest).writeAsStringSync(
        '  project:\n    doc: |-\n      /// Project.\n',
        mode: FileMode.append,
      );
      ledger = File(p.join(tmp.path, 'required_apis.yaml'))
        ..writeAsStringSync('apis:\n  google_pubsub_: pubsub.googleapis.com\n');
      manifestPath = p.join(tmp.path, 'google.g.dart');
      args = [
        'wrap',
        '--provider',
        'hashicorp/google',
        '--source',
        p.join('test', 'fixtures', 'wrap', 'source'),
        '--output',
        _libSrcOut(tmp),
        '--overrides-root',
        subset.overridesDir,
        '--barrels-manifest',
        subset.barrelsManifest,
        '--migrate-manifest',
        manifestPath,
        '--migrate-package',
        'terradart_google',
        '--required-apis',
        ledger.path,
      ];
    });
    tearDown(() => tmp.delete(recursive: true));

    Future<(int?, String)> run(List<String> extra) async {
      final err = StringBuffer();
      final code = await IOOverrides.runZoned(
        () => buildCliRunner().run([...args, ...extra]),
        stderr: () => _BufferSink(err),
      );
      return (code, err.toString());
    }

    File googleApi() =>
        File(p.join(_libSrcOut(tmp), 'project', 'google_api.dart'));

    test('emits GoogleApi, records it as an enum, and --check fails on a '
        'ledger the file no longer matches', () async {
      expect((await run(const [])).$1, CliExitCodes.success);
      final src = googleApi().readAsStringSync();
      expect(src, startsWith('// GENERATED FILE - DO NOT EDIT\n'));
      expect(src, contains('static const pubsub = GoogleApi._('));
      expect(src, contains("'google_pubsub_': GoogleApi.pubsub,"));

      final manifest = File(manifestPath)
          .readAsStringSync()
          .replaceAllMapped(RegExp(r',?\s*([)}\]])'), (m) => m[1]!)
          .replaceAllMapped(RegExp(r'([({\[])\s+'), (m) => m[1]!)
          .replaceAll(RegExp(r'\s+'), ' ');
      expect(
        manifest,
        contains(
          "'GoogleApi': MigrateEnum(name: 'GoogleApi', members: "
          "<String, String>{'pubsub.googleapis.com': 'pubsub'})",
        ),
      );
      expect(
        manifest,
        contains(
          "MigrateSlot(tfName: 'service', dartName: 'service', "
          "kind: MigrateSlotKind.enumValue, required: true, "
          "dartType: 'GoogleApi')",
        ),
      );

      expect((await run(const ['--check'])).$1, CliExitCodes.success);
      ledger.writeAsStringSync(
        'apis:\n'
        '  google_pubsub_: pubsub.googleapis.com\n'
        '  google_redis_: redis.googleapis.com\n',
      );
      final (code, err) = await run(const ['--check']);
      expect(code, CliExitCodes.dataError);
      expect(err, contains('project/google_api.dart: bytes differ'));
    }, timeout: const Timeout(Duration(minutes: 3)));

    test('fails (E406) on a malformed or missing ledger', () async {
      ledger.writeAsStringSync('apis:\n  google_pubsub_: pubsub.example.com\n');
      final (code, err) = await run(const []);
      expect(code, CliExitCodes.dataError);
      expect(err, contains('[E406] terradart wrap: ${ledger.path}: apis:'));
      expect(googleApi().existsSync(), isFalse);

      ledger.deleteSync();
      final (missing, missingErr) = await run(const []);
      expect(missing, CliExitCodes.dataError);
      expect(missingErr, contains('[E406]'));
    });

    test('--only leaves GoogleApi alone', () async {
      final (code, _) = await run(const ['--only', 'google_pubsub_topic']);
      expect(code, CliExitCodes.success);
      expect(googleApi().existsSync(), isFalse);
    });
  });

  group('WrapCommand --provider-enums', () {
    late Directory tmp;
    late String source;
    late String overrides;

    setUp(() {
      tmp = Directory.systemTemp.createTempSync('wrap_provider_enums_');
      source = p.join(tmp.path, 'source');
      overrides = p.join(tmp.path, 'overrides');
      Directory(p.join(source, 'hints')).createSync(recursive: true);
      Directory(overrides).createSync();
      File(p.join(source, 'provider_version.txt')).writeAsStringSync('1.0.0\n');
      File(p.join(source, 'schema.json')).writeAsStringSync(
        jsonEncode({
          'format_version': '1.0',
          'provider_schemas': {
            'registry.terraform.io/example/x': {
              'resource_schemas': {
                'x_thing': {
                  'version': 0,
                  'block': {
                    'attributes': {
                      'id': {'type': 'string', 'computed': true},
                      'name': {'type': 'string', 'required': true},
                      'mode': {
                        'type': 'string',
                        'optional': true,
                        'description':
                            'Mode.\nAvailable values: "fast", "slow".',
                      },
                      'kind': {'type': 'string', 'optional': true},
                      'regions': {
                        'type': ['list', 'string'],
                        'optional': true,
                      },
                      'grants': {
                        'type': ['set', 'string'],
                        'required': true,
                      },
                      'settings': {
                        'optional': true,
                        'nested_type': {
                          'nesting_mode': 'single',
                          'attributes': {
                            'level': {
                              'type': 'string',
                              'optional': true,
                              'description': 'Available values: "low", "high".',
                            },
                          },
                        },
                      },
                    },
                  },
                },
              },
            },
          },
        }),
      );
      File(p.join(source, 'hints', 'x_thing.yaml')).writeAsStringSync('''
provider_version: "1.0.0"
properties:
  - api_name: kind
    enum_values: ["k1", "k2"]
  - api_name: regions
    enum_values: ["WNAM", "ENAM"]
  - api_name: grants
    enum_values: ["code"]
''');
      File(p.join(overrides, 'x_thing.yaml')).writeAsStringSync('''
outputDir: thing
deriveEnums: true
deriveNestedTypes: true
paramOrder: [name, mode, kind, regions, grants, settings]
''');
    });
    tearDown(() => tmp.deleteSync(recursive: true));

    Future<(int, String)> wrap({required bool providerEnums}) async {
      final err = StringBuffer();
      final code = await IOOverrides.runZoned(
        () => buildCliRunner().run([
          'wrap',
          '--provider',
          'example/x',
          '--source',
          source,
          '--output',
          _libSrcOut(tmp),
          '--overrides-root',
          overrides,
          '--only',
          'x_thing',
          if (providerEnums) '--provider-enums',
        ]),
        stderr: () => _BufferSink(err),
      );
      return (code!, err.toString());
    }

    String emitted() => File(
      p.join(_libSrcOut(tmp), 'thing', 'x_thing.dart'),
    ).readAsStringSync();

    test('off: the dialect and the hints are ignored', () async {
      final (code, _) = await wrap(providerEnums: false);
      expect(code, CliExitCodes.success);
      final src = emitted();
      expect(src, contains('TfArg<String>? mode'));
      expect(src, contains('TfArg<String>? kind'));
      expect(src, contains('TfArg<String>? level'));
      expect(src, contains('TfArg<List<String>>? regions'));
      expect(src, isNot(contains('implements TfArg<String>')));
    });

    test(
      'on: descriptions and hints type top-level and nested inputs',
      () async {
        final (code, _) = await wrap(providerEnums: true);
        expect(code, CliExitCodes.success);
        final src = emitted();
        expect(src, contains('XThingMode? mode'));
        expect(src, contains('XThingKind? kind'));
        expect(src, contains('XThingLevel? level'));
        expect(src, contains("TfArgLiteral('fast')"));
        expect(src, contains("TfArgLiteral('k1')"));
        expect(src, contains("TfArgLiteral('high')"));
        expect(src, contains('TfArg<String> name'));
      },
    );

    test('on: a list of strings is a List whose enum has allOf', () async {
      final (code, _) = await wrap(providerEnums: true);
      expect(code, CliExitCodes.success);
      final src = emitted();
      expect(src, contains('List<XThingRegions>? regions'));
      expect(src, contains('required List<XThingGrants> grants'));
      expect(src, contains("TfArgLiteral('WNAM')"));
      expect(src, contains("'regions': ?regions?.encode(),"));
      expect(src, contains("'grants': grants.encode(),"));
      expect(src, contains('XThingRegions.allOf(TfArg<List<String>> whole)'));
      expect(src, isNot(contains('XThingMode.allOf(')));
    });

    test('a hint file at another release fails closed (E405)', () async {
      File(p.join(source, 'provider_version.txt')).writeAsStringSync('1.1.0\n');
      final (code, err) = await wrap(providerEnums: true);
      expect(code, CliExitCodes.dataError);
      expect(err, contains('[E405]'));
      expect(err, contains('provider_version "1.0.0"'));
    });
  });

  group('WrapCommand block limits', () {
    late Directory tmp;
    late String source;

    Map<String, Object?> list(
      Map<String, Object?> block, {
      Map<String, Object?> limits = const {},
      String nesting = 'list',
    }) => {'nesting_mode': nesting, 'block': block, ...limits};
    Map<String, Object?> strings(List<String> names) => {
      for (final name in names) name: {'type': 'string', 'optional': true},
    };

    setUp(() {
      tmp = Directory.systemTemp.createTempSync('wrap_block_limits_');
      source = p.join(tmp.path, 'source');
      Directory(p.join(source, 'hints')).createSync(recursive: true);
      Directory(p.join(tmp.path, 'overrides')).createSync();
      File(p.join(source, 'provider_version.txt')).writeAsStringSync('1.0.0\n');
      File(p.join(source, 'schema.json')).writeAsStringSync(
        jsonEncode({
          'format_version': '1.0',
          'provider_schemas': {
            'registry.terraform.io/example/x': {
              'resource_schemas': {
                'x_thing': {
                  'version': 0,
                  'block': {
                    'attributes': {
                      'id': {'type': 'string', 'computed': true},
                    },
                    'block_types': {
                      'rule': list({
                        'attributes': strings(['label']),
                        'block_types': {
                          'filter': list({
                            'attributes': strings(['prefix']),
                          }, nesting: 'set'),
                          'hidden': list({
                            'attributes': strings(['secret']),
                          }),
                        },
                      }),
                      'expiry': list({
                        'attributes': strings(['days']),
                      }),
                      'target': list({
                        'attributes': strings(['url']),
                        'block_types': {
                          'queue': list({
                            'attributes': strings(['arn']),
                          }),
                        },
                      }),
                      'grant': list({
                        'attributes': strings(['who']),
                      }),
                      'legacy': list(
                        {
                          'attributes': strings(['mode']),
                        },
                        limits: {'max_items': 1},
                      ),
                    },
                  },
                },
              },
            },
          },
        }),
      );
      File(p.join(tmp.path, 'overrides', 'x_thing.yaml')).writeAsStringSync('''
outputDir: thing
deriveNestedTypes: true
deriveExactlyOne: true
nestedTypeExcludes: [rule.hidden]
paramOrder: [rule, expiry, target, grant, legacy]
''');
    });
    tearDown(() => tmp.deleteSync(recursive: true));

    Future<(int, String)> wrap(String limits) async {
      File(
        p.join(source, 'hints', 'x_thing.yaml'),
      ).writeAsStringSync('provider_version: "1.0.0"\n$limits');
      final err = StringBuffer();
      final code = await IOOverrides.runZoned(
        () => buildCliRunner().run([
          'wrap',
          '--provider',
          'example/x',
          '--source',
          source,
          '--output',
          _libSrcOut(tmp),
          '--overrides-root',
          p.join(tmp.path, 'overrides'),
          '--only',
          'x_thing',
          '--provider-enums',
        ]),
        stderr: () => _BufferSink(err),
      );
      return (code!, err.toString());
    }

    String emitted() => File(
      p.join(_libSrcOut(tmp), 'thing', 'x_thing.dart'),
    ).readAsStringSync().replaceAll(RegExp(r'\s+'), ' ');

    test('a single block is one helper in a list, a required one is a '
        'required parameter', () async {
      final (code, err) = await wrap('''
exactly_one_of_groups:
  - ["target.queue", "target.url"]
required_blocks: ["rule", "rule.filter", "target"]
single_blocks: ["expiry", "legacy", "rule", "rule.filter", "rule.hidden", "target", "target.queue"]
''');
      expect(code, CliExitCodes.success, reason: err);
      final src = emitted();
      expect(src, contains('required XThingRule rule,'));
      expect(src, contains("'rule': TfArg.literal([rule.encode()])"));
      expect(src, contains('XThingExpiry? expiry,'));
      expect(
        src,
        contains(
          "if (expiry != null) 'expiry': TfArg.literal([expiry.encode()])",
        ),
      );
      expect(src, contains('final XThingFilter filter;'));
      expect(src, contains("'filter': [filter.encode()]"));
      expect(src, contains('required XThingTarget target,'));
      expect(src, contains("'queue': [queue.encode()]"));
      expect(src, contains('List<XThingGrant>? grant,'));
      expect(
        src,
        contains('final TfArg<List<Map<String, dynamic>>>? hidden;'),
        reason: 'an excluded child is the JSON itself',
      );
      expect(
        src,
        contains("'legacy': TfArg.literal(legacy.encode())"),
        reason: 'schema.json limits this block, so its JSON is an object',
      );
    });

    test('without hints each of them is an optional list', () async {
      final (code, err) = await wrap('');
      expect(code, CliExitCodes.success, reason: err);
      final src = emitted();
      expect(src, contains('List<XThingRule>? rule,'));
      expect(src, contains('List<XThingExpiry>? expiry,'));
      expect(src, contains('final List<XThingFilter>? filter;'));
    });

    test('a path that names no block fails', () async {
      for (final path in ['gone', 'rule.label', 'rule.gone']) {
        final (code, err) = await wrap('single_blocks: ["$path"]\n');
        expect(code, CliExitCodes.dataError, reason: path);
        expect(err, contains('single_blocks $path names no list or set'));
      }
    });
  });

  group('WrapCommand data-source hints', () {
    late Directory tmp;
    late String source;
    late String manifestPath;

    Map<String, dynamic> optional() => {'type': 'string', 'optional': true};
    Map<String, dynamic> block(Map<String, dynamic> attributes) => {
      'version': 0,
      'block': {
        'attributes': {
          'id': {'type': 'string', 'computed': true},
          ...attributes,
        },
      },
    };

    setUp(() {
      tmp = Directory.systemTemp.createTempSync('wrap_data_hints_');
      source = p.join(tmp.path, 'source');
      manifestPath = p.join(tmp.path, 'x.g.dart');
      final overrides = p.join(tmp.path, 'overrides');
      Directory(p.join(source, 'hints', 'data')).createSync(recursive: true);
      Directory(overrides).createSync();
      File(p.join(source, 'provider_version.txt')).writeAsStringSync('1.0.0\n');
      File(p.join(source, 'schema.json')).writeAsStringSync(
        jsonEncode({
          'format_version': '1.0',
          'provider_schemas': {
            'registry.terraform.io/example/x': {
              'resource_schemas': {
                'x_thing': block({
                  'name': {'type': 'string', 'required': true},
                  'tier': optional(),
                  'source_bucket': optional(),
                  'source_image': optional(),
                }),
              },
              'data_source_schemas': {
                'x_thing': block({
                  'name': optional(),
                  'tier': optional(),
                  'source_bucket': optional(),
                  'source_image': optional(),
                  'lookup_id': optional(),
                  'lookup_name': optional(),
                  'settings': {
                    'optional': true,
                    'nested_type': {
                      'nesting_mode': 'single',
                      'attributes': {'level': optional()},
                    },
                  },
                }),
                'x_client': block({
                  'region': optional(),
                  'client_id': {'type': 'string', 'computed': true},
                }),
              },
            },
          },
        }),
      );
      File(p.join(source, 'hints', 'x_thing.yaml')).writeAsStringSync('''
provider_version: "1.0.0"
properties:
  - api_name: tier
    enum_values: ["legacy", "standard"]
exactly_one_of_groups:
  - ["source_bucket", "source_image"]
''');
      File(p.join(source, 'hints', 'data', 'x_thing.yaml')).writeAsStringSync(
        '''
provider_version: "1.0.0"
properties:
  - api_name: tier
    enum_values: ["premium", "standard"]
  - api_name: settings
    properties:
      - api_name: level
        enum_values: ["low", "high"]
exactly_one_of_groups:
  - ["lookup_id", "lookup_name"]
''',
      );
      File(p.join(source, 'hints', 'data', 'x_client.yaml')).writeAsStringSync(
        '''
provider_version: "1.0.0"
properties:
  - api_name: region
    enum_values: ["east", "west"]
''',
      );
      File(p.join(overrides, 'x_thing.yaml')).writeAsStringSync('''
outputDir: thing
deriveEnums: true
deriveExactlyOne: true
''');
      File(p.join(overrides, 'data_x_thing.yaml')).writeAsStringSync('''
kind: data_source
outputDir: data
deriveEnums: true
deriveExactlyOne: true
deriveNestedTypes: true
''');
      File(p.join(overrides, 'data_x_client.yaml')).writeAsStringSync('''
kind: data_source
outputDir: data
deriveEnums: true
deriveExactlyOne: true
''');
      File(p.join(tmp.path, 'barrels.yaml')).writeAsStringSync('''
umbrellaFile: terradart_x
umbrellaDoc: |-
  /// x umbrella.
umbrellaExtraExports: []
barrels:
  data:
    doc: |-
      /// Data sources.
  thing:
    doc: |-
      /// Things.
''');
    });
    tearDown(() => tmp.deleteSync(recursive: true));

    Future<int?> wrap({bool check = false}) => buildCliRunner().run([
      'wrap',
      '--provider',
      'example/x',
      '--source',
      source,
      '--output',
      _libSrcOut(tmp),
      '--overrides-root',
      p.join(tmp.path, 'overrides'),
      '--barrels-manifest',
      p.join(tmp.path, 'barrels.yaml'),
      '--provider-enums',
      '--migrate-manifest',
      manifestPath,
      '--migrate-package',
      'terradart_x',
      if (check) '--check',
    ]);

    Future<ProcessResult> probe(String body) async {
      final script = File(p.join(tmp.path, 'bin', 'probe.dart'))
        ..createSync(recursive: true)
        ..writeAsStringSync('''
import 'dart:convert';

import 'package:terradart_core/terradart_core.dart';

import '../lib/src/data/x_client.dart';
import '../lib/src/data/x_thing.dart';
import '../lib/src/thing/x_thing.dart';

final class XProvider implements StackProvider {
  const XProvider();
  @override
  String get providerName => 'x';
  @override
  String? get alias => null;
  @override
  String get source => 'example/x';
  @override
  String get versionConstraint => '1.0.0';
  @override
  Map<String, Object?> get configArgs => const {};
}

final class Probe extends Stack {
  Probe() : super(providers: const [XProvider()]) {
    $body
  }
}

void main() => print(jsonEncode(Probe().synth().tfJson));
''');
      final packages = await Isolate.packageConfig;
      return Process.run(Platform.resolvedExecutable, [
        '--packages=${packages!.toFilePath()}',
        script.path,
      ]);
    }

    Map<String, dynamic> synthOf(ProcessResult run) {
      expect(run.exitCode, 0, reason: '${run.stdout}${run.stderr}');
      return jsonDecode(run.stdout as String) as Map<String, dynamic>;
    }

    test('each kind takes its own hint file', () async {
      expect(await wrap(), CliExitCodes.success);
      final tf = synthOf(
        await probe('''
add(XThing('r', name: .literal('n'), tier: .legacy, source: .sourceBucket(.literal('b'))));
add(DataXThing('d', tier: .premium, lookup: .lookupName(.literal('n')), settings: DataXThingSettings(level: .high)));
add(DataXThing('both', lookup: .lookupId(.literal('i')), sourceBucket: .literal('b'), sourceImage: .literal('i')));
add(DataXClient('c', region: .west));
'''),
      );
      final resources = tf['resource'] as Map<String, dynamic>;
      final data = tf['data'] as Map<String, dynamic>;
      final xThingData = data['x_thing'] as Map<String, dynamic>;
      expect((resources['x_thing'] as Map<String, dynamic>)['r'], {
        'name': 'n',
        'tier': 'legacy',
        'source_bucket': 'b',
      });
      expect(xThingData['d'], {
        'tier': 'premium',
        'lookup_name': 'n',
        'settings': {'level': 'high'},
      });
      expect(xThingData['both'], {
        'lookup_id': 'i',
        'source_bucket': 'b',
        'source_image': 'i',
      });
      expect((data['x_client'] as Map<String, dynamic>)['c'], {
        'region': 'west',
      });
      expect(await wrap(check: true), CliExitCodes.success);
    });

    test("neither kind accepts the other's enum values", () async {
      expect(await wrap(), CliExitCodes.success);
      final run = await probe('''
add(DataXThing('d', tier: .legacy, lookup: .lookupName(.literal('n'))));
add(XThing('r', name: .literal('n'), tier: .premium, source: .sourceBucket(.literal('b'))));
''');
      expect(run.exitCode, isNot(0));
      final errors = '${run.stdout}${run.stderr}';
      expect(errors, matches(RegExp(r"'legacy'[^\n]*'DataXThingTier\??'")));
      expect(errors, matches(RegExp(r"'premium'[^\n]*'XThingTier\??'")));
    });

    test(
      'without its data hint file a data source keeps plain strings',
      () async {
        File(p.join(source, 'hints', 'data', 'x_thing.yaml')).deleteSync();
        expect(await wrap(), CliExitCodes.success);
        final tf = synthOf(
          await probe('''
add(DataXThing('d', tier: .literal('premium'), lookupId: .literal('i')));
'''),
        );
        final data = tf['data'] as Map<String, dynamic>;
        expect((data['x_thing'] as Map<String, dynamic>)['d'], {
          'tier': 'premium',
          'lookup_id': 'i',
        });
      },
    );

    test(
      'the migration manifest records the data enum and sealed slot',
      () async {
        expect(await wrap(), CliExitCodes.success);
        final manifest = File(manifestPath).readAsStringSync();
        expect(
          manifest,
          matches(
            RegExp(
              r"tfName: 'tier',\s+dartName: 'tier',\s+"
              r'kind: MigrateSlotKind\.enumValue,\s+required: false,\s+'
              r"dartType: 'DataXThingTier',",
            ),
          ),
        );
        expect(
          manifest,
          matches(
            RegExp(
              r"'DataXThingTier': MigrateEnum\(\s+name: 'DataXThingTier',\s+"
              r"members: <String, String>\{\s*'premium': 'premium',\s*"
              r"'standard': 'standard',?\s*\}",
            ),
          ),
        );
        expect(
          manifest,
          matches(
            RegExp(
              r"dartName: 'lookup',\s+kind: MigrateSlotKind\.sealed,\s+"
              r'required: true,',
            ),
          ),
        );
      },
    );
  });

  group('WrapCommand at-most-one groups', () {
    late Directory tmp;
    late String source;
    late String overrides;

    setUp(() {
      tmp = Directory.systemTemp.createTempSync('wrap_at_most_one_');
      source = p.join(tmp.path, 'source');
      overrides = p.join(tmp.path, 'overrides');
      Directory(p.join(source, 'hints')).createSync(recursive: true);
      Directory(overrides).createSync();
      File(p.join(source, 'provider_version.txt')).writeAsStringSync('1.0.0\n');
      Map<String, dynamic> optional() => {'type': 'string', 'optional': true};
      File(p.join(source, 'schema.json')).writeAsStringSync(
        jsonEncode({
          'format_version': '1.0',
          'provider_schemas': {
            'registry.terraform.io/example/x': {
              'resource_schemas': {
                'x_thing': {
                  'version': 0,
                  'block': {
                    'attributes': {
                      'id': {'type': 'string', 'computed': true},
                      'name': {'type': 'string', 'required': true},
                      'content': optional(),
                      'data': optional(),
                      'settings': {
                        'optional': true,
                        'nested_type': {
                          'nesting_mode': 'single',
                          'attributes': {'a': optional(), 'b': optional()},
                        },
                      },
                    },
                  },
                },
              },
            },
          },
        }),
      );
      File(p.join(source, 'hints', 'x_thing.yaml')).writeAsStringSync('''
provider_version: "1.0.0"
at_most_one_of_groups:
  - ["content", "data"]
  - ["settings.a", "settings.b"]
''');
      File(p.join(overrides, 'x_thing.yaml')).writeAsStringSync('''
outputDir: thing
deriveNestedTypes: true
deriveExactlyOne: true
sealedNames:
  "data, content": content
''');
    });
    tearDown(() => tmp.deleteSync(recursive: true));

    test('seal into nullable slots the migration manifest records', () async {
      final manifestPath = p.join(tmp.path, 'manifest.g.dart');
      final barrels = File(p.join(tmp.path, 'barrels.yaml'))
        ..writeAsStringSync('''
umbrellaFile: terradart_x
umbrellaDoc: |-
  /// x umbrella.
umbrellaExtraExports: []
barrels:
  thing:
    doc: |-
      /// Things.
''');
      final code = await buildCliRunner().run([
        'wrap',
        '--provider',
        'example/x',
        '--source',
        source,
        '--output',
        _libSrcOut(tmp),
        '--overrides-root',
        overrides,
        '--barrels-manifest',
        barrels.path,
        '--provider-enums',
        '--migrate-manifest',
        manifestPath,
        '--migrate-package',
        'terradart_x',
      ]);
      expect(code, CliExitCodes.success);
      final src = File(
        p.join(_libSrcOut(tmp), 'thing', 'x_thing.dart'),
      ).readAsStringSync();
      expect(src, contains('XThingContent? content'));
      expect(src, contains('...?content?.argMap,'));
      expect(src, isNot(contains('TfArg<String>? content,')));
      expect(src, contains('XThingSettings? settings,'));
      expect(
        src,
        contains('/// At most one of `a`, `b` on the `settings` block'),
      );
      expect(src, contains('sealed class XThingSettings {'));
      expect(src, contains("'settings': TfArg.literal(settings.encode())"));
      expect(src, contains('/// At most one of `content`, `data`'));

      final manifest = File(manifestPath).readAsStringSync();
      expect(
        manifest,
        matches(
          RegExp(
            r"dartName: 'content',\s+kind: MigrateSlotKind\.sealed,\s+"
            r'required: false,\s+wrapped: false,\s+merged: true,',
          ),
        ),
      );
      expect(
        manifest,
        matches(
          RegExp(
            r"dartName: 'settings',\s+kind: MigrateSlotKind\.sealed,\s+"
            r"required: false,\s+wrapped: false,\s+variants: <String, String>\{\s+"
            r"'a': 'XThingSettingsA',",
          ),
        ),
      );
    });

    Future<int?> wrap(List<String> extra) => buildCliRunner().run([
      'wrap',
      '--provider',
      'example/x',
      '--source',
      source,
      '--output',
      _libSrcOut(tmp),
      '--overrides-root',
      overrides,
      '--barrels-manifest',
      (File(p.join(tmp.path, 'barrels.yaml'))..writeAsStringSync('''
umbrellaFile: terradart_x
umbrellaDoc: |-
  /// x umbrella.
umbrellaExtraExports: []
barrels:
  thing:
    doc: |-
      /// Things.
'''))
          .path,
      '--provider-enums',
      ...extra,
    ]);

    void setSealedNames(String yaml) =>
        File(p.join(overrides, 'x_thing.yaml')).writeAsStringSync('''
outputDir: thing
deriveNestedTypes: true
deriveExactlyOne: true
$yaml''');

    test('record an unnamed group in the sealed-name ledger', () async {
      setSealedNames('');
      final ledger = File(p.join(tmp.path, 'sealed_name_debt.yaml'));
      final args = ['--sealed-name-debt', ledger.path];
      expect(await wrap(args), CliExitCodes.success);
      final src = File(
        p.join(_libSrcOut(tmp), 'thing', 'x_thing.dart'),
      ).readAsStringSync();
      expect(src, contains('XThingContentOrData? contentOrData'));
      expect(parseSealedNameDebt(ledger.readAsStringSync()), {
        'x_thing': {'content, data': 'awaiting-name: example/x 1.0.0'},
      });
      expect(await wrap([...args, '--check']), CliExitCodes.success);

      setSealedNames('sealedNames:\n  "content, data": content\n');
      expect(await wrap([...args, '--check']), CliExitCodes.dataError);
      expect(await wrap(args), CliExitCodes.success);
      expect(parseSealedNameDebt(ledger.readAsStringSync()), isEmpty);
      expect(await wrap([...args, '--check']), CliExitCodes.success);
    });

    test('--check fails on a missing ledger entry', () async {
      setSealedNames('');
      final ledger = File(p.join(tmp.path, 'sealed_name_debt.yaml'));
      final args = ['--sealed-name-debt', ledger.path];
      expect(await wrap(args), CliExitCodes.success);
      ledger.writeAsStringSync('{}\n');
      expect(await wrap([...args, '--check']), CliExitCodes.dataError);
    });

    test('--check fails on a group it cannot seal until unsealedGroups '
        'says why', () async {
      File(p.join(source, 'hints', 'x_thing.yaml')).writeAsStringSync('''
provider_version: "1.0.0"
exactly_one_of_groups:
  - ["content", "name"]
''');
      setSealedNames('');
      expect(await wrap(const []), CliExitCodes.success);
      expect(await wrap(const ['--check']), CliExitCodes.dataError);

      const reason = '  "name, content": name is the required identity.\n';
      setSealedNames('unsealedGroups:\n$reason');
      expect(await wrap(const []), CliExitCodes.success);
      expect(await wrap(const ['--check']), CliExitCodes.success);

      setSealedNames('unsealedGroups:\n$reason  "data, content": stale.\n');
      expect(await wrap(const []), CliExitCodes.success);
      expect(await wrap(const ['--check']), CliExitCodes.dataError);
    });

    test('--check fails on a helper no constructor reaches', () async {
      setSealedNames('''
sealedNames:
  "data, content": content
paramOrder: [name, content, data]
''');
      expect(await wrap(const []), CliExitCodes.success);
      expect(await wrap(const ['--check']), CliExitCodes.dataError);
    });

    for (final (label, yaml) in [
      ('matches no sealed group', '"a, b": thing'),
      ('repeats the derived name', '"settings.a, settings.b": settings'),
      ('clashes with another input', '"content, data": name'),
    ]) {
      test('a sealedNames entry that $label fails', () async {
        setSealedNames('sealedNames:\n  $yaml\n');
        expect(await wrap(const []), CliExitCodes.dataError);
      });
    }
  });

  group('WrapCommand --mm-hints', () {
    late Directory tmp;
    late String source;
    late String overrides;

    setUp(() {
      tmp = Directory.systemTemp.createTempSync('wrap_mm_hints_');
      source = p.join(tmp.path, 'source');
      overrides = p.join(tmp.path, 'overrides');
      Directory(p.join(source, 'mm')).createSync(recursive: true);
      Directory(overrides).createSync();
      File(p.join(source, 'schema.json')).writeAsStringSync(
        jsonEncode({
          'format_version': '1.0',
          'provider_schemas': {
            'registry.terraform.io/hashicorp/google-beta': {
              'resource_schemas': {
                'google_thing': {
                  'version': 0,
                  'block': {
                    'attributes': {
                      'name': {'type': 'string', 'required': true},
                      'mode': {
                        'type': 'string',
                        'optional': true,
                        'description': 'Available values: "a", "b".',
                      },
                      'uri': {'type': 'string', 'optional': true},
                      'path': {'type': 'string', 'optional': true},
                    },
                    'block_types': {
                      'rule': {
                        'nesting_mode': 'list',
                        'block': {
                          'attributes': {
                            'action': {'type': 'string', 'optional': true},
                          },
                        },
                      },
                    },
                  },
                },
              },
            },
          },
        }),
      );
      File(p.join(source, 'mm', 'google_thing.yaml')).writeAsStringSync('''
name: Thing
properties:
  - name: mode
    type: Enum
    enum_values: [FAST, SLOW]
  - name: uri
    type: String
    exactly_one_of: [uri, path]
  - name: path
    type: String
    exactly_one_of: [uri, path]
  - name: rule
    type: Array
    item_type:
      type: NestedObject
      properties:
        - name: action
          type: Enum
          enum_values: [ALLOW, DENY]
''');
      File(p.join(overrides, 'google_thing.yaml')).writeAsStringSync('''
outputDir: thing
deriveEnums: true
deriveNestedTypes: true
deriveExactlyOne: true
''');
    });
    tearDown(() => tmp.deleteSync(recursive: true));

    Future<(int?, String)> wrap(List<String> flags) async {
      final err = StringBuffer();
      final code = await IOOverrides.runZoned(
        () => buildCliRunner().run([
          'wrap',
          '--provider',
          'hashicorp/google-beta',
          '--source',
          source,
          '--output',
          _libSrcOut(tmp),
          '--overrides-root',
          overrides,
          '--only',
          'google_thing',
          ...flags,
        ]),
        stderr: () => _BufferSink(err),
      );
      return (code!, err.toString());
    }

    String emitted() => File(
      p.join(_libSrcOut(tmp), 'thing', 'google_thing.dart'),
    ).readAsStringSync();

    test('a group dropped for a beta-only member needs no decision', () async {
      File(p.join(source, 'mm', 'google_thing.yaml')).writeAsStringSync('''
name: Thing
properties:
  - name: uri
    type: String
    conflicts: [beta_uri]
  - name: betaUri
    type: String
    min_version: beta
  - name: path
    type: String
    conflicts: [gone]
''');
      final (code, err) = await wrap(const ['--mm-hints']);
      expect(code, CliExitCodes.success);
      expect(err, isNot(contains('beta_uri')));
      expect(
        err,
        contains(
          'exclusive group names no schema input: google_thing [path, gone]',
        ),
      );
      final (check, _) = await wrap(const ['--mm-hints', '--check']);
      expect(check, CliExitCodes.dataError);
    });

    test(
      'off: MM enums are declared but inputs stay strings, no sealing',
      () async {
        final (code, _) = await wrap(const []);
        expect(code, CliExitCodes.success);
        final src = emitted();
        expect(src, contains('TfArg<String>? mode'));
        expect(src, contains('TfArg<String>? uri'));
        expect(src, isNot(contains('sealed class')));
      },
    );

    test('on: MM types enums at any depth and seals exactly_one_of', () async {
      final (code, _) = await wrap(const ['--mm-hints']);
      expect(code, CliExitCodes.success);
      final src = emitted();
      expect(src, contains('ThingMode? mode'));
      expect(src, contains("TfArgLiteral('FAST')"));
      expect(src, contains('ThingAction? action'));
      expect(src, contains('sealed class ThingUriOrPath'));
      expect(src, contains('required ThingUriOrPath uriOrPath'));
      expect(src, isNot(contains('TfArg<String>? uri,')));
    });

    test('is exclusive with --provider-enums', () async {
      final (code, err) = await wrap(const ['--mm-hints', '--provider-enums']);
      expect(code, CliExitCodes.dataError);
      expect(err, contains('exclusive'));
    });

    test('--mm-groups is exclusive with --mm-hints', () async {
      final (code, err) = await wrap(const ['--mm-groups', '--mm-hints']);
      expect(code, CliExitCodes.dataError);
      expect(err, contains('--mm-hints and --mm-groups are exclusive'));
    });

    test('--typed-references needs --reference-targets', () async {
      final (code, err) = await wrap(const ['--typed-references']);
      expect(code, CliExitCodes.dataError);
      expect(err, contains('--typed-references needs --reference-targets'));
    });

    test(
      '--reference-targets fails on a ledger entry the lane lacks',
      () async {
        final ledger = File(p.join(tmp.path, 'refs.yaml'))
          ..writeAsStringSync('''
hashicorp/google-beta:
  - target: google_missing
    attribute: id
    slots: '^uri\$'
''');
        final (code, err) = await wrap(['--reference-targets', ledger.path]);
        expect(code, CliExitCodes.dataError);
        expect(err, contains('[E406]'));
        expect(
          err,
          contains('google_missing: target is not a curated resource'),
        );
      },
    );
  });
}

class _BufferSink implements Stdout {
  _BufferSink(this._buf);

  final StringBuffer _buf;

  @override
  void write(Object? object) => _buf.write(object);

  @override
  void writeln([Object? object = '']) => _buf.writeln(object);

  @override
  void writeAll(Iterable<dynamic> objects, [String separator = '']) =>
      _buf.writeAll(objects, separator);

  @override
  void writeCharCode(int charCode) => _buf.writeCharCode(charCode);

  @override
  Future<void> close() async {}

  @override
  Future<void> flush() async {}

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
