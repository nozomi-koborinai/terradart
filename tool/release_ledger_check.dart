import 'dart:io';

import 'package:terradart_codegen/src/codegen/dropped_inputs.dart';
import 'package:terradart_codegen/src/codegen/sealed_name_debt.dart';
import 'package:yaml/yaml.dart';

import 'bump_new_factories.dart'
    show awaitingExampleToken, curationBacklogPath, exampleDebtPath;
import 'migrating_cells.dart' show publishedVersions;
import 'record_dropped_inputs.dart' show droppedInputDebtPath;
import 'reference_debt.dart' show awaitingReviewPrefix, referenceDebtPath;
import 'wrap_lanes.dart' show sealedNameDebtPath;

const publishWorkflowPath = '.github/workflows/publish.yml';

/// The packages the tag run publishes, in workflow order.
List<String> packagesPublishedBy(String workflow) => [
  for (final job in ((loadYaml(workflow) as YamlMap)['jobs'] as YamlMap).values)
    for (final step in ((job as YamlMap)['steps'] as YamlList? ?? const []))
      if ((step as YamlMap)['with'] case final YamlMap inputs)
        if (inputs['package'] case final String package) package,
];

List<String> sealedNameEntries(String source) => [
  for (final MapEntry(key: type, value: groups) in parseSealedNameDebt(
    source,
    path: sealedNameDebtPath,
  ).entries)
    for (final key in groups.keys) '$type [$key]',
]..sort();

Map<String, String> awaitingExampleLines(String source) =>
    _linesWith(awaitingExampleToken, source);

Map<String, String> awaitingDecisionLines(String source) =>
    _linesWith(droppedInputDebtPrefix, source);

Map<String, String> awaitingReviewLines(String source) =>
    _linesWith(awaitingReviewPrefix, source);

Map<String, String> _linesWith(String token, String source) => {
  for (final raw in source.split('\n'))
    if (raw.trim() case final line
        when line.isNotEmpty &&
            !line.startsWith('#') &&
            line.indexOf(':') > 0 &&
            line.contains(token))
      line.substring(0, line.indexOf(':')).trim(): line
          .substring(line.indexOf(':') + 1)
          .trim(),
};

// Parsed line-by-line rather than with loadYaml because older release tags hold unquoted ": " in notes.
Map<String, String> backlogEntries(String source) {
  final out = <String, String>{};
  String? current;
  final fields = <String, String>{};
  void flush() {
    if (current == null) return;
    out[current] =
        '(${fields['provider_version'] ?? '?'}, '
        'detected ${fields['detected_at'] ?? '?'})';
  }

  for (final line in source.split('\n')) {
    if (_backlogHead.firstMatch(line) case final m?) {
      flush();
      current = '${m[1]}: ${m[2]}';
      fields.clear();
    } else if (_backlogField.firstMatch(line) case final m?
        when current != null) {
      fields[m[1]!] = m[2]!;
    }
  }
  flush();
  return out;
}

final _backlogHead = RegExp(r'^\s*- (resource|data_source): (\S+)\s*$');
final _backlogField = RegExp(r'^\s+(detected_at|provider_version): (\S+)\s*$');

class ReleaseLedgerReport {
  ReleaseLedgerReport({
    required this.since,
    required this.sealed,
    required this.awaiting,
    required this.newAwaiting,
    required this.backlog,
    required this.newBacklog,
    required this.dropped,
    required this.newDropped,
    required this.references,
    required this.newReferences,
    required this.unpublished,
  });

  factory ReleaseLedgerReport.from({
    required String? since,
    required String sealedNameDebt,
    required String exampleDebt,
    required String curationBacklog,
    String? previousExampleDebt,
    String? previousCurationBacklog,
    String droppedInputDebt = '',
    String? previousDroppedInputDebt,
    String referenceDebt = '',
    String? previousReferenceDebt,
    List<String> unpublished = const [],
  }) {
    final awaiting = awaitingExampleLines(exampleDebt);
    final backlog = backlogEntries(curationBacklog);
    final oldAwaiting = previousExampleDebt == null
        ? const <String, String>{}
        : awaitingExampleLines(previousExampleDebt);
    final oldBacklog = previousCurationBacklog == null
        ? const <String, String>{}
        : backlogEntries(previousCurationBacklog);
    final dropped = awaitingDecisionLines(droppedInputDebt);
    final oldDropped = previousDroppedInputDebt == null
        ? null
        : awaitingDecisionLines(previousDroppedInputDebt);
    final references = awaitingReviewLines(referenceDebt);
    final oldReferences = previousReferenceDebt == null
        ? null
        : awaitingReviewLines(previousReferenceDebt);
    return ReleaseLedgerReport(
      since: since,
      sealed: sealedNameEntries(sealedNameDebt),
      awaiting: awaiting,
      newAwaiting: [
        for (final k in awaiting.keys)
          if (!oldAwaiting.containsKey(k)) k,
      ],
      backlog: backlog,
      newBacklog: [
        for (final k in backlog.keys)
          if (!oldBacklog.containsKey(k)) k,
      ],
      dropped: dropped,
      newDropped: oldDropped == null
          ? null
          : [
              for (final k in dropped.keys)
                if (!oldDropped.containsKey(k)) k,
            ],
      references: references,
      newReferences: oldReferences == null
          ? null
          : [
              for (final k in references.keys)
                if (!oldReferences.containsKey(k)) k,
            ],
      unpublished: unpublished,
    );
  }

