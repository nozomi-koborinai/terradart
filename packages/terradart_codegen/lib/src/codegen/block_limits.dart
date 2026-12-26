import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:yaml/yaml.dart';

import '../ir/nested_block.dart';
import 'provider_enums.dart';
import 'wrapper_overrides/wrapper_override.dart';

/// Writes the `required_blocks` and `single_blocks` hints under [sourceDir]
/// into [schema], the decoded `schema.json`.
///
/// A plugin-framework provider declares these limits in validators, and
/// `terraform providers schema` does not print validators.
void applyBlockLimits(Map<String, Object?> schema, String sourceDir) {
  final provider =
      (schema['provider_schemas'] as Map).values.single as Map<String, Object?>;
  for (final kind in WrapperOverrideKind.values) {
    final dir = Directory(providerHintsDir(sourceDir, kind));
    if (!dir.existsSync()) continue;
    final types =
        provider[switch (kind) {
              WrapperOverrideKind.resource => 'resource_schemas',
              WrapperOverrideKind.dataSource => 'data_source_schemas',
            }]
            as Map<String, Object?>? ??
        const {};
    for (final file in dir.listSync().whereType<File>()) {
      if (p.extension(file.path) != '.yaml') continue;
      final hints = loadYaml(file.readAsStringSync());
      if (hints is! YamlMap) continue;
      final type = types[p.basenameWithoutExtension(file.path)];
      for (final (key, apply) in [
        ('required_blocks', _require),
        ('single_blocks', _single),
      ]) {
        for (final path in hints[key] as YamlList? ?? const []) {
          final body = _blockBody(type, '$path'.split('.'));
          if (body == null) {
            throw FormatException(
              '${file.path}: $key $path names no list or set block of '
              'schema.json',
            );
          }
          apply(body);
        }
      }
    }
  }
}

void _require(Map<String, Object?> body) => body['min_items'] = 1;

void _single(Map<String, Object?> body) {
  if (body['max_items'] == 1) return;
  body['max_items'] = 1;
  body[singleInListKey] = true;
}

Map<String, Object?>? _blockBody(Object? type, List<String> path) {
  Object? body = type;
  for (final name in path) {
    if (body is! Map) return null;
    final types = (body['block'] as Map?)?['block_types'];
    body = types is Map ? types[name] : null;
  }
  return body is Map<String, Object?> &&
          const {'list', 'set'}.contains(body['nesting_mode'])
      ? body
      : null;
}
