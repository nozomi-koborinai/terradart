import 'dart:convert';
import 'dart:io';

import 'package:args/command_runner.dart';
import 'package:path/path.dart' as p;
import 'package:terradart_codegen/src/cli/lint_override_command.dart';
import 'package:terradart_codegen/src/codegen/dropped_inputs.dart';
import 'package:test/test.dart';

import 'record_dropped_inputs.dart';
import 'wrap_lanes.dart';

const _overrides =
    'packages/terradart_codegen/lib/src/codegen/wrapper_overrides';

void main() {
  test('the committed ledger is in the form a regenerate writes', () {
    expect(
      renderDroppedInputDebt(loadLintDebtLedger(droppedInputDebtPath)),
      File(droppedInputDebtPath).readAsStringSync(),
    );
  });

  group('a schema bump', () {
    late Directory root;
    late List<WrapLane> lanes;
    late File ledger;

    File file(String path) => File(p.join(root.path, path));

    void schema(String version, Map<String, List<String>> resources) {
      file('fixtures/a/provider_version.txt').writeAsStringSync('$version\n');
      file('fixtures/a/schema.json').writeAsStringSync(
        jsonEncode({
          'provider_schemas': {
            'registry.terraform.io/example/a': {
              'resource_schemas': {
                for (final MapEntry(:key, :value) in resources.entries)
                  key: {
                    'version': 0,
                    'block': {
                      'attributes': {
                        for (final name in value)
                          name: {'type': 'string', 'optional': true},
                      },
                    },
                  },
              },
            },
          },
        }),
      );
    }

    Future<int?> lint() {
      final args = WrapGate.lint.args(lanes.first);
      return (CommandRunner<int>(
        'terradart',
        '',
      )..addCommand(LintOverrideCommand())).run([
        for (final arg in args)
          arg == args.first || arg.startsWith('--')
              ? arg
              : p.normalize(p.join(root.path, codegenDir, arg)),
      ]);
    }

    List<String> record() => recordDroppedInputs(lanes.first, lanes, root.path);

    setUp(() {
      root = Directory.systemTemp.createTempSync('record_dropped_inputs_');
      ledger = file(droppedInputDebtPath);
      for (final path in [
        'tool',
        'fixtures/a',
        'packages/a/lib/src',
        '$_overrides/a/yaml',
        '$_overrides/b/yaml',
      ]) {
        Directory(p.join(root.path, path)).createSync(recursive: true);
      }
      file(
        '$_overrides/a/yaml/a_one.yaml',
      ).writeAsStringSync('outputDir: x\nparamOrder: [name]\n');
      file(
        '$_overrides/b/yaml/data_b_two.yaml',
      ).writeAsStringSync('kind: data_source\noutputDir: data\n');
      lanes = parseWrapLanes('''
providers:
  a:
    source: example/a
    schemaDir: fixtures/a
    outputPackage: packages/a
    overridesRoot: $_overrides/a/yaml
    barrelsManifest: barrels_a.yaml
    migrateManifest: manifest/a.g.dart
  b:
    source: example/b
    schemaDir: fixtures/b
    outputPackage: packages/b
    overridesRoot: $_overrides/b/yaml
    barrelsManifest: barrels_b.yaml
    migrateManifest: manifest/b.g.dart
''');
      schema('1.0.0', {
        'a_one': ['name'],
      });
    });
    tearDown(() => root.deleteSync(recursive: true));

    test(
      'that adds an input records it, so the lint of its PR passes',
      () async {
        ledger.writeAsStringSync(
          renderDroppedInputDebt({
            'a_one.legacy': 'deprecated by the provider',
            'b_two.mode':
                '$droppedInputDebtPrefix not exposed at example/b 3.0.0',
          }),
        );
        schema('1.1.0', {
          'a_one': ['name', 'legacy', 'mode'],
        });
        expect(await lint(), 65);

        expect(record(), ['+a_one.mode']);
        expect(await lint(), 0);
        expect(loadLintDebtLedger(ledger.path), {
          'a_one.legacy': 'deprecated by the provider',
          'a_one.mode':
              '$droppedInputDebtPrefix not exposed at example/a 1.1.0',
          'b_two.mode':
              '$droppedInputDebtPrefix not exposed at example/b 3.0.0',
        });
        expect(ledgerOwnershipFailures(lanes, root.path), isEmpty);
      },
    );

    test('that adds none leaves the ledger alone', () async {
      const text = '# not the header\nb_two.mode: kept out\n';
      ledger.writeAsStringSync(text);
      expect(record(), isEmpty);
      expect(ledger.readAsStringSync(), text);
      expect(await lint(), 0);
    });

    test('that removes a recorded input deletes its line', () async {
      ledger.writeAsStringSync('a_one.mode: kept out\n');
      expect(await lint(), 65);
      expect(record(), ['-a_one.mode']);
      expect(await lint(), 0);
    });

    test('that removes a type deletes the lines its override leaves', () {
      ledger.writeAsStringSync(
        'a_gone.mode: kept out\n'
        'data.a_gone.mode: kept out\n'
        'b_two.mode: kept out\n',
      );
      expect(ledgerOwnershipFailures(lanes, root.path), [
        '$droppedInputDebtPath: a_gone names no override in any lane',
        '$droppedInputDebtPath: data.a_gone names no override in any lane',
      ]);
      expect(record(), ['-a_gone.mode', '-data.a_gone.mode']);
      expect(ledgerOwnershipFailures(lanes, root.path), isEmpty);
    });
  });
}
