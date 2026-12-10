import 'dart:io';

import 'package:test/test.dart';

import 'sandbox_pub.dart';

void main() {
  test(
    'returns offline result without online fallback when offline succeeds',
    () async {
      final calls = <(String, List<String>, String?, Map<String, String>?)>[];
      final result = await pubGetOfflineFirst(
        '/tmp/pkg',
        environment: const {'FOO': 'bar'},
        runProcess:
            (executable, arguments, {workingDirectory, environment}) async {
              calls.add((executable, arguments, workingDirectory, environment));
              return ProcessResult(1, 0, 'offline ok', '');
            },
      );

      expect(result.exitCode, 0);
      expect(result.stdout, 'offline ok');
      expect(calls, hasLength(1));
      expect(calls.single.$1, 'dart');
      expect(calls.single.$2, ['pub', 'get', '--offline']);
      expect(calls.single.$3, '/tmp/pkg');
      expect(calls.single.$4, {'FOO': 'bar'});
    },
  );

  test('falls back to online dart pub get when offline fails', () async {
    final calls = <List<String>>[];
    final result = await pubGetOfflineFirst(
      '/tmp/pkg',
      runProcess:
          (executable, arguments, {workingDirectory, environment}) async {
            calls.add([executable, ...arguments]);
            if (arguments.contains('--offline')) {
              return ProcessResult(1, 69, '', 'cache miss');
            }
            return ProcessResult(2, 0, 'online ok', '');
          },
    );

    expect(result.exitCode, 0);
    expect(result.stdout, 'online ok');
    expect(calls, [
      ['dart', 'pub', 'get', '--offline'],
      ['dart', 'pub', 'get'],
    ]);
  });

  test(
    'returns the online failure when both offline and online fail',
    () async {
      final result = await pubGetOfflineFirst(
        '/tmp/pkg',
        runProcess:
            (executable, arguments, {workingDirectory, environment}) async {
              if (arguments.contains('--offline')) {
                return ProcessResult(1, 69, '', 'offline err');
              }
              return ProcessResult(2, 65, '', 'online err');
            },
      );

      expect(result.exitCode, 65);
      expect(result.stderr, 'online err');
    },
  );
}
