import 'dart:io';

import 'package:test/test.dart';

import 'refresh_goldens.dart';

void main() {
  test('every test that compares a golden is one refresh_goldens runs', () {
    // Lints the headers of the committed goldens; compares nothing with them.
    const readsOnly = {
      'packages/terradart_codegen/test/codegen/emitter_hygiene_test.dart',
    };
    final namesGolden = RegExp(r"/golden\b|\.golden\b|'expected_output'");
    final comparing = {
      for (final package in Directory(
        'packages',
      ).listSync().whereType<Directory>())
        if (Directory('${package.path}/test') case final test
            when test.existsSync())
          for (final f in test.listSync(recursive: true).whereType<File>())
            if (f.path.endsWith('_test.dart') &&
                namesGolden.hasMatch(f.readAsStringSync()))
              f.path,
    }.difference(readsOnly);
    expect(
      {
        for (final MapEntry(key: package, value: files) in goldenTests(
          '.',
        ).entries)
          for (final f in files) '$package/$f',
      },
      comparing,
      reason:
          'compare a golden with expectGolden or expectJsonGolden '
          '(packages/terradart_core/test/helpers/golden.dart), so '
          'dart tool/refresh_goldens.dart can write it',
    );
  });
}
