import 'dart:convert';
import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:terradart_cli/src/cli.dart';
import 'package:terradart_cli/src/workflow.dart';
import 'package:test/test.dart';

import 'init_support.dart';

void main() {
  test('--json carries the issues terradart_core finds', () async {
    final root = Directory.systemTemp.createTempSync('terradart_issues_');
    addTearDown(() => root.deleteSync(recursive: true));
    void write(String rel, String text) => File(p.join(root.path, rel))
      ..createSync(recursive: true)
      ..writeAsStringSync(text);
    write('pubspec.yaml', '''
name: issues_app
publish_to: none
environment:
  sdk: ^3.12.0
dependencies:
  terradart_core: any
  terradart_time: any
''');
    overrideWorkspacePackages(root.path);
    write('bin/infra.dart', r'''
import 'package:terradart_core/terradart_core.dart';
import 'package:terradart_time/terradart_time.dart';

enum Env { dev, prd }

final class AppStack extends Stack {
  AppStack(Env env) : super(providers: const [TimeProvider()]) {
    if (env == Env.prd) {
      final lost = TimeSleep(
        'lost',
        createDuration: .duration(const Duration(seconds: 1)),
      );
      addOutput('lost_id', lost.id);
      addOutput('missing', .variable('nope'));
    }
  }
}

Future<void> main(List<String> args) =>
    runEnvironments(args, Env.values, AppStack.new);
''');

    final out = StringBuffer();
    final err = StringBuffer();
    final code = await runTerradartWith(
      ['synth', '--json'],
      workingDirectory: root.path,
      console: Console(out: out.writeln, err: err.writeln),
    );
    expect(code, 10, reason: '$err');
    final json = jsonDecode('$out') as Map<String, Object?>;
    expect(json['error'], {
      'code': 'synth_failed',
      'message': startsWith('synth failed: bin/infra.dart exited'),
      'issues': [
        {
          'stack': 'AppStack',
          'env': 'prd',
          'code': 'undeclared_variable',
          'address': 'output.missing',
          'message': contains("variable<T>('nope')"),
          'name': 'nope',
        },
        {
          'stack': 'AppStack',
          'env': 'prd',
          'code': 'unregistered_reference',
          'address': 'output.lost_id',
          'message': contains('Pass it to add(...)'),
          'target': 'time_sleep.lost',
        },
      ],
    });
  }, timeout: const Timeout(Duration(minutes: 3)));
}
