import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:terradart_codegen/src/codegen/constructor_params.dart';
import 'package:terradart_codegen/src/codegen/providers/aws_provider_rules.dart';
import 'package:terradart_codegen/src/codegen/providers/google_provider_rules.dart';
import 'package:terradart_codegen/src/codegen/providers/provider_rules.dart';
import 'package:terradart_codegen/src/codegen/wrap_init/clock.dart';
import 'package:terradart_codegen/src/codegen/wrap_init/output_dir_resolver.dart';
import 'package:terradart_codegen/src/codegen/wrap_init/wrap_init_draft.dart';
import 'package:terradart_codegen/src/codegen/wrap_init/wrap_init_generator.dart';
import 'package:terradart_codegen/src/codegen/wrapper_overrides/wrapper_override.dart';
import 'package:terradart_codegen/src/ir/resource_def.dart';
import 'package:terradart_codegen/src/parser/schema_parser.dart';
import 'package:test/test.dart';

void main() {
  late final ResourceDef googlePubsubTopic;
  late final ResourceDef googleProject;

  setUpAll(() {
    final pubsubSrc = File(
      p.join(
        'test',
        'fixtures',
        'schema',
        'google_pubsub_topic_v7.schema.json',
      ),
    ).readAsStringSync();
    final pubsubIr = const SchemaJsonParser().parseString(
      pubsubSrc,
      providerVersion: '7.31.0',
    );
    googlePubsubTopic = pubsubIr.resources['google_pubsub_topic']!;

    final projSrc = File(
      p.join('test', 'fixtures', 'schema', 'google_project_v7.schema.json'),
    ).readAsStringSync();
    final projIr = const SchemaJsonParser().parseString(
      projSrc,
      providerVersion: '7.31.0',
    );
    googleProject = projIr.dataSources['google_project']!;
  });

  WrapInitGenerator generator() {
    const rules = GoogleProviderRules();
    return WrapInitGenerator(
      clock: FixedClock(DateTime.utc(2026, 1, 1)),
      outputDirResolver: OutputDirResolver(aliases: rules.outputDirAliases),
      providerRules: rules,
    );
  }

  group('WrapInitGenerator axis derivation', () {
    test('kind=resource: no `kind:` line in draft axes', () {
      final draft = generator().generate(
        terraformType: 'google_pubsub_topic',
        def: googlePubsubTopic,
        kind: WrapperOverrideKind.resource,
        mm: null,
      );
      final keys = draft.axes.map((WrapInitAxis a) => a.key).toList();
      expect(keys, isNot(contains('kind')));
    });

    test('kind=dataSource: emits explicit `kind: data_source`', () {
      final draft = generator().generate(
        terraformType: 'google_project',
        def: googleProject,
        kind: WrapperOverrideKind.dataSource,
        mm: null,
      );
      final kindAxis =
          draft.axes.firstWhere((WrapInitAxis a) => a.key == 'kind')
              as FilledAxis;
      expect(kindAxis.value, 'data_source');
    });

    test('authoritative IAM adjuncts seed a replace-semantics curatedDoc', () {
      TodoAxis? curatedDoc(String type) =>
          generator()
                  .generate(
                    terraformType: type,
                    def: googlePubsubTopic,
                    kind: WrapperOverrideKind.resource,
                    mm: null,
                  )
                  .axes
                  .where((WrapInitAxis a) => a.key == 'curatedDoc')
                  .firstOrNull
              as TodoAxis?;
      expect(curatedDoc('google_pubsub_topic'), isNull);
      final binding = curatedDoc('google_pubsub_topic_iam_binding')!.seed;
      expect(binding, startsWith('/// Authoritative IAM binding'));
      expect(binding, contains('`google_pubsub_topic_iam_member`'));
      expect(
        curatedDoc('google_pubsub_topic_iam_policy')!.seed,
        contains('Replaces the entire IAM policy'),
      );
    });

    test(
      'omits redundant extraGetters TODO when deriveOutputGetters is set',
      () {
        final draft = generator().generate(
          terraformType: 'google_pubsub_topic',
          def: googlePubsubTopic,
          kind: WrapperOverrideKind.resource,
          mm: null,
        );
        expect(
          draft.axes.where((WrapInitAxis a) => a.key == 'extraGetters'),
          isEmpty,
        );
      },
    );

    test('fillParamOrder writes the natural constructor order', () {
      Object? paramOrder({required bool fill}) {
        final axis = generator()
            .generate(
              terraformType: 'google_pubsub_topic',
              def: googlePubsubTopic,
              kind: WrapperOverrideKind.resource,
              mm: null,
              fillParamOrder: fill,
            )
            .axes
            .firstWhere((WrapInitAxis a) => a.key == 'paramOrder');
        return axis is FilledAxis ? axis.value : null;
      }

      expect(paramOrder(fill: false), isNull);
      expect(
        paramOrder(fill: true),
        orderedConstructorParams(googlePubsubTopic, null),
      );
      expect(paramOrder(fill: true), contains('name'));
      expect(paramOrder(fill: true), isNot(contains('id')));
    });

    test('schemaStubBodyMode=bare for data source (explicit)', () {
      final draft = generator().generate(
        terraformType: 'google_project',
        def: googleProject,
        kind: WrapperOverrideKind.dataSource,
        mm: null,
      );
      final axis =
          draft.axes.firstWhere(
                (WrapInitAxis a) => a.key == 'schemaStubBodyMode',
              )
              as FilledAxis;
      expect(axis.value, 'bare');
    });

    test('a data source derives enums and sealed groups on a lane whose '
        'hints cover data sources', () {
      Iterable<String> keys(ProviderRules rules) =>
          WrapInitGenerator(
                clock: FixedClock(DateTime.utc(2026, 1, 1)),
                outputDirResolver: OutputDirResolver(
                  aliases: rules.outputDirAliases,
                ),
                providerRules: rules,
              )
              .generate(
                terraformType: 'google_project',
                def: googleProject,
                kind: WrapperOverrideKind.dataSource,
                mm: null,
              )
              .axes
              .map((a) => a.key);
      final derived = {'deriveEnums', 'deriveExactlyOne'};
      expect(keys(const AwsProviderRules()), containsAll(derived));
      expect(
        keys(const GoogleProviderRules()).toSet().intersection(derived),
        isEmpty,
      );
    });

    test('schemaStubBodyMode line omitted for resource (default)', () {
      final draft = generator().generate(
        terraformType: 'google_pubsub_topic',
        def: googlePubsubTopic,
        kind: WrapperOverrideKind.resource,
        mm: null,
      );
      final keys = draft.axes.map((WrapInitAxis a) => a.key).toList();
      expect(keys, isNot(contains('schemaStubBodyMode')));
    });

    test('paramOrder is CommentedAxis with non-empty schema-derived list', () {
      final draft = generator().generate(
        terraformType: 'google_pubsub_topic',
        def: googlePubsubTopic,
        kind: WrapperOverrideKind.resource,
        mm: null,
      );
      final axis =
          draft.axes.firstWhere((WrapInitAxis a) => a.key == 'paramOrder')
              as CommentedAxis;
      final value = axis.value as List<String>;
      expect(value, isNotEmpty);
      expect(
        ['name', 'project', 'labels'].any(value.contains),
        isTrue,
        reason:
            'expected at least one of name/project/labels in paramOrder, got $value',
      );
    });

    test('paramOrder banner is paramOrderCommentedBanner string', () {
      final draft = generator().generate(
        terraformType: 'google_pubsub_topic',
        def: googlePubsubTopic,
        kind: WrapperOverrideKind.resource,
        mm: null,
      );
      final axis =
          draft.axes.firstWhere((WrapInitAxis a) => a.key == 'paramOrder')
              as CommentedAxis;
      expect(axis.banner, contains('paramOrder is commented'));
    });
  });
}
