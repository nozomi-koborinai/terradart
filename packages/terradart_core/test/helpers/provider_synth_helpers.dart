import 'dart:convert';
import 'dart:io';

import 'package:terradart_core/catalog.dart';
import 'package:terradart_core/terradart_core.dart';

/// Resolves the wrap schema fixture directory for [sourceDir], working from
/// either a package root (`packages/terradart_<provider>`) or the repo root.
String providerFixtureDir(String sourceDir) {
  final fromPackage = '../terradart_codegen/test/fixtures/wrap/$sourceDir';
  final fromRepo = 'packages/terradart_codegen/test/fixtures/wrap/$sourceDir';
  if (File('$fromPackage/provider_version.txt').existsSync()) {
    return fromPackage;
  }
  return fromRepo;
}

/// Decodes `<fixtureDir>/schema.json` and returns its single provider schema.
Map<String, dynamic> providerFixtureSchema(String fixtureDir) {
  final root =
      jsonDecode(File('$fixtureDir/schema.json').readAsStringSync())
          as Map<String, dynamic>;
  return (root['provider_schemas'] as Map<String, dynamic>).values.single
      as Map<String, dynamic>;
}

/// Returns the Terraform type names of [kind] in [catalog].
Set<String> catalogTypes(Iterable<CatalogEntry> catalog, CatalogKind kind) => {
  for (final e in catalog.where((e) => e.kind == kind)) e.tfType,
};

/// Recursively yields every map key nested anywhere inside [value].
Iterable<String> jsonKeysDeep(Object? value) sync* {
  if (value is Map) {
    for (final e in value.entries) {
      yield e.key as String;
      yield* jsonKeysDeep(e.value);
    }
  } else if (value is List) {
    for (final v in value) {
      yield* jsonKeysDeep(v);
    }
  }
}

/// Synthesizes [stack] and returns its `provider.<providerName>` block.
Map<String, dynamic> providerBlockOf(Stack stack, String providerName) =>
    (stack.synth().tfJson['provider'] as Map<String, dynamic>)[providerName]
        as Map<String, dynamic>;
