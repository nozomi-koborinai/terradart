import 'dart:convert';
import 'dart:io';

import 'package:analyzer/dart/analysis/utilities.dart';
import 'package:path/path.dart' as p;
import 'package:test/test.dart';

import 'dart_exports.dart';

void main() {
  test(
    'declaredPublicNames collects all public top-level declaration kinds',
    () {
      final unit = parseString(
        content: '''
class PubClass {}
class _PrivClass {}
mixin PubMixin {}
enum PubEnum { a }
extension type const PubExtType._(String _) {}
extension PubExt on String {}
extension on int {}
class PubAlias = Object with PubMixin;
typedef PubGeneric = Map<String, int>;
typedef PubFn = void Function();
void pubFunc() {}
void _privFunc() {}
const pubVar = 1, _privVar = 2, pubVar2 = 3;
''',
      ).unit;

      expect(declaredPublicNames(unit), {
        'PubClass',
        'PubMixin',
        'PubEnum',
        'PubExtType',
        'PubExt',
        'PubAlias',
        'PubGeneric',
        'PubFn',
        'pubFunc',
        'pubVar',
        'pubVar2',
      });
    },
  );

  group('exportNamespace and exportedNames', () {
    late Directory tmp;

    setUp(() {
      tmp = Directory.systemTemp.createTempSync('dart_exports_test_');
    });

    tearDown(() {
      tmp.deleteSync(recursive: true);
    });

    String write(String rel, String content) {
      final file = File(p.join(tmp.path, rel))
        ..createSync(recursive: true)
        ..writeAsStringSync(content);
      return p.normalize(p.absolute(file.path));
    }

    test('walks parts, show/hide combinators, cycles, and own overrides', () {
      final a = write('pkg/lib/src/a.dart', '''
class A {}
class B {}
class C {}
class Shadowed {}
''');
      final part = write('pkg/lib/src/part_file.dart', '''
part of '../barrel.dart';
class FromPart {}
''');
      final cycle = write('pkg/lib/src/cycle.dart', '''
export '../barrel.dart';
class FromCycle {}
''');
      final barrel = write('pkg/lib/barrel.dart', '''
export 'dart:core';
export 'package:external/external.dart';
export 'src/a.dart' show A, B, Shadowed hide B;
export 'src/a.dart' show B, C show C;
export 'src/cycle.dart';
part 'src/part_file.dart';

class Shadowed {}
''');

      final ns = exportNamespace(barrel);
      expect(ns, {
        'A': a,
        'C': a,
        'FromCycle': cycle,
        'FromPart': part,
        'Shadowed': barrel,
      });
      expect(exportedNames(barrel), {
        'A',
        'C',
        'FromCycle',
        'FromPart',
        'Shadowed',
      });
    });

    test(
      'entrypointNamespaces resolves package: exports via package_config.json',
      () {
        final depSrc = write('dep/lib/src/core.dart', 'class DepType {}\n');
        write('dep/lib/dep.dart', "export 'src/core.dart' show DepType;\n");
        final appLib = write('app/lib/app.dart', '''
export 'package:dep/dep.dart';
class AppType {}
''');
        write('app/lib/src/internal.dart', 'class InternalOnly {}\n');
        write(
          '.dart_tool/package_config.json',
          jsonEncode({
            'configVersion': 2,
            'packages': [
              {
                'name': 'dep',
                'rootUri': Uri.directory(p.join(tmp.path, 'dep')).toString(),
                'packageUri': 'lib/',
              },
            ],
          }),
        );

        final namespaces = entrypointNamespaces(tmp.path, [
          p.join(tmp.path, 'app'),
        ]);
        expect(namespaces, {
          appLib: {'DepType': depSrc, 'AppType': appLib},
        });
      },
    );
  });
}
