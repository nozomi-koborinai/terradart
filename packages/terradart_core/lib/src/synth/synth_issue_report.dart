import 'dart:convert';
import 'dart:io';

import 'synth_issue.dart';

/// The environment variable the `terradart` command sets to the file that
/// takes the issues of a Stack that cannot be written.
const synthIssuesVariable = 'TERRADART_SYNTH_ISSUES';

/// Writes the issues of [failure] where the `terradart` command reads them;
/// does nothing outside that command.
Future<void> reportSynthIssues(
  SynthException failure, {
  String? environment,
}) async {
  final path = Platform.environment[synthIssuesVariable];
  if (path == null || path.isEmpty) return;
  final file = File(path);
  try {
    await file.parent.create(recursive: true);
    await file.writeAsString(
      jsonEncode({
        'version': 1,
        'issues': [
          for (final issue in failure.issues)
            {
              'stack': failure.stack,
              'env': ?environment,
              ...encodeSynthIssue(issue),
            },
        ],
      }),
    );
  } on FileSystemException {
    // The SynthException itself is what the caller has to see.
  }
}
