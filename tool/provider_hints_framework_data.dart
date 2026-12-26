import 'dart:io';

import 'package:path/path.dart' as p;

import 'extract_provider_hints.dart';

/// Each `*data_source.go` of [dir] names a type. Its schema is in the
/// `*data_source_schema.go` beside it, or in the same file.
List<({File schema, File typeName})> dataSourceSources(Directory dir) {
  final files =
      dir
          .listSync()
          .whereType<File>()
          .where((f) => f.path.endsWith('data_source.go'))
          .toList()
        ..sort((a, b) => a.path.compareTo(b.path));
  return [
    for (final file in files)
      if (File('${p.withoutExtension(file.path)}_schema.go') case final schema)
        (schema: schema.existsSync() ? schema : file, typeName: file),
  ];
}

typedef HintGroups = ({
  List<List<List<String>>> exactlyOne,
  List<List<List<String>>> atMostOne,
});

/// The groups of [scan] with each of [branches] an exactly-one group, also
/// where a validator only makes the two conflict.
HintGroups withScopeBranches(
  FrameworkSchemaScan scan,
  List<List<List<String>>> branches,
) {
  String key(List<List<String>> group) =>
      ([for (final m in group) m.join('.')]..sort()).join(',');
  final keys = branches.map(key).toSet();
  return (
    exactlyOne: [
      for (final g in scan.groups)
        if (!keys.contains(key(g))) g,
      ...branches,
    ],
    atMostOne: [
      for (final g in scan.atMostOne)
        if (!keys.contains(key(g))) g,
    ],
  );
}
