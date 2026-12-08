import 'dart:io';

import 'package:test/test.dart';

import 'quickstart_slugs.dart';

void main() {
  test('returns sorted *_quickstart directory names only', () {
    final temp = Directory.systemTemp.createTempSync('quickstart_slugs_test_');
    addTearDown(() => temp.deleteSync(recursive: true));

    Directory('${temp.path}/pubsub_quickstart').createSync();
    Directory('${temp.path}/aws_lambda_quickstart').createSync();
    Directory('${temp.path}/other_example').createSync();
    File('${temp.path}/stray_quickstart').writeAsStringSync('');

    expect(quickstartSlugs(examplesDir: temp.path), [
      'aws_lambda_quickstart',
      'pubsub_quickstart',
    ]);
  });
}
