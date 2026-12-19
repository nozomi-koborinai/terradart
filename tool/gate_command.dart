import 'dart:io';

import 'package:path/path.dart' as p;

import 'sandbox_pub.dart' show ProcessRunner;
import 'validate_engine.dart' show kPluginCacheEnv;

/// Runs [command] in [cwd] with [environment] (defaulting to [kPluginCacheEnv])
/// and appends a formatted diagnostic to [errors] when it exits non-zero.
Future<bool> runGateCommand(
  List<String> command,
  Directory cwd,
  List<String> errors, {
  Map<String, String>? environment = kPluginCacheEnv,
  ProcessRunner? runProcess,
}) async {
  final r = runProcess != null
      ? await runProcess(
          command.first,
          command.sublist(1),
          workingDirectory: cwd.path,
          environment: environment,
        )
      : await Process.run(
          command.first,
          command.sublist(1),
          workingDirectory: cwd.path,
          environment: environment,
        );
  if (r.exitCode == 0) return true;
  errors.add(
    '${p.basename(cwd.path)}: ${command.join(' ')} exited ${r.exitCode}:\n'
    '${r.stdout}${r.stderr}',
  );
  return false;
}
