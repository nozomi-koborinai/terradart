import 'package:terradart_codegen/src/codegen/catalog_entry_builder.dart';
import 'package:terradart_codegen/src/codegen/wrapper_overrides/wrapper_override.dart';
import 'package:terradart_codegen/src/ir/attribute.dart';
import 'package:terradart_codegen/src/ir/constraints.dart';
import 'package:terradart_codegen/src/ir/nested_block.dart';
import 'package:terradart_codegen/src/ir/resource_def.dart';
import 'package:terradart_codegen/src/ir/type_def.dart';
import 'package:test/test.dart';

import '../support/test_helpers.dart';

NestedBlockDef _block(String name) => NestedBlockDef(
  name: name,
  nesting: NestingMode.single,
  block: const BlockDef(),
  constraints: const Constraints(optional: true),
);

ResourceDef _def({
  required String tfType,
  List<Attribute> attributes = const [],
  List<NestedBlockDef> nestedBlocks = const [],
  String? description,
}) => ResourceDef(
  terraformType: tfType,
  description: description,
  root: BlockDef(attributes: attributes, nestedBlocks: nestedBlocks),
);

void main() {
  group('catalogConstructorParams', () {
    test(
      'prepends localName and snake→camels plain IR slots in slot order',
      () {
        final def = _def(
          tfType: 'google_pubsub_topic',
          attributes: [
            optionalStringAttr('name'),
            optionalStringAttr('kms_key_name'),
          ],
          nestedBlocks: [_block('message_storage_policy')],
        );
        const override = WrapperOverride(outputDir: 'pubsub');

        final params = catalogConstructorParams(def, override);

        expect(params.first, 'localName');
        expect(params, [
          'localName',
          'name',
          'kmsKeyName',
          'messageStoragePolicy',
        ]);
        expect(params, isNot(contains('lifecycle')));
        expect(params, isNot(contains('dependsOn')));
      },
    );

    test('resolves a customSlot rename to the emitted identifier, not '
        'snakeToCamel(slotName)', () {
      final def = _def(
        tfType: 'google_compute_url_map',
        attributes: [optionalStringAttr('name')],
      );
      const override = WrapperOverride(
        outputDir: 'compute',
        paramOrder: ['name', 'host_rule', 'test'],
        customSlots: {
          'host_rule': CustomSlot(
            paramDeclaration: 'List<ComputeUrlMapUrlMapHostRule>? hostRules',
            argMapEntry: "if (hostRules != null) 'host_rule': x,",
          ),
          'test': CustomSlot(
            paramDeclaration: 'List<ComputeUrlMapUrlMapTest>? tests',
            argMapEntry: "if (tests != null) 'test': x,",
          ),
        },
      );

      final params = catalogConstructorParams(def, override);

      expect(params, ['localName', 'name', 'hostRules', 'tests']);
      expect(params, isNot(contains('hostRule')));
      expect(params, isNot(contains('test')));
    });

    test(
      'resolves a virtual customSlot (no IR slot) like scheduler target',
      () {
        final def = _def(
          tfType: 'google_cloud_scheduler_job',
          attributes: [
            optionalStringAttr('name'),
            optionalStringAttr('region'),
          ],
        );
        const override = WrapperOverride(
          outputDir: 'cloud_scheduler',
          paramOrder: ['name', 'region', 'target'],
          customSlots: {
            'target': CustomSlot(
              paramDeclaration:
                  'required CloudSchedulerJobSchedulerTarget target',
              argMapEntry: 'target.blockKey: x,',
            ),
          },
        );

        final params = catalogConstructorParams(def, override);

        expect(params, ['localName', 'name', 'region', 'target']);
      },
    );

    test('lists a sealed argument under its concept\'s Dart name', () {
      final def = _def(
        tfType: 'aws_thing',
        attributes: [
          optionalStringAttr('name'),
          optionalStringAttr('mysql_source_config'),
          optionalStringAttr('oracle_source_config'),
        ],
      );
      ExactlyOneVariant variant(String m) => (
        tfName: m,
        ident: m,
        fieldType: 'TfArg<String>',
        encodeExpr: '$m.toTfJson()',
        argMapExpr: m,
        deprecation: null,
        defaultValue: null,
      );
      final override = const WrapperOverride(outputDir: 'thing')
          .withSealedArguments(
            paramOrder: const ['name', 'source_config'],
            argMapOrder: null,
            sealedArguments: [
              SealedArgument(
                concept: 'source_config',
                sealedClass: 'ThingSourceConfig',
                optional: false,
                variants: [
                  SoloVariant(
                    variant('mysql_source_config'),
                    className: 'ThingMysqlSourceConfig',
                  ),
                  SoloVariant(
                    variant('oracle_source_config'),
                    className: 'ThingOracleSourceConfig',
                  ),
                ],
              ),
            ],
          );

      expect(catalogConstructorParams(def, override), [
        'localName',
        'name',
        'sourceConfig',
      ]);
    });
  });

  group('paramIdentifier', () {
    test('returns the last identifier token of a paramDeclaration', () {
      expect(
        paramIdentifier('List<ComputeUrlMapUrlMapHostRule>? hostRules'),
        'hostRules',
      );
      expect(
        paramIdentifier('required CloudSchedulerJobSchedulerTarget target'),
        'target',
      );
      expect(
        paramIdentifier('BigQueryConfig? bigqueryConfig'),
        'bigqueryConfig',
      );
    });
  });

  group('scanNestedTypes', () {
    test(
      'returns helper types in declaration order, excluding the main class',
      () {
        const source = '''
// GENERATED FILE - DO NOT EDIT
import 'package:terradart_core/terradart_core.dart';

extension type const BarEnum._(TfArg<String> _) implements TfArg<String> {
  static const a = BarEnum._(TfArgLiteral('A'));

  static const List<BarEnum> values = [a];
}

class FooHelper {
  const FooHelper();
}

class BazHelper {
  const BazHelper();
}

final class GoogleX extends Resource {
  GoogleX(super.localName);
}
''';

        final names = scanNestedTypes(source, mainClass: 'GoogleX');

        expect(names, ['BarEnum', 'FooHelper', 'BazHelper']);
        expect(names, isNot(contains('GoogleX')));
      },
    );

    test('matches sealed / abstract / base qualifiers', () {
      const source = '''
sealed class SchedulerTarget {}

final class PubsubTarget extends SchedulerTarget {}

final class GoogleY extends Resource {}
''';
      final names = scanNestedTypes(source, mainClass: 'GoogleY');
      expect(names, ['SchedulerTarget', 'PubsubTarget']);
    });

    test('returns [] when only the main class is present', () {
      const source = '''
import 'package:terradart_core/terradart_core.dart';

final class GooglePubsubTopic extends Resource {
  GooglePubsubTopic(super.localName);
}
''';
      expect(scanNestedTypes(source, mainClass: 'GooglePubsubTopic'), isEmpty);
    });

    test('does not match indented (nested) declarations', () {
      const source = '''
final class GoogleZ extends Resource {
  // not a real pattern, but proves the column-0 anchor:
  void f() {} // class Inner {}
}
''';
      expect(scanNestedTypes(source, mainClass: 'GoogleZ'), isEmpty);
    });
  });

  group('firstSentence', () {
    test('returns the first sentence of a single-line doc', () {
      expect(
        firstSentence('A named resource. More detail here.'),
        'A named resource.',
      );
    });

    test('collapses a multi-line first sentence to one line', () {
      expect(
        firstSentence('A named resource\nspanning two lines. Then more.'),
        'A named resource spanning two lines.',
      );
    });

    test('empty input yields empty string', () {
      expect(firstSentence(''), '');
      expect(firstSentence('   \n  '), '');
    });

    test('no trailing period returns the whole (collapsed) doc', () {
      expect(
        firstSentence('A summary with no period'),
        'A summary with no period',
      );
      expect(
        firstSentence('Line one\nline two no period'),
        'Line one line two no period',
      );
    });

    test('does not truncate at a common abbreviation', () {
      expect(
        firstSentence('Configures e.g. the thing. Real end.'),
        'Configures e.g. the thing.',
      );
      expect(
        firstSentence('Use i.e. exactly this. Next.'),
        'Use i.e. exactly this.',
      );
      expect(
        firstSentence('Backends, buckets, etc. all work. Done.'),
        'Backends, buckets, etc. all work.',
      );
      expect(
        firstSentence('Global vs. regional maps. Pick one.'),
        'Global vs. regional maps.',
      );
    });

    test(
      'a single sentence ending in an abbreviation degrades to whole doc',
      () {
        expect(firstSentence('See the docs e.g.'), 'See the docs e.g.');
      },
    );
  });

  group('buildCatalogEntry (integration of the pieces)', () {
    test('maps a resource: strips doc markers, derives summary, sorts '
        'sensitive fields, scans nested types', () {
      final def = _def(
        tfType: 'google_demo_thing',
        attributes: [
          optionalStringAttr('name'),
          const Attribute(
            name: 'token',
            type: StringType(),
            constraints: Constraints(optional: true, sensitive: true),
          ),
        ],
      );
      const override = WrapperOverride(
        outputDir: 'demo',
        deriveClassDoc: true,
        extraSensitiveFields: ['extra_secret'],
      );
      const emitted = '''
final class GoogleDemoThing extends Resource {}

class DemoHelper {}
''';

      final entry = buildCatalogEntry(
        tfType: 'google_demo_thing',
        override: override,
        def: def,
        kind: 'resource',
        emittedSource: emitted,
      );

      expect(entry.tfType, 'google_demo_thing');
      expect(entry.className, 'GoogleDemoThing');
      expect(entry.barrel, 'demo');
      expect(entry.kind, 'resource');
      expect(entry.docComment, 'Factory wrapper for `google_demo_thing`.');
      expect(entry.summary, 'Factory wrapper for `google_demo_thing`.');
      expect(entry.constructorParams, ['localName', 'name', 'token']);
      expect(entry.sensitiveFields, ['extra_secret', 'token']);
      expect(entry.nestedTypes, ['DemoHelper']);
    });

    test(
      'falls back to IR description (marker-free) when deriveClassDoc off',
      () {
        final def = _def(
          tfType: 'google_project',
          attributes: [optionalStringAttr('project_id')],
          description: 'Retrieve project metadata. Use downstream.',
        );
        const override = WrapperOverride(
          outputDir: 'data',
          kind: WrapperOverrideKind.dataSource,
        );

        final entry = buildCatalogEntry(
          tfType: 'google_project',
          override: override,
          def: def,
          kind: 'dataSource',
          emittedSource: 'final class DataGoogleProject extends Data {}',
        );

        expect(entry.kind, 'dataSource');
        expect(entry.className, 'DataGoogleProject');
        expect(entry.docComment, 'Retrieve project metadata. Use downstream.');
        expect(entry.summary, 'Retrieve project metadata.');
        expect(entry.sensitiveFields, isEmpty);
        expect(entry.nestedTypes, isEmpty);
      },
    );

    test('data-source catalog includes a required lookup id', () {
      final def = _def(
        tfType: 'appwrite_auth_team',
        attributes: [
          const Attribute(
            name: 'id',
            type: StringType(),
            constraints: Constraints(required: true, computed: true),
          ),
          optionalStringAttr('project_id'),
        ],
      );
      const override = WrapperOverride(
        outputDir: 'data',
        kind: WrapperOverrideKind.dataSource,
      );

      final entry = buildCatalogEntry(
        tfType: 'appwrite_auth_team',
        override: override,
        def: def,
        kind: 'dataSource',
        emittedSource: 'final class DataAppwriteAuthTeam extends Data {}',
      );

      expect(entry.constructorParams, ['localName', 'id', 'projectId']);
    });

    test('data-source twins get a Data-prefixed className', () {
      final def = _def(
        tfType: 'google_compute_network',
        attributes: [optionalStringAttr('name')],
      );
      const override = WrapperOverride(
        outputDir: 'data',
        kind: WrapperOverrideKind.dataSource,
      );

      final entry = buildCatalogEntry(
        tfType: 'google_compute_network',
        override: override,
        def: def,
        kind: 'dataSource',
        emittedSource: 'final class DataGoogleComputeNetwork extends Data {}',
      );

      expect(entry.className, 'DataGoogleComputeNetwork');
    });

    test('deriveClassDoc derives docComment from buildClassDocComment + '
        'curatedDoc', () {
      final def = _def(
        tfType: 'google_pubsub_schema',
        attributes: [optionalStringAttr('name')],
        description: 'A schema is a format. Messages follow it.',
      );
      const override = WrapperOverride(
        outputDir: 'pubsub',
        deriveClassDoc: true,
        curatedDoc: '/// Curated tail.',
      );

      final entry = buildCatalogEntry(
        tfType: 'google_pubsub_schema',
        override: override,
        def: def,
        kind: 'resource',
        emittedSource: 'final class GooglePubsubSchema extends Resource {}',
      );

      expect(
        entry.docComment,
        startsWith('Factory wrapper for `google_pubsub_schema`.'),
      );
      expect(entry.docComment, contains('A schema is a format.'));
      expect(entry.docComment, contains('Curated tail.'));
      expect(entry.docComment, isNot(contains('SHOULD NOT APPEAR')));
      expect(entry.summary, 'Factory wrapper for `google_pubsub_schema`.');
    });
  });
}
