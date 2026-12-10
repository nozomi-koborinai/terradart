import '../enum_emitter.dart';
import '../naming.dart';

class ValidValuesEmitter {
  const ValidValuesEmitter();

  String emit({
    required String fieldName,
    required List<String> enumValues,
    required String resourcePascal,
  }) {
    if (enumValues.length < 2) {
      return '  # Skipped enum for "$fieldName": fewer than 2 values.\n';
    }

    final leaf = _leafFieldName(fieldName);
    final enumName = '$resourcePascal${snakeToPascal(leaf)}';

    final buf = StringBuffer();
    buf.writeln('  # --- validValues: $leaf ---');
    buf.writeln(
      '  # TODO(wrap-promote): rename `$enumName` to a domain-appropriate name.',
    );
    final members = enumMemberNames(enumValues);
    final body = renderTerraformEnum(
      doc: '`$leaf` values.',
      name: enumName,
      members: members,
      rawValues: enumValues,
    );
    for (final line in body.trimRight().split('\n')) {
      buf.writeln(line.isEmpty ? '' : '  $line');
    }
    return buf.toString();
  }

  String leafFieldName(String fieldPath) => _leafFieldName(fieldPath);

  String enumNameFor({
    required String fieldName,
    required String resourcePascal,
  }) {
    return '$resourcePascal${snakeToPascal(_leafFieldName(fieldName))}';
  }

  static String _leafFieldName(String fieldPath) {
    final dot = fieldPath.lastIndexOf('.');
    return dot < 0 ? fieldPath : fieldPath.substring(dot + 1);
  }
}
