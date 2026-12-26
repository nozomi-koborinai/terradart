/// Every data source whose provider schema marks `id` as an optional, settable
/// lookup key (not computed-only and not Terraform SDKv2's undescribed
/// synthetic `id`) must expose `id` — either as an optional constructor
/// argument or as a `.id` variant on a sealed lookup argument — across its
/// generated constructor, migration manifest, and catalog metadata.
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
/// constructor's named `id` parameter state, whether it declares a `get id`
/// output getter, and any sealed parameter names whose sealed class exposes a
/// `.id` factory constructor.
({({bool isRequired})? idParam, bool hasIdGetter, Set<String> sealedIdParams})
dataSourceIdMembers(String source, String className) {
  final unit = parseString(content: source).unit;
  final sealedWithId = <String>{};
  for (final cls in unit.declarations.whereType<ClassDeclaration>()) {
    if (cls.sealedKeyword == null) continue;
    for (final member in cls.body.members) {
      if (member is ConstructorDeclaration &&
          member.factoryKeyword != null &&
          member.name?.lexeme == 'id') {
        sealedWithId.add(cls.namePart.typeName.lexeme);
      }
    }
  }
  for (final cls in unit.declarations.whereType<ClassDeclaration>()) {
    if (cls.namePart.typeName.lexeme != className) continue;
    ({bool isRequired})? idParam;
    var hasIdGetter = false;
    final sealedIdParams = <String>{};
    for (final member in cls.body.members) {
      if (member is ConstructorDeclaration &&
          member.factoryKeyword == null &&
          member.name == null) {
        for (final param in member.parameters.parameters) {
          final name = param.name?.lexeme;
          if (name == 'id') {
            idParam = (isRequired: param.isRequired);
          } else if (name != null) {
            final type = param.type;
            final typeName = type is NamedType ? type.name.lexeme : null;
            if (typeName != null && sealedWithId.contains(typeName)) {
              sealedIdParams.add(name);
            }
          }
        }
      } else if (member is MethodDeclaration &&
          member.isGetter &&
          member.name.lexeme == 'id') {
        hasIdGetter = true;
      }
    }
    return (
      idParam: idParam,
      hasIdGetter: hasIdGetter,
      sealedIdParams: sealedIdParams,
    );
  }
  return (idParam: null, hasIdGetter: false, sealedIdParams: const {});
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
      const sealedSrc = '''
sealed class DataExampleIdentifier {
  const DataExampleIdentifier();
  const factory DataExampleIdentifier.id(TfArg<String> id) = _Id;
}
final class DataExample {
  DataExample(super.localName, {required DataExampleIdentifier identifier});
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');
}
''';
      const sealedWithoutIdSrc = '''
sealed class DataExampleScope {
  const DataExampleScope();
  const factory DataExampleScope.accountId(TfArg<String> id) = _AccountId;
}
final class DataExample {
  DataExample(super.localName, {required DataExampleScope scope});
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');
}
''';
      final optional = dataSourceIdMembers(optionalSrc, 'DataExample');
      expect(optional.idParam, (isRequired: false));
      expect(optional.hasIdGetter, isTrue);
      expect(optional.sealedIdParams, isEmpty);

      final required_ = dataSourceIdMembers(requiredSrc, 'DataExample');
      expect(required_.idParam, (isRequired: true));
      expect(required_.hasIdGetter, isTrue);
      expect(required_.sealedIdParams, isEmpty);

      final absent = dataSourceIdMembers(absentSrc, 'DataExample');
      expect(absent.idParam, isNull);
      expect(absent.hasIdGetter, isFalse);
      expect(absent.sealedIdParams, isEmpty);

      final sealed = dataSourceIdMembers(sealedSrc, 'DataExample');
      expect(sealed.idParam, isNull);
      expect(sealed.hasIdGetter, isTrue);
      expect(sealed.sealedIdParams, {'identifier'});

      final sealedWithoutId = dataSourceIdMembers(
        sealedWithoutIdSrc,
        'DataExample',
      );
      expect(sealedWithoutId.idParam, isNull);
      expect(sealedWithoutId.hasIdGetter, isTrue);
      expect(sealedWithoutId.sealedIdParams, isEmpty);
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
        final (:idParam, :hasIdGetter, :sealedIdParams) = dataSourceIdMembers(
          file.readAsStringSync(),
          className,
        );
        final entry = manifest!.entryFor(type, CatalogKind.dataSource);
        final manifestIdSlot = entry?.slots
            .where((s) => s.tfName == 'id')
            .firstOrNull;
        final sealedIdSlot = entry?.slots
            .where(
              (s) =>
                  s.kind == MigrateSlotKind.sealed &&
                  (s.variants?.containsKey('id') ?? false),
            )
            .firstOrNull;
        final catalogHasId =
            catalogEntry?.constructorParams.contains('id') ?? false;

        if (expectsOptionalDataSourceId(block)) {
          if (!hasIdGetter) {
            violations.add(
              '${lane.name}: data.$type ($className) missing `get id` output '
              'getter',
            );
          }
          if (sealedIdSlot != null) {
            final sealedParam = sealedIdSlot.dartName;
            final variantClass = sealedIdSlot.variants!['id']!;
            if (!sealedIdParams.contains(sealedParam)) {
              violations.add(
                '${lane.name}: data.$type ($className) missing sealed '
                '`$sealedParam` constructor parameter with `.id` variant',
              );
            }
            if (!(catalogEntry?.constructorParams.contains(sealedParam) ??
                false)) {
              violations.add(
                '${lane.name}: data.$type ($className) missing `$sealedParam` '
                'in catalog constructorParams',
              );
            }
            if (!(catalogEntry?.nestedTypes.contains(variantClass) ?? false)) {
              violations.add(
                '${lane.name}: data.$type ($className) missing `$variantClass` '
                'in catalog nestedTypes',
              );
            }
          } else {
            if (idParam == null || idParam.isRequired) {
              violations.add(
                '${lane.name}: data.$type ($className) missing optional `id` '
                'constructor parameter',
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
          }
        } else if (isComputedOnlyDataSourceId(block)) {
          if (idParam != null || sealedIdParams.isNotEmpty) {
            violations.add(
              '${lane.name}: data.$type ($className) exposes computed-only '
              '`id` in constructor',
            );
          }
          if (manifestIdSlot != null || sealedIdSlot != null) {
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
