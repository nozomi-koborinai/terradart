import 'dart:io';

/// Returns the sorted directory names under [examplesDir] ending in
/// `_quickstart`.
List<String> quickstartSlugs({String examplesDir = 'examples'}) {
  return Directory(examplesDir)
      .listSync()
      .whereType<Directory>()
      .map((d) => d.path.split(Platform.pathSeparator).last)
      .where((name) => name.endsWith('_quickstart'))
      .toList()
    ..sort();
}