  final String? since;
  final List<String> sealed;
  final Map<String, String> awaiting;
  final List<String> newAwaiting;
  final Map<String, String> backlog;
  final List<String> newBacklog;
  final Map<String, String> dropped;

  /// Null when [since] has no ledger to compare with, so that the release
  /// after the ledger was added does not list every input as new.
  final List<String>? newDropped;
  final Map<String, String> references;

  /// Null for the reason [newDropped] is.
  final List<String>? newReferences;

  /// Packages [publishWorkflowPath] ships that pub.dev has no version of.
  final List<String> unpublished;

  bool get blocked => sealed.isNotEmpty || unpublished.isNotEmpty;

  String render() {
    final ref = since ?? 'the first release (no previous v* tag)';
    final buf = StringBuffer()
      ..writeln('## Release ledger check (since $ref)')
      ..writeln();
    if (unpublished.isEmpty) {
      buf.writeln('- `$publishWorkflowPath`: every package is on pub.dev.');
    } else {
      buf.writeln(
        '- **Not on pub.dev yet — blocks the release:** '
        '${unpublished.join(', ')}. The tag run publishes through OIDC, which '
        'cannot create a package: publish each by hand first (RELEASE.md).',
      );
    }
    if (sealed.isEmpty) {
      buf.writeln('- `$sealedNameDebtPath`: empty — no temporary `Or` names.');
    } else {
      buf.writeln(
        '- `$sealedNameDebtPath`: **${sealed.length} temporary `Or` '
        'name(s) — blocks the release.** Name each group with a '
        '`sealedNames` entry in its override and re-run `terradart wrap`:',
      );
      for (final e in sealed) {
        buf.writeln('  - $e');
      }
    }
    _section(
      buf,
      '`$exampleDebtPath` `$awaitingExampleToken` lines',
      awaiting,
      newAwaiting,
      separator: ': ',
    );
    _section(buf, '`$curationBacklogPath` entries', backlog, newBacklog);
    _section(
      buf,
      '`$droppedInputDebtPath` `$droppedInputDebtPrefix` lines',
      dropped,
      newDropped,
      separator: ': ',
    );
    _section(
      buf,
      '`$referenceDebtPath` `$awaitingReviewPrefix` lines',
      references,
      newReferences,
      separator: ': ',
    );
    buf
      ..writeln()
      ..writeln(
        'Pay the example, backlog, dropped-input and reference entries down '
        'before tagging, or accept them by keeping this report in the release PR '
        'body.',
      );
    return buf.toString();
  }

  void _section(
    StringBuffer buf,
    String title,
    Map<String, String> all,
    List<String>? added, {
    String separator = ' ',
  }) {
    if (added == null) {
      buf.writeln('- $title: ${all.length} (no ledger at ${since ?? 'start'})');
      return;
    }
    buf.writeln(
      '- $title: ${all.length} (${added.length} new since '
      '${since ?? 'the start'})${added.isEmpty ? '' : ':'}',
    );
    for (final k in added) {
      buf.writeln('  - $k$separator${all[k]}');
    }
  }
}

String? latestReleaseTag() {
  final r = Process.runSync('git', [
    'describe',
    '--tags',
    '--abbrev=0',
    '--match',
    'v[0-9]*',
  ]);
  final tag = '${r.stdout}'.trim();
  return r.exitCode == 0 && tag.isNotEmpty ? tag : null;
}

String? showAt(String? ref, String path) {
  if (ref == null) return null;
  final r = Process.runSync('git', ['show', '$ref:$path']);
  return r.exitCode == 0 ? '${r.stdout}' : null;
}

Future<void> main(List<String> args) async {
  String? since;
  for (var i = 0; i < args.length; i++) {
    switch (args[i]) {
      case '--since' when i + 1 < args.length:
        since = args[++i];
      case '-h' || '--help':
        print('usage: dart tool/release_ledger_check.dart [--since <git-ref>]');
        return;
      default:
        stderr.writeln('unknown argument: ${args[i]}');
        exit(64);
    }
  }
  since ??= latestReleaseTag();
  if (since != null &&
      Process.runSync('git', [
            'rev-parse',
            '--verify',
            '--quiet',
            since,
          ]).exitCode !=
          0) {
    stderr.writeln('error: --since $since is not a git ref');
    exit(64);
  }

  final published = await publishedVersions(
    packagesPublishedBy(File(publishWorkflowPath).readAsStringSync()),
  );
  final report = ReleaseLedgerReport.from(
    since: since,
    sealedNameDebt: File(sealedNameDebtPath).readAsStringSync(),
    exampleDebt: File(exampleDebtPath).readAsStringSync(),
    curationBacklog: File(curationBacklogPath).readAsStringSync(),
    previousExampleDebt: showAt(since, exampleDebtPath),
    previousCurationBacklog: showAt(since, curationBacklogPath),
    droppedInputDebt: File(droppedInputDebtPath).readAsStringSync(),
    previousDroppedInputDebt: showAt(since, droppedInputDebtPath),
    referenceDebt: File(referenceDebtPath).readAsStringSync(),
    previousReferenceDebt: showAt(since, referenceDebtPath),
    unpublished: [
      for (final MapEntry(key: package, value: versions) in published.entries)
        if (versions.isEmpty) package,
    ],
  );
  print(report.render());
  if (report.blocked) exit(1);
}
