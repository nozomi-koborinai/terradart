/// Every data source whose provider schema marks `id` as an optional, settable
/// lookup key (not computed-only and not Terraform SDKv2's undescribed
/// synthetic `id`) must expose an optional `id` argument in its generated
/// constructor, migration manifest, and catalog metadata.
library;

import 'dart:convert';
import 'dart:io';

import 'package:analyzer/dart/analysis/utilities.dart';
import 'package:analyzer/dart/ast/ast.dart';
import 'package:path/path.dart' as p;
import 'package:terradart_appwrite/catalog.dart' as appwrite;
import 'package:terradart_aws/catalog.dart' as aws;
import 'package:terradart_azure/catalog.dart' as azure;
import 'package:terradart_cloudflare/catalog.dart' as cloudflare;
import 'package:terradart_codegen/src/codegen/naming.dart'
    show dataSourceClassName;
import 'package:terradart_google/catalog.dart' as google;
import 'package:terradart_google_beta/catalog.dart' as beta;
import 'package:terradart_migrate/terradart_migrate.dart';
import 'package:terradart_supabase/catalog.dart' as supabase;
import 'package:test/test.dart';

import 'wrap_lanes.dart';

bool _blockHasNestedType(Map<String, dynamic> block) {
  final attrs = block['attributes'] as Map<String, dynamic>? ?? const {};
  for (final value in attrs.values) {
    if (value is Map<String, dynamic> && value.containsKey('nested_type')) {
      return true;
    }
  }
  final blockTypes = block['block_types'] as Map<String, dynamic>? ?? const {};
  for (final value in blockTypes.values) {
    final nested = value is Map<String, dynamic> ? value['block'] : null;
    if (nested is Map<String, dynamic> && _blockHasNestedType(nested)) {
      return true;
    }
  }
  return false;
}

/// Whether [block] (a raw Terraform `data_source_schemas.<type>.block`) defines
/// an optional, settable `id` lookup key rather than a computed-only output or
/// Terraform SDKv2's auto-injected synthetic `id`.
bool expectsOptionalDataSourceId(Map<String, dynamic> block) {
  final attrs = block['attributes'] as Map<String, dynamic>? ?? const {};
  final id = attrs['id'];
  if (id is! Map<String, dynamic>) return false;
  if (id['required'] == true || id['optional'] != true) return false;
  final isComputed = id['computed'] == true;
  final isString = id['type'] == 'string';
  final hasDescription =
      (id['description'] as String?)?.trim().isNotEmpty ?? false;
  final isSdkV2SyntheticId =
      isComputed && isString && !hasDescription && !_blockHasNestedType(block);
  return !isSdkV2SyntheticId;
}

/// Whether [block] defines `id` as computed-only (not settable by users).
bool isComputedOnlyDataSourceId(Map<String, dynamic> block) {
  final attrs = block['attributes'] as Map<String, dynamic>? ?? const {};
  final id = attrs['id'];
  if (id is! Map<String, dynamic>) return false;
  return id['computed'] == true &&
      id['optional'] != true &&
      id['required'] != true;
}

/// Inspects [className] in [source] and returns its unnamed generative
/// constructor's named `id` parameter state plus whether it declares a `get id`
/// output getter.
({({bool isRequired})? idParam, bool hasIdGetter}) dataSourceIdMembers(
  String source,
  String className,
) {
  final unit = parseString(content: source).unit;
  for (final cls in unit.declarations.whereType<ClassDeclaration>()) {
    if (cls.namePart.typeName.lexeme != className) continue;
    ({bool isRequired})? idParam;
    var hasIdGetter = false;
    for (final member in cls.body.members) {
      if (member is ConstructorDeclaration &&
          member.factoryKeyword == null &&
          member.name == null) {
        for (final param in member.parameters.parameters) {
          if (param.name?.lexeme == 'id') {
            idParam = (isRequired: param.isRequired);
          }
        }
      } else if (member is MethodDeclaration &&
          member.isGetter &&
          member.name.lexeme == 'id') {
        hasIdGetter = true;
      }
    }
    return (idParam: idParam, hasIdGetter: hasIdGetter);
  }
  return (idParam: null, hasIdGetter: false);
}

final _catalogsByPackage = <String, List<google.CatalogEntry>>{
  'terradart_google': google.terradartGoogleCatalog,
  'terradart_google_beta': beta.terradartGoogleBetaCatalog,
  'terradart_appwrite': appwrite.terradartAppwriteCatalog,
  'terradart_cloudflare': cloudflare.terradartCloudflareCatalog,
  'terradart_aws': aws.terradartAwsCatalog,
  'terradart_azure': azure.terradartAzureCatalog,
  'terradart_supabase': supabase.terradartSupabaseCatalog,
};

