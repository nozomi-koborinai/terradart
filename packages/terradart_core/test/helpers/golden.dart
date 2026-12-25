import 'dart:convert';
import 'dart:io';

import 'package:test/test.dart';

/// Set by `dart tool/refresh_goldens.dart`, which runs every test file that
/// imports this library: a golden is written before it is compared.
final bool updateGoldens = Platform.environment['UPDATE_GOLDENS'] == '1';

const goldenHint =
    'refresh with `dart tool/refresh_goldens.dart`, never by hand';

/// Compares [actual] with the golden file at [path].
void expectGolden(String actual, String path) {
  final golden = File(path);
  if (updateGoldens) {
    golden
      ..parent.createSync(recursive: true)
      ..writeAsStringSync(actual);
  }
  expect(
    actual.replaceAll('\r\n', '\n'),
    golden.readAsStringSync().replaceAll('\r\n', '\n'),
    reason: '$path: $goldenHint',
  );
}

/// Compares the JSON value [actual] with the golden file at [path].
void expectJsonGolden(Object? actual, String path) {
  final golden = File(path);
  if (updateGoldens) {
    golden
      ..parent.createSync(recursive: true)
      ..writeAsStringSync(
        '${const JsonEncoder.withIndent('  ').convert(actual)}\n',
      );
  }
  expect(
    actual,
    jsonDecode(golden.readAsStringSync()),
    reason: '$path: $goldenHint',
  );
}
