import 'dart:io';

import 'package:terradart_migrate/terradart_migrate.dart';
import 'package:test/test.dart';

import 'migrate_api_coverage.dart';

const _enum = '''
extension type const Tier._(TfArg<String> _) implements TfArg<String> {
  Tier.allOf(TfArg<List<String>> whole) : this._(TfArgAll(whole));
  static const basic = Tier._(TfArgLiteral('BASIC'));
  static const premium = Tier._(TfArgLiteral('PREMIUM'));
  static const List<Tier> values = [basic, premium];
}
''';

const _sealed = '''
sealed class Source {
  const Source();
  const factory Source.image(TfArg<String> image) = SourceImage;
  const factory Source.disk(TfArg<String> disk) = SourceDisk;
}
final class SourceImage extends Source {
  const SourceImage(this.image);
  final TfArg<String> image;
}
final class SourceDisk extends Source {
  const SourceDisk(this.disk);
  final TfArg<String> disk;
}
''';

const _helpers = '''
final class ThingConfig {
  const ThingConfig({this.mode});
  final TfArg<String>? mode;
}
final class OtherConfig {
  const OtherConfig({this.mode});
  final TfArg<String>? mode;
}
''';

const _modeSlot = MigrateSlot(
  tfName: 'mode',
  dartName: 'mode',
  kind: MigrateSlotKind.scalar,
  required: false,
  dartType: 'String',
);

MigrateSlot _configSlot({
  MigrateSlotKind kind = MigrateSlotKind.helper,
  String? helper = 'ThingConfig',
  bool repeated = false,
  bool keyed = false,
}) => MigrateSlot(
  tfName: 'config',
  dartName: 'config',
  kind: kind,
  required: false,
  repeated: repeated,
  keyed: keyed,
  dartType: kind == MigrateSlotKind.scalar ? 'String' : null,
  helper: kind == MigrateSlotKind.helper ? helper : null,
);

String _factory(String params, {String network = 'id'}) =>
    '''
final class GoogleThing extends Resource {
  static const String tfType = 'google_thing';
  GoogleThing(super.localName, {$params, super.lifecycle})
    : super(
        terraformType: tfType,
        argMap: {
          source.blockKey: source.value,
          'network': ?network?.encodeAs('$network'),
        },
      );
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');
}
''';

MigrateManifest _manifest(
  List<MigrateSlot> slots, {
  List<MigrateGetter> getters = const [
    MigrateGetter(tfName: 'name', dartName: 'name', dartType: 'String'),
  ],
  Map<String, String> tier = const {'BASIC': 'basic', 'PREMIUM': 'premium'},
}) => MigrateManifest(
  package: 'terradart_test',
  entries: [
    MigrateEntry(
      tfType: 'google_thing',
      className: 'GoogleThing',
      barrel: 'thing',
      kind: CatalogKind.resource,
      slots: slots,
      getters: getters,
    ),
  ],
  helpers: const {
    'SourceImage': MigrateHelper(
      className: 'SourceImage',
      shorthand: 'image',
      slots: [
        MigrateSlot(
          tfName: 'image',
          dartName: 'image',
          kind: MigrateSlotKind.scalar,
          required: true,
          positional: true,
          dartType: 'String',
        ),
      ],
    ),
    'SourceDisk': MigrateHelper(
      className: 'SourceDisk',
      shorthand: 'disk',
      slots: [
        MigrateSlot(
          tfName: 'disk',
          dartName: 'disk',
          kind: MigrateSlotKind.scalar,
          required: true,
          positional: true,
          dartType: 'String',
        ),
      ],
    ),
    'ThingConfig': MigrateHelper(className: 'ThingConfig', slots: [_modeSlot]),
    'OtherConfig': MigrateHelper(className: 'OtherConfig', slots: [_modeSlot]),
  },
  enums: {'Tier': MigrateEnum(name: 'Tier', members: tier)},
);

const _tierSlot = MigrateSlot(
  tfName: 'tier',
  dartName: 'tier',
  kind: MigrateSlotKind.enumValue,
  required: false,
  dartType: 'Tier',
);

const _tiersSlot = MigrateSlot(
  tfName: 'tiers',
  dartName: 'tiers',
  kind: MigrateSlotKind.enumValue,
  required: false,
  repeated: true,
  wrapped: false,
  dartType: 'Tier',
);

const _sourceSlot = MigrateSlot(
  tfName: '',
  dartName: 'source',
  kind: MigrateSlotKind.sealed,
  required: true,
  merged: true,
  variants: {'image': 'SourceImage', 'disk': 'SourceDisk'},
);

