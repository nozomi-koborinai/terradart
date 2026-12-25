import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:test/test.dart';

const _script = 'tool/maintainer_tests_needed.sh';
const _codegen = 'packages/terradart_codegen';

String _outputOf(String executable, List<String> args, {String? inDir}) {
  final result = Process.runSync(executable, args, workingDirectory: inDir);
  expect(result.exitCode, 0, reason: '$executable $args\n${result.stderr}');
  return (result.stdout as String).trim();
}

/// The workspace files [path] reaches through imports, exports and parts,
/// itself included.
void _collectImports(String path, Set<String> files) {
  if (!files.add(path)) return;
  final directive = RegExp(
    r"^(?:import|export|part)\s+'([^']+)'",
    multiLine: true,
  );
  for (final match in directive.allMatches(File(path).readAsStringSync())) {
    final uri = Uri.parse(match[1]!);
    if (!uri.hasScheme) {
      _collectImports(p.posix.normalize('${p.dirname(path)}/$uri'), files);
    } else if (uri.path.startsWith('terradart_')) {
      final [package, ...rest] = uri.pathSegments;
      _collectImports('packages/$package/lib/${rest.join('/')}', files);
    }
  }
}

void main() {
  test('the list has every file the codegen e2e tests import', () {
    final files = <String>{};
    for (final file in Directory('$_codegen/test').listSync(recursive: true)) {
      if (file is! File || !file.path.endsWith('_test.dart')) continue;
      if (file.readAsStringSync().contains("@Tags(['e2e'])")) {
        _collectImports(file.path, files);
      }
    }
    expect(files, contains('$_codegen/lib/src/cli/wrap_init_command.dart'));
    final listed = _outputOf('bash', [_script, '--list']).split('\n').toSet();
    expect(files.difference(listed), isEmpty);
  });

  group('the reason', () {
    const watched = '$_codegen/lib/src/cli/wrap_init_command.dart';
    const other = '$_codegen/lib/src/codegen/wrapper_overrides/yaml/a.yaml';
    late String repo;

    void git(List<String> args) => _outputOf('git', [
      '-c',
      'user.name=test',
      '-c',
      'user.email=test@example.com',
      ...args,
    ], inDir: repo);
    void write(String path, String text) => File('$repo/$path')
      ..createSync(recursive: true)
      ..writeAsStringSync(text);
    String reason() => _outputOf('bash', ['$repo/$_script']);

    setUp(() {
      final dir = Directory.systemTemp.createTempSync('maintainer-tests');
      addTearDown(() => dir.deleteSync(recursive: true));
      repo = dir.path;
      git(['init', '-q', '-b', 'work']);
      write(_script, File(_script).readAsStringSync());
      write(watched, '1');
      write(other, '1');
      git(['add', '-A']);
      git(['commit', '-qm', 'base']);
      git(['update-ref', 'refs/remotes/origin/main', 'HEAD']);
    });

    test('is empty when no path the tests need changed', () {
      expect(reason(), isEmpty);
      write(other, '2');
      git(['commit', '-qam', 'override']);
      write('$_codegen/test/fixtures/wrap/source/schema.json', 'new');
      expect(reason(), isEmpty);
    });

    test('names a committed change', () {
      write(watched, '2');
      git(['commit', '-qam', 'change']);
      expect(reason(), 'changed since origin/main: $watched');
    });

    test('names an uncommitted change and counts the rest', () {
      write(watched, '2');
      git(['add', '-A']);
      write('$_codegen/test/fixtures/schema.json', 'new');
      expect(reason(), 'changed since origin/main: $watched and 1 more');
    });

    test('names a file moved away from where the tests need it', () {
      git(['mv', watched, 'moved.dart']);
      expect(reason(), 'changed since origin/main: $watched');
    });

    /// Runs `agent_verify.sh` with every command it calls stubbed to print
    /// itself.
    String verify([String flag = '']) {
      for (final path in ['tool/agent_verify.sh', _script]) {
        write(path, File(path).readAsStringSync());
        _outputOf('chmod', ['+x', '$repo/$path']);
      }
      for (final stub in ['format_check.sh', 'check_cookbook.sh', 'dart']) {
        write('tool/$stub', '#!/bin/sh\necho "\$(basename "\$0") \$*"\n');
        _outputOf('chmod', ['+x', '$repo/tool/$stub']);
      }
      return _outputOf('bash', [
        '-c',
        'PATH="$repo/tool:\$PATH" "$repo/tool/agent_verify.sh" $flag',
      ]);
    }

    test('makes agent_verify.sh add the tests, except under --quick', () {
      const wrapInit = 'dart test --run-skipped -t e2e --name wrap-init';
      const wrapPromote = 'dart test --run-skipped -t e2e --name wrap-promote';

      expect(verify(), isNot(contains('e2e')));
      write(watched, '2');
      expect(
        verify(),
        allOf(
          contains('ADDED (changed since origin/main: $watched)'),
          contains(wrapInit),
          contains(wrapPromote),
        ),
      );
      expect(verify('--quick'), isNot(contains('e2e')));
      expect(verify('--quick --maintainer'), contains(wrapInit));
    });

    test('agent_verify.sh checks MIGRATING.md before the package tests', () {
      expect(
        verify().split('\n').where((l) => l.startsWith('dart ')),
        containsAllInOrder([
          startsWith('dart tool/check_migrating_entries.dart'),
          'dart test --reporter=expanded',
        ]),
        reason:
            'a missing entry must show up before the slow steps: keep the '
            'check above them in tool/agent_verify.sh',
      );
    });

    test('is given when origin/main is unknown', () {
      git(['update-ref', '-d', 'refs/remotes/origin/main']);
      expect(reason(), contains('the changed paths are unknown'));
    });
  });
}
