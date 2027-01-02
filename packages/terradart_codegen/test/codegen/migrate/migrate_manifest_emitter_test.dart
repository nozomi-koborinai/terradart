import 'package:dart_style/dart_style.dart';
import 'package:pub_semver/pub_semver.dart';
import 'package:terradart_codegen/src/codegen/migrate/migrate_manifest_data.dart';
import 'package:terradart_codegen/src/codegen/migrate/migrate_manifest_emitter.dart';
import 'package:terradart_codegen/src/codegen/package_formatter.dart';
import 'package:test/test.dart';

MigrateEntryBuild _build(
  String tfType, {
  String kind = 'resource',
  List<MigrateHelperData> helpers = const [],
  List<MigrateEnumData> enums = const [],
}) => MigrateEntryBuild(
  entry: MigrateEntryData(
    tfType: tfType,
    className: 'X',
    barrel: 'pubsub',
    kind: kind,
    slots: const [
      MigrateSlotData(
        tfName: 'name',
        dartName: 'name',
        kind: MigrateSlotKind.scalar,
        required: true,
        dartType: 'String',
      ),
      MigrateSlotData(
        tfName: '',
        dartName: 'target',
        kind: MigrateSlotKind.sealed,
        required: true,
        merged: true,
        variants: {'pubsub_target': 'PubsubTarget'},
      ),
    ],
    getters: const [
      MigrateGetterData(tfName: 'id', dartName: 'id', dartType: 'String'),
    ],
  ),
  helpers: helpers,
  enums: enums,
);

const _helper = MigrateHelperData(
  className: 'PubsubTarget',
  slots: [
    MigrateSlotData(
      tfName: 'topic_name',
      dartName: 'topicName',
      kind: MigrateSlotKind.scalar,
      required: true,
      dartType: 'String',
    ),
  ],
);

String _payload(String src) {
  const open = "r'''\n";
  final start = src.indexOf(open) + open.length;
  return src.substring(start, src.indexOf("'''", start));
}

void main() {
  group('MigrateManifestEmitter', () {
    test('emits a formatted, deterministic manifest', () {
      final formatter = packageFormatter('../terradart_migrate');
      final src = MigrateManifestEmitter().emit(
        [
          _build('google_b', kind: 'dataSource'),
          _build('google_b', helpers: const [_helper]),
          _build(
            'google_a',
            enums: const [
              MigrateEnumData(name: 'Color', members: {'RED': 'red'}),
            ],
          ),
        ],
        package: 'terradart_google_beta',
        format: formatter.format,
      );
      expect(formatter.format(src), src);
      expect(src, startsWith('// GENERATED FILE - DO NOT EDIT\n'));
      expect(src, contains("import '../migrate_manifest_decoder.dart';"));
      expect(
        src,
        contains(
          'final MigrateManifest googleBetaMigrateManifest = '
          'lazyMigrateManifest(',
        ),
      );
      const body =
          '  scalar name String required\n'
          '  sealed =target required merged wrapped\n'
          '    pubsub_target PubsubTarget\n'
          '  get id\n';
      expect(
        _payload(src),
        'migrate-manifest 1 terradart_google_beta\n'
        'resource google_a X pubsub\n$body'
        'resource google_b X pubsub\n$body'
        'dataSource google_b X pubsub\n$body'
        'helper PubsubTarget\n'
        '  scalar topic_name String required\n'
        'enum Color\n'
        '  RED red\n'
        'end\n',
      );
    });

    test('formats only the Dart around the payload', () {
      for (final version in [
        Version(3, 6, 0),
        Version(3, 12, 0),
        DartFormatter.latestLanguageVersion,
      ]) {
        final formatter = DartFormatter(languageVersion: version);
        for (final package in [
          'terradart_x',
          'terradart_cloudflare',
          'terradart_a_rather_long_provider_package_name',
        ]) {
          for (final builds in [
            <MigrateEntryBuild>[],
            [
              _build('google_a', helpers: const [_helper]),
            ],
          ]) {
            final seen = <String>[];
            final src = MigrateManifestEmitter().emit(
              builds,
              package: package,
              format: (source) {
                seen.add(source);
                return formatter.format(source);
              },
            );
            expect(formatter.format(src), src, reason: '$version $package');
            expect(seen.single, isNot(contains('google_a')));
          }
        }
      }
    });

    test('escapes what a bare value or the Dart literal cannot hold', () {
      final src = MigrateManifestEmitter().emit([
        const MigrateEntryBuild(
          entry: MigrateEntryData(
            tfType: 'google_x',
            className: 'X',
            barrel: 'x',
            kind: 'resource',
            slots: [
              MigrateSlotData(
                tfName: 'x',
                dartName: 'x',
                kind: MigrateSlotKind.manual,
                required: false,
                reason: "it's \$dynamic \\ \"and\"\n\t'''é",
              ),
            ],
            getters: [],
          ),
          helpers: [],
          enums: [],
        ),
      ], package: 'terradart_google');
      expect(
        _payload(src),
        contains(
          r'''  manual x "it\u0027s $dynamic \\ \"and\"\n\t\u0027\u0027\u0027\u00e9"'''
          '\n',
        ),
      );
    });

    test('rejects one helper name with two different shapes', () {
      const other = MigrateHelperData(className: 'PubsubTarget', slots: []);
      expect(
        () => MigrateManifestEmitter().emit([
          _build('google_a', helpers: const [_helper]),
          _build('google_b', helpers: const [other]),
        ], package: 'terradart_google'),
        throwsStateError,
      );
      expect(
        'helper PubsubTarget\n'.allMatches(
          MigrateManifestEmitter().emit([
            _build('google_a', helpers: const [_helper]),
            _build('google_b', helpers: const [_helper]),
          ], package: 'terradart_google'),
        ),
        hasLength(1),
      );
    });

    test('rejects one enum name with two different shapes', () {
      expect(
        () => MigrateManifestEmitter().emit([
          _build(
            'google_a',
            enums: const [
              MigrateEnumData(name: 'E', members: {'A': 'a'}),
            ],
          ),
          _build(
            'google_b',
            enums: const [
              MigrateEnumData(name: 'E', members: {'A': 'b'}),
            ],
          ),
        ], package: 'terradart_google'),
        throwsStateError,
      );
    });

    test('rejects one entry declared twice', () {
      expect(
        () => MigrateManifestEmitter().emit([
          _build('google_a'),
          _build('google_a'),
        ], package: 'terradart_google'),
        throwsStateError,
      );
    });

    test('rejects an unknown entry kind', () {
      expect(
        () => MigrateManifestEmitter().emit([
          _build('google_a', kind: 'ephemeral'),
        ], package: 'terradart_google'),
        throwsArgumentError,
      );
    });

    test('records caseInsensitiveEnums only when set', () {
      final builds = [_build('google_a')];
      expect(
        MigrateManifestEmitter().emit(builds, package: 'terradart_google'),
        isNot(contains('caseInsensitiveEnums')),
      );
      expect(
        MigrateManifestEmitter().emit(
          builds,
          package: 'terradart_cloudflare',
          caseInsensitiveEnums: true,
        ),
        contains(
          'migrate-manifest 1 terradart_cloudflare caseInsensitiveEnums\n',
        ),
      );
    });
  });
}