const _networkSlot = MigrateSlot(
  tfName: 'network',
  dartName: 'network',
  kind: MigrateSlotKind.reference,
  required: false,
  dartType: 'GoogleComputeNetwork',
  attribute: 'id',
);

const _params =
    'Tier? tier, List<Tier>? tiers, required Source source, '
    'RefTo<GoogleComputeNetwork>? network';

List<String> _findings(
  String params,
  List<MigrateSlot> slots, {
  List<MigrateGetter>? getters,
  Map<String, String>? tier,
  Map<String, String> debt = const {},
  Set<String>? usedDebt,
  String extraSource = '',
}) => coverageFindings(
  getters == null && tier == null
      ? _manifest(slots)
      : _manifest(
          slots,
          getters:
              getters ??
              const [
                MigrateGetter(
                  tfName: 'name',
                  dartName: 'name',
                  dartType: 'String',
                ),
              ],
          tier: tier ?? const {'BASIC': 'basic', 'PREMIUM': 'premium'},
        ),
  WrapperApi.parse([_enum, _sealed, _helpers, _factory(params), extraSource]),
  debt: debt,
  usedDebt: usedDebt,
);

Map<String, Map<String, UnmanifestedFactory>> _ledger(String yaml) {
  final dir = Directory.systemTemp.createTempSync('unmanifested');
  addTearDown(() => dir.deleteSync(recursive: true));
  final file = File('${dir.path}/ledger.yaml')..writeAsStringSync(yaml);
  return loadUnmanifestedFactories(file);
}