void main() {
  group('expectsOptionalDataSourceId', () {
    test('accepts optional non-computed id', () {
      expect(
        expectsOptionalDataSourceId({
          'attributes': {
            'id': {'type': 'string', 'optional': true},
          },
        }),
        isTrue,
      );
    });

    test('accepts optional+computed id with a description', () {
      expect(
        expectsOptionalDataSourceId({
          'attributes': {
            'id': {
              'type': 'string',
              'description': 'The proxy rule ID.',
              'optional': true,
              'computed': true,
            },
          },
        }),
        isTrue,
      );
    });

    test('accepts optional+computed non-string id', () {
      expect(
        expectsOptionalDataSourceId({
          'attributes': {
            'id': {'type': 'number', 'optional': true, 'computed': true},
          },
        }),
        isTrue,
      );
    });

    test(
      'accepts undescribed optional+computed string id on a Plugin Framework '
      'block with nested_type',
      () {
        expect(
          expectsOptionalDataSourceId({
            'attributes': {
              'id': {'type': 'string', 'optional': true, 'computed': true},
              'filter': {
                'optional': true,
                'nested_type': {
                  'nesting_mode': 'single',
                  'attributes': <String, dynamic>{},
                },
              },
            },
          }),
          isTrue,
        );
      },
    );

    test('rejects SDKv2 synthetic undescribed optional+computed string id', () {
      expect(
        expectsOptionalDataSourceId({
          'attributes': {
            'id': {'type': 'string', 'optional': true, 'computed': true},
            'name': {'type': 'string', 'optional': true},
          },
        }),
        isFalse,
      );
    });

    test('rejects computed-only and required id', () {
      expect(
        expectsOptionalDataSourceId({
          'attributes': {
            'id': {'type': 'string', 'computed': true},
          },
        }),
        isFalse,
      );
      expect(
        expectsOptionalDataSourceId({
          'attributes': {
            'id': {'type': 'string', 'required': true},
          },
        }),
        isFalse,
      );
    });
  });

  group('dataSourceIdMembers', () {
    test('detects optional, required, absent id params and id getter', () {
      const optionalSrc = '''
final class DataExample {
  DataExample(super.localName, {TfArg<String>? id});
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');
}
''';
      const requiredSrc = '''
final class DataExample {
  DataExample(super.localName, {required TfArg<String> id});
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');
}
''';
      const absentSrc = '''
final class DataExample {
  DataExample(super.localName, {TfArg<String>? domain});
}
''';
      expect(dataSourceIdMembers(optionalSrc, 'DataExample'), (
        idParam: (isRequired: false),
        hasIdGetter: true,
      ));
      expect(dataSourceIdMembers(requiredSrc, 'DataExample'), (
        idParam: (isRequired: true),
        hasIdGetter: true,
      ));
      expect(dataSourceIdMembers(absentSrc, 'DataExample'), (
        idParam: null,
        hasIdGetter: false,
      ));
    });
  });

  test('every lane exposes optional settable data-source id and skips '
      'computed-only id', () {
    final lanes = parseWrapLanes(File(providersPath).readAsStringSync());
    final violations = <String>[];

    for (final lane in lanes) {
      final package = p.basename(lane.outputPackage);
      final manifest = manifestForPackage(package);
      final catalog = _catalogsByPackage[package];
      expect(manifest, isNotNull, reason: 'missing manifest for $package');
      expect(catalog, isNotNull, reason: 'missing catalog for $package');

      final catalogByType = {
        for (final entry in catalog!)
          if (entry.kind == CatalogKind.dataSource) entry.tfType: entry,
      };

      final schema =
          jsonDecode(
                File(p.join(lane.schemaDir, 'schema.json')).readAsStringSync(),
              )
              as Map<String, dynamic>;
      final provider =
          (schema['provider_schemas'] as Map<String, dynamic>).values.single
              as Map<String, dynamic>;
      final dataSources =
          provider['data_source_schemas'] as Map<String, dynamic>? ?? const {};

      for (final MapEntry(key: type, :value) in dataSources.entries) {
        final file = File(
          p.join(lane.outputPackage, 'lib', 'src', 'data', '$type.dart'),
        );
        if (!file.existsSync()) continue;

        final block =
            (value as Map<String, dynamic>)['block'] as Map<String, dynamic>;
        final catalogEntry = catalogByType[type];
        final className = catalogEntry?.className ?? dataSourceClassName(type);
        final (:idParam, :hasIdGetter) = dataSourceIdMembers(
          file.readAsStringSync(),
          className,
        );
        final entry = manifest!.entryFor(type, CatalogKind.dataSource);
        final manifestIdSlot = entry?.slots
            .where((s) => s.tfName == 'id')
            .firstOrNull;
        final catalogHasId =
            catalogEntry?.constructorParams.contains('id') ?? false;

        if (expectsOptionalDataSourceId(block)) {
          if (idParam == null || idParam.isRequired) {
            violations.add(
              '${lane.name}: data.$type ($className) missing optional `id` '
              'constructor parameter',
            );
          }
          if (!hasIdGetter) {
            violations.add(
              '${lane.name}: data.$type ($className) missing `get id` output '
              'getter',
            );
          }
          if (manifestIdSlot == null || manifestIdSlot.required) {
            violations.add(
              '${lane.name}: data.$type ($className) missing optional `id` '
              'slot in migration manifest',
            );
          }
          if (!catalogHasId) {
            violations.add(
              '${lane.name}: data.$type ($className) missing `id` in '
              'catalog constructorParams',
            );
          }
        } else if (isComputedOnlyDataSourceId(block)) {
          if (idParam != null) {
            violations.add(
              '${lane.name}: data.$type ($className) exposes computed-only '
              '`id` in constructor',
            );
          }
          if (manifestIdSlot != null) {
            violations.add(
              '${lane.name}: data.$type ($className) exposes computed-only '
              '`id` in migration manifest',
            );
          }
          if (catalogHasId) {
            violations.add(
              '${lane.name}: data.$type ($className) exposes computed-only '
              '`id` in catalog constructorParams',
            );
          }
        }
      }
    }

    expect(
      violations,
      isEmpty,
      reason:
          'Data sources with an optional, settable `id` lookup key must '
          'expose an optional `id` parameter across wrapper, manifest, and '
          'catalog; computed-only `id` must remain getter-only:\n'
          '${violations.join('\n')}',
    );
  });
}
