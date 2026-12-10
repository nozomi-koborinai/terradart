import 'dart:io';

typedef ProcessRunner =
    Future<ProcessResult> Function(
      String executable,
      List<String> arguments, {
      String? workingDirectory,
      Map<String, String>? environment,
    });

/// Runs `dart pub get --offline` in [workingDirectory], falling back to online
/// `dart pub get` when the offline cache cannot satisfy the pubspec.
Future<ProcessResult> pubGetOfflineFirst(
  String workingDirectory, {
  Map<String, String>? environment,
  ProcessRunner? runProcess,
}) async {
  final run = runProcess ?? Process.run;
  final offline = await run(
    'dart',
    const ['pub', 'get', '--offline'],
    workingDirectory: workingDirectory,
    environment: environment,
  );
  if (offline.exitCode == 0) return offline;
  return run(
    'dart',
    const ['pub', 'get'],
    workingDirectory: workingDirectory,
    environment: environment,
  );
}