void main() {
  group('every provider package', () {
    final debt = loadMigrateManifestDebt(File(migrateManifestDebtPath));
    final used = <String>{};
    final unmanifested = loadUnmanifestedFactories(
      File(unmanifestedFactoriesPath),
    );
    for (final manifest in allMigrateManifests) {
      test('${manifest.package}: the manifest builds every typed input', () {
        final api = WrapperApi.readPackage(
          Directory.current.path,
          manifest.package,
        );
        final excused = unmanifested[manifest.package] ?? const {};
        final usedExcuses = <String>{};
        final findings = coverageFindings(
          manifest,
          api,
          debt: debt,
          usedDebt: used,
          unmanifested: excused,
          usedUnmanifested: usedExcuses,
        );
        expect(findings, isEmpty, reason: findings.join('\n'));
        expect(
          excused.keys.where((c) => !usedExcuses.contains(c)),
          isEmpty,
          reason:
              '$unmanifestedFactoriesPath names classes that have a manifest '
              'entry, have no reason, or are no factory of '
              '${manifest.package}; delete or explain them',
        );
      });
    }
    test('$unmanifestedFactoriesPath names only provider packages', () {
      final packages = {for (final m in allMigrateManifests) m.package};
      expect(unmanifested.keys.where((p) => !packages.contains(p)), isEmpty);
    });
    test('$migrateManifestDebtPath has no stale line', () {
      final stale = debt.keys.where((t) => !used.contains(t)).toList();
      expect(
        stale,
        isEmpty,
        reason: 'these types reach no manual shape any more; delete them',
      );
    });
  });

  group('seeded failures', () {
    const slots = [_tierSlot, _tiersSlot, _sourceSlot, _networkSlot];

    test('a manifest that matches the package has no finding', () {
      expect(_findings(_params, slots), isEmpty);
    });

    test('an enum input the manifest builds as a string', () {
      final findings = _findings(_params, [
        const MigrateSlot(
          tfName: 'tier',
          dartName: 'tier',
          kind: MigrateSlotKind.scalar,
          required: false,
          dartType: 'String',
        ),
        _tiersSlot,
        _sourceSlot,
        _networkSlot,
      ]);
      expect(findings.single, contains('GoogleThing.tier (Tier?): an enum'));
    });

    test('an enum list the manifest builds as one wrapped argument', () {
      final findings = _findings(_params, [
        _tierSlot,
        const MigrateSlot(
          tfName: 'tiers',
          dartName: 'tiers',
          kind: MigrateSlotKind.enumValue,
          required: false,
          repeated: true,
          dartType: 'Tier',
        ),
        _sourceSlot,
        _networkSlot,
      ]);
      expect(findings.single, contains('a list of enum members'));
    });

    test('a TfArg over a list of arguments in the package', () {
      for (final element in const [
        'Tier',
        'RefTo<GoogleComputeNetwork>',
        'IamPrincipal',
      ]) {
        final findings = _findings(
          _params.replaceFirst('List<Tier>', 'TfArg<List<$element>>'),
          slots,
        );
        expect(findings.single, contains('type it List<$element>'));
      }
    });

    test('a list of an enum without allOf', () {
      final findings = _findings(
        '$_params, List<Bare>? bares',
        [
          ...slots,
          const MigrateSlot(
            tfName: 'bares',
            dartName: 'bares',
            kind: MigrateSlotKind.enumValue,
            required: false,
            repeated: true,
            wrapped: false,
            dartType: 'Bare',
          ),
        ],
        extraSource: '''
extension type const Bare._(TfArg<String> _) implements TfArg<String> {
  static const one = Bare._(TfArgLiteral('ONE'));
  static const List<Bare> values = [one];
}
''',
      );
      expect(findings, contains(contains('declares no `allOf`')));
    });

    test('a sealed choice missing a variant', () {
      final findings = _findings(_params, [
        _tierSlot,
        _tiersSlot,
        const MigrateSlot(
          tfName: '',
          dartName: 'source',
          kind: MigrateSlotKind.sealed,
          required: true,
          merged: true,
          variants: {'image': 'SourceImage'},
        ),
        _networkSlot,
      ]);
      expect(findings.single, contains('sealed variants'));
    });

    test('a RefTo input the manifest builds as a string', () {
      final findings = _findings(_params, [
        _tierSlot,
        _tiersSlot,
        _sourceSlot,
        const MigrateSlot(
          tfName: 'network',
          dartName: 'network',
          kind: MigrateSlotKind.scalar,
          required: false,
          dartType: 'String',
        ),
      ]);
      expect(findings.single, contains('a RefTo<GoogleComputeNetwork>'));
    });

    test('an IAM principal list the manifest builds as a string list', () {
      final findings = _findings('$_params, List<IamPrincipal>? members', [
        ...slots,
        const MigrateSlot(
          tfName: 'members',
          dartName: 'members',
          kind: MigrateSlotKind.scalar,
          required: false,
          repeated: true,
          dartType: 'String',
        ),
      ]);
      expect(findings.single, contains('an IAM principal (IamPrincipal)'));
    });

    test('a principal getter the manifest does not flag', () {
      final api = WrapperApi.parse([
        _enum,
        _sealed,
        _helpers,
        _factory(_params).replaceFirst(
          'TfRef<String> get name',
          "IamPrincipal get principal => IamPrincipal.arg(member);\n"
              '  TfRef<String> get name',
        ),
      ]);
      final findings = coverageFindings(_manifest(slots), api);
      expect(findings.single, contains('GoogleThing.principal'));
    });

    test('a helper input the manifest builds as a string', () {
      final findings = _findings('$_params, ThingConfig? config', [
        ...slots,
        _configSlot(kind: MigrateSlotKind.scalar),
      ]);
      expect(
        findings.single,
        contains('GoogleThing.config (ThingConfig?): one ThingConfig block'),
      );
    });

    test('a helper input the manifest builds as another helper', () {
      final findings = _findings('$_params, ThingConfig? config', [
        ...slots,
        _configSlot(helper: 'OtherConfig'),
      ]);
      expect(
        findings.single,
        contains(
          'one ThingConfig block, the manifest builds helper OtherConfig',
        ),
      );
    });

    test('a list or map of helpers the manifest builds as one block', () {
      expect(
        _findings('$_params, List<ThingConfig>? config', [
          ...slots,
          _configSlot(),
        ]).single,
        contains('a list of ThingConfig blocks'),
      );
      expect(
        _findings('$_params, Map<String, ThingConfig>? config', [
          ...slots,
          _configSlot(repeated: true),
        ]).single,
        contains('a map of ThingConfig blocks'),
      );
    });

    test('a helper input with no manifest slot', () {
      final findings = _findings('$_params, ThingConfig? config', slots);
      expect(findings.single, contains('no manifest slot builds it'));
    });

    group('a public factory the manifest has no entry for', () {
      final api = WrapperApi.parse([
        _enum,
        _sealed,
        _helpers,
        _factory(_params),
        '''
final class GoogleOther extends Resource {
  static const String tfType = 'google_other';
  GoogleOther(super.localName, {TfArg<String>? name, super.lifecycle});
}
''',
      ]);

      MigrateManifest alternate(
        String tfType, {
        List<MigrateSlot> slots = const [
          MigrateSlot(
            tfName: 'name',
            dartName: 'name',
            kind: MigrateSlotKind.scalar,
            required: false,
            dartType: 'String',
          ),
        ],
      }) => MigrateManifest(
        package: 'terradart_alt',
        entries: [
          MigrateEntry(
            tfType: tfType,
            className: 'GoogleOther',
            barrel: 'other',
            kind: CatalogKind.resource,
            slots: slots,
            getters: const [],
          ),
        ],
        helpers: const {},
        enums: const {},
      );

      List<String> findingsWith(
        String ledger, {
        Iterable<MigrateManifest>? manifests,
        Set<String>? used,
      }) => coverageFindings(
        _manifest(slots),
        api,
        unmanifested: _ledger('terradart_test:\n$ledger')['terradart_test']!,
        manifests: manifests,
        usedUnmanifested: used,
      );

      const builtByAlt =
          '  GoogleOther:\n'
          '    builtBy: terradart_alt\n'
          '    reason: the alt lane builds it\n';

      test('passes when the named manifest builds the same type', () {
        final used = <String>{};
        expect(
          findingsWith(
            builtByAlt,
            manifests: [alternate('google_other')],
            used: used,
          ),
          isEmpty,
        );
        expect(used, {'GoogleOther'});
      });

      test('fails when the named manifest misses an input', () {
        expect(
          findingsWith(
            builtByAlt,
            manifests: [alternate('google_other', slots: const [])],
          ).single,
          contains('GoogleOther.name'),
        );
      });

      test('fails when the named manifest builds another type', () {
        expect(
          findingsWith(
            builtByAlt,
            manifests: [alternate('google_other_v2')],
          ).single,
          contains('whose manifest has no GoogleOther entry'),
        );
      });

      test('fails when the entry names its own package', () {
        expect(
          findingsWith(
            '  GoogleOther:\n'
            '    builtBy: terradart_test\n'
            '    reason: itself\n',
            manifests: [_manifest(slots)],
          ).single,
          contains('which is no other provider package'),
        );
      });

      test('fails on an entry with a key besides builtBy and reason', () {
        expect(
          findingsWith(
            '$builtByAlt    note: extra\n',
            manifests: [alternate('google_other')],
          ).single,
          contains('not exactly `builtBy` and `reason`'),
        );
      });

      test('fails with no ledger entry', () {
        expect(
          coverageFindings(_manifest(slots), api).single,
          contains('GoogleOther (google_other resource): a public factory'),
        );
      });

      test('fails on a reason alone', () {
        expect(
          findingsWith('  GoogleOther: built through another lane\n').single,
          contains('GoogleOther'),
        );
      });

      test('fails when the named manifest has no entry for the class', () {
        expect(
          findingsWith(
            '  GoogleOther:\n'
            '    builtBy: terradart_google_beta\n'
            '    reason: the beta lane builds it\n',
          ).single,
          contains('GoogleOther'),
        );
      });

      for (final value in ['false', '{}', '[]']) {
        test('fails on a non-string entry ($value)', () {
          expect(
            findingsWith('  GoogleOther: $value\n').single,
            contains('GoogleOther'),
          );
        });
      }

      test('fails on an empty reason', () {
        expect(
          findingsWith('  GoogleOther: ""\n').single,
          contains('GoogleOther'),
        );
      });
    });

    test('a scalar or passthrough input with no manifest slot', () {
      final findings = _findings(
        '$_params, TfArg<String>? label, '
        'TfArg<Map<String, dynamic>>? customization',
        slots,
      );
      expect(findings, hasLength(2));
      expect(findings, everyElement(contains('no manifest slot builds it')));
    });

    test('a scalar input the manifest builds with another type', () {
      final findings = _findings('$_params, TfArg<int>? size', [
        ...slots,
        const MigrateSlot(
          tfName: 'size',
          dartName: 'size',
          kind: MigrateSlotKind.scalar,
          required: false,
          dartType: 'String',
        ),
      ]);
      expect(findings.single, contains('GoogleThing.size'));
    });

    test('a factory whose manifest entry names another Terraform type', () {
      final api = WrapperApi.parse([
        _enum,
        _sealed,
        _helpers,
        _factory(_params).replaceFirst("'google_thing'", "'google_thing_v2'"),
      ]);
      expect(
        coverageFindings(_manifest(slots), api).single,
        contains('google_thing_v2'),
      );
    });

    test('a data source the manifest records as a resource', () {
      final api = WrapperApi.parse([
        _enum,
        _sealed,
        _helpers,
        _factory(_params).replaceFirst('extends Resource', 'extends Data'),
      ]);
      expect(
        coverageFindings(_manifest(slots), api).single,
        contains('GoogleThing'),
      );
    });

    test('a factory behind an intermediate class with no entry', () {
      final api = WrapperApi.parse([
        _enum,
        _sealed,
        _helpers,
        _factory(_params),
        '''
abstract class GoogleBase extends Resource {
  GoogleBase(super.localName, {super.lifecycle});
}
final class GoogleSub extends GoogleBase {
  static const String tfType = 'google_sub';
  GoogleSub(super.localName, {TfArg<String>? name, super.lifecycle});
}
''',
      ]);
      expect(
        coverageFindings(_manifest(slots), api).single,
        contains('GoogleSub'),
      );
    });

    test('a sealed choice whose Terraform keys are swapped', () {
      final findings = _findings(_params, [
        _tierSlot,
        _tiersSlot,
        const MigrateSlot(
          tfName: '',
          dartName: 'source',
          kind: MigrateSlotKind.sealed,
          required: true,
          merged: true,
          variants: {'image': 'SourceDisk', 'disk': 'SourceImage'},
        ),
        _networkSlot,
      ]);
      expect(findings.single, contains('GoogleThing.source'));
    });

    test('a sealed variant whose shorthand the sealed type lacks', () {
      final base = _manifest(slots);
      final manifest = MigrateManifest(
        package: base.package,
        entries: base.entries,
        helpers: {
          ...base.helpers,
          'SourceImage': MigrateHelper(
            className: 'SourceImage',
            shorthand: 'doesNotExist',
            slots: base.helpers['SourceImage']!.slots,
          ),
        },
        enums: base.enums,
      );
      final api = WrapperApi.parse([
        _enum,
        _sealed,
        _helpers,
        _factory(_params),
      ]);
      expect(coverageFindings(manifest, api).single, contains('doesNotExist'));
    });

    test('an output getter inherited from a package class', () {
      final api = WrapperApi.parse([
        _enum,
        _sealed,
        _helpers,
        _factory(
          _params,
        ).replaceFirst('extends Resource', 'extends GoogleThingBase'),
        '''
abstract class GoogleThingBase extends Resource {
  GoogleThingBase(super.localName, {super.lifecycle});
  TfRef<String> get selfLink => TfRef.attribute<String>(this, 'self_link');
}
''',
      ]);
      expect(
        coverageFindings(_manifest(slots), api),
        contains(contains('GoogleThing.selfLink')),
      );
    });

    test('a TfArg-wrapped helper the manifest builds as a scalar', () {
      final findings = _findings('$_params, TfArg<ThingConfig>? config', [
        ...slots,
        const MigrateSlot(
          tfName: 'config',
          dartName: 'config',
          kind: MigrateSlotKind.scalar,
          required: false,
          dartType: 'ThingConfig',
        ),
      ]);
      expect(findings.single, contains('GoogleThing.config'));
    });

    test('a RefTo slot that emits another attribute', () {
      final findings = coverageFindings(
        _manifest(slots),
        WrapperApi.parse([
          _enum,
          _sealed,
          _helpers,
          _factory(_params, network: 'self_link'),
        ]),
      );
      expect(findings.single, contains('GoogleThing.network'));
    });

    test('a merged sealed choice the manifest reads under a key', () {
      final findings = _findings(_params, [
        _tierSlot,
        _tiersSlot,
        const MigrateSlot(
          tfName: 'source',
          dartName: 'source',
          kind: MigrateSlotKind.sealed,
          required: true,
          variants: {'image': 'SourceImage', 'disk': 'SourceDisk'},
        ),
        _networkSlot,
      ]);
      expect(findings.single, contains('GoogleThing.source'));
    });

    test('a typed input with no manifest slot', () {
      final findings = _findings(_params, [_tiersSlot, _sourceSlot]);
      expect(findings, hasLength(2));
      expect(findings.first, contains('no manifest slot builds it'));
    });

    test('a manual slot fails unless the ledger names its type', () {
      const manual = MigrateSlot(
        tfName: 'tier',
        dartName: 'tier',
        kind: MigrateSlotKind.manual,
        required: false,
        reason: 'spread-merged enum',
      );
      final withManual = [manual, _tiersSlot, _sourceSlot, _networkSlot];
      expect(
        _findings(_params, withManual).single,
        contains('manual, spread-merged enum'),
      );
      final used = <String>{};
      expect(
        _findings(
          _params,
          withManual,
          debt: const {'google_thing': 'deliberate'},
          usedDebt: used,
        ),
        isEmpty,
      );
      expect(used, {'google_thing'});
    });

    test('an output getter the manifest does not record', () {
      final findings = _findings(_params, slots, getters: const []);
      expect(findings.single, contains('GoogleThing.name: output getter'));
    });

    test('an enum whose members differ from the package', () {
      final findings = _findings(
        _params,
        slots,
        tier: const {'BASIC': 'basic'},
      );
      expect(findings.single, startsWith('enum Tier:'));
    });
  });
}
