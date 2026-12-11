import 'dart:convert';
import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:terradart_codegen/src/codegen/naming.dart';
import 'package:terradart_codegen/src/codegen/wrapper_overrides/_registry.dart';
import 'package:terradart_codegen/src/codegen/wrapper_overrides/yaml_loader.dart';
import 'package:terradart_codegen/src/ir/attribute.dart';
import 'package:terradart_codegen/src/ir/constraints.dart';
import 'package:terradart_codegen/src/ir/resource_def.dart';
import 'package:terradart_codegen/src/ir/type_def.dart';
import 'package:terradart_codegen/src/parser/ir_merger.dart';
import 'package:terradart_codegen/src/parser/mm_yaml_parser.dart';
import 'package:terradart_codegen/src/parser/schema_parser.dart';

const defaultOverrideRoot = 'lib/src/codegen/wrapper_overrides/yaml';
const defaultWrapSchemaPath = 'test/fixtures/wrap/source/schema.json';
const defaultWrapMmDir = 'test/fixtures/wrap/source/mm';

/// Extracts the raw `block` map for [terraformType] from a provider schema JSON
/// string.
Map<String, dynamic> rawResourceBlockFromJson(
  String schemaJson,
  String terraformType,
) {
  final decoded = jsonDecode(schemaJson) as Map<String, dynamic>;
  final providerSchemas = (decoded['provider_schemas'] as Map)
      .cast<String, dynamic>();
  final providerBody = (providerSchemas.values.single as Map)
      .cast<String, dynamic>();
  final resourceSchemas = (providerBody['resource_schemas'] as Map)
      .cast<String, dynamic>();
  final resource = (resourceSchemas[terraformType] as Map)
      .cast<String, dynamic>();
  return (resource['block'] as Map).cast<String, dynamic>();
}

/// Loads [schemaPath] and extracts the raw `block` map for [terraformType].
Map<String, dynamic> rawResourceBlock(
  String terraformType, {
  String schemaPath = defaultWrapSchemaPath,
}) => rawResourceBlockFromJson(
  File(schemaPath).readAsStringSync(),
  terraformType,
);

/// Derives the PascalCase Google resource stem for [terraformType].
String googleResourcePrefixOf(String terraformType) {
  const providerPrefix = 'google_';
  final short = terraformType.startsWith(providerPrefix)
      ? terraformType.substring(providerPrefix.length)
      : terraformType;
  return snakeToPascal(short);
}

typedef ConvergenceSetup = ({
  Map<String, ResourceDef> resources,
  LoadedOverrides loaded,
});

/// Loads the merged GA Google fixture IR and committed wrapper overrides for
/// convergence probe tests.
ConvergenceSetup loadConvergenceSetup() {
  final schemaSrc = File(defaultWrapSchemaPath).readAsStringSync();
  final baseIr = const SchemaJsonParser().parseString(schemaSrc);

  final mm = <String, MmResourceOverrides>{};
  final mmDirRef = Directory(defaultWrapMmDir);
  if (mmDirRef.existsSync()) {
    for (final file in mmDirRef.listSync().whereType<File>().where(
      (f) => f.path.endsWith('.yaml'),
    )) {
      final key = p.basenameWithoutExtension(file.path);
      mm[key] = const MmYamlParser().parseString(file.readAsStringSync());
    }
  }

  final ir = mm.isEmpty
      ? baseIr
      : const IrMerger().merge(base: baseIr, overrides: mm);
  final loaded = loadWrapperOverrides(rootDir: defaultOverrideRoot);
  return (resources: ir.resources, loaded: loaded);
}

/// Builds an optional string [Attribute] for codegen unit tests.
Attribute optionalStringAttr(String name) => Attribute(
  name: name,
  type: const StringType(),
  constraints: const Constraints(optional: true),
);
