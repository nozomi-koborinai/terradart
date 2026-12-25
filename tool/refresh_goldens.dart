/// Rewrites every golden file from what the code emits now.
///
///   dart tool/refresh_goldens.dart
///
/// A golden is refreshed by the test that compares it: this runs, with
/// `UPDATE_GOLDENS=1`, each test file that imports
/// `packages/terradart_core/test/helpers/golden.dart`. Read the diff it leaves
/// before committing.
library;

import 'dart:io';

import 'package:path/path.dart' as p;

final _importsGolden = RegExp(
  r'''^import '[^']*terradart_core/test/helpers/golden\.dart';''',
  multiLine: true,
);

Iterable<Directory> _packages(String repoRoot) =>
    Directory(p.join(repoRoot, 'packages')).listSync().whereType<Directory>();

/// The golden test files of each package directory, relative to it.
Map<String, List<String>> goldenTests(String repoRoot) {
  final out = <String, List<String>>{};
  for (final package in _packages(repoRoot)) {
    final test = Directory(p.join(package.path, 'test'));
    if (!test.existsSync()) continue;
    final files = [
      for (final f in test.listSync(recursive: true).whereType<File>())
        if (f.path.endsWith('_test.dart') &&
            _importsGolden.hasMatch(f.readAsStringSync()))
          p.relative(f.path, from: package.path),
    ]..sort();
    if (files.isNotEmpty) {
      out[p.relative(package.path, from: repoRoot)] = files;
    }
  }
  return out;
}

Map<String, ({String text, DateTime modified})> _goldens(String repoRoot) => {
  for (final package in _packages(repoRoot))
    for (final dir in const [
      'test/golden',
      'test/fixtures/wrap/expected_output',
    ])
      if (Directory(p.join(package.path, dir)) case final root
          when root.existsSync())
        for (final f in root.listSync(recursive: true).whereType<File>())
          if (f.path.endsWith('.golden') || f.path.endsWith('.tf.json'))
            p.relative(f.path, from: repoRoot): (
              text: f.readAsStringSync(),
              modified: f.lastModifiedSync(),
            ),
};

Future<void> main() async {
  final repoRoot = p.normalize(
    p.join(p.dirname(Platform.script.toFilePath()), '..'),
  );
  final before = _goldens(repoRoot);
  final failed = <String>[];
  for (final MapEntry(key: package, value: files) in goldenTests(
    repoRoot,
  ).entries) {
    print('>> $package: ${files.join(' ')}');
    final process = await Process.start(
      Platform.resolvedExecutable,
      ['test', ...files],
      workingDirectory: p.join(repoRoot, package),
      environment: const {'UPDATE_GOLDENS': '1'},
      mode: ProcessStartMode.inheritStdio,
    );
    if (await process.exitCode != 0) failed.add(package);
  }

  final after = _goldens(repoRoot);
  final changed = [
    for (final path in {...before.keys, ...after.keys}.toList()..sort())
      if (before[path]?.text != after[path]?.text) path,
  ];
  for (final path in changed) {
    print('refresh_goldens: changed $path');
  }
  final unwritten = [
    for (final MapEntry(key: path, value: golden) in after.entries)
      if (golden.modified == before[path]?.modified) path,
  ]..sort();
  for (final path in unwritten) {
    print('refresh_goldens: no test compares $path; delete it or test it');
  }
  if (failed.isNotEmpty || unwritten.isNotEmpty) {
    print(
      'refresh_goldens: FAILED '
      '${[...failed, if (unwritten.isNotEmpty) 'unused goldens'].join(', ')}',
    );
    exit(1);
  }
  print(
    'refresh_goldens: OK '
    '(${after.length} goldens, ${changed.length} changed)',
  );
}
