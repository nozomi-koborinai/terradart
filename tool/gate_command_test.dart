import 'dart:io';

import 'package:test/test.dart';

import 'gate_command.dart';
import 'validate_engine.dart' show kPluginCacheEnv;

void main() {
  test('returns true on zero exit and defaults to kPluginCacheEnv', () async {
    final calls = <(String, List<String>, String?, Map<String, String>?)>[];
    final errors = <String>[];

    final ok = await runGateCommand(
      const ['terraform', 'init', '-input=false', '-no-color'],
      Directory('/tmp/example_dir'),
      errors,
      runProcess:
          (executable, arguments, {workingDirectory, environment}) async {
            calls.add((executable, arguments, workingDirectory, environment));
            return ProcessResult(1, 0, 'initialized', '');
          },
    );

    expect(ok, isTrue);
    expect(errors, isEmpty);
    expect(calls, hasLength(1));
    expect(calls.single.$1, 'terraform');
    expect(calls.single.$2, ['init', '-input=false', '-no-color']);
    expect(calls.single.$3, '/tmp/example_dir');
    expect(calls.single.$4, kPluginCacheEnv);
  });

  test('returns false and records formatted output on non-zero exit', () async {
    final errors = <String>[];

    final ok = await runGateCommand(
      const ['terraform', 'validate', '-no-color'],
      Directory('/tmp/tf-out'),
      errors,
      runProcess:
          (executable, arguments, {workingDirectory, environment}) async =>
              ProcessResult(2, 1, 'stdout line\n', 'stderr line\n'),
    );

    expect(ok, isFalse);
    expect(errors, [
      'tf-out: terraform validate -no-color exited 1:\n'
          'stdout line\nstderr line\n',
    ]);
  });

  test('forwards an explicit environment override', () async {
    Map<String, String>? seenEnv;
    final errors = <String>[];

    final ok = await runGateCommand(
      const ['dart', 'analyze'],
      Directory('/tmp/pkg'),
      errors,
      environment: const {'CUSTOM': '1'},
      runProcess:
          (executable, arguments, {workingDirectory, environment}) async {
            seenEnv = environment;
            return ProcessResult(3, 0, '', '');
          },
    );

    expect(ok, isTrue);
    expect(seenEnv, const {'CUSTOM': '1'});
  });
}
