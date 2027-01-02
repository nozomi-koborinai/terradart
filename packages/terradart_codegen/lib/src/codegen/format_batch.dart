import 'dart:io';
import 'dart:isolate';

import 'package:dart_style/dart_style.dart';
import 'package:pub_semver/pub_semver.dart';

/// Formats every one of [sources] as [formatter] would, spread over
/// [workers] isolates, and returns the results in the order of [sources].
///
/// A source that does not parse throws its [FormatterException]; of several,
/// the first in [sources] does.
Future<List<String>> formatAll(
  DartFormatter formatter,
  List<String> sources, {
  int? workers,
}) async {
  final count = workers ?? Platform.numberOfProcessors;
  if (count <= 1 || sources.length <= 1) {
    return [for (final s in sources) formatter.format(s)];
  }
  final shares = _shares(
    sources,
    count < sources.length ? count : sources.length,
  );
  final version = formatter.languageVersion.toString();
  final remote = [
    for (final share in shares.skip(1))
      _formatElsewhere(version, [for (final i in share) sources[i]]),
  ];
  final out = List<String?>.filled(sources.length, null);
  for (final i in shares.first) {
    out[i] = _tryFormat(formatter, sources[i]);
  }
  final results = await Future.wait(remote);
  for (var w = 0; w < results.length; w++) {
    final share = shares[w + 1];
    for (var k = 0; k < share.length; k++) {
      out[share[k]] = results[w][k];
    }
  }
  return [
    for (var i = 0; i < sources.length; i++)
      out[i] ?? formatter.format(sources[i]),
  ];
}

/// Indices of [sources] in [count] shares of about equal total length.
List<List<int>> _shares(List<String> sources, int count) {
  final order = [for (var i = 0; i < sources.length; i++) i]
    ..sort((a, b) => sources[b].length - sources[a].length);
  final shares = [for (var w = 0; w < count; w++) <int>[]];
  final load = List.filled(count, 0);
  for (final i in order) {
    var least = 0;
    for (var w = 1; w < count; w++) {
      if (load[w] < load[least]) least = w;
    }
    shares[least].add(i);
    load[least] += sources[i].length;
  }
  return shares;
}

Future<List<String?>> _formatElsewhere(String version, List<String> sources) =>
    Isolate.run(() {
      final formatter = DartFormatter(languageVersion: Version.parse(version));
      return [for (final s in sources) _tryFormat(formatter, s)];
    });

String? _tryFormat(DartFormatter formatter, String source) {
  try {
    return formatter.format(source);
  } on Object {
    // [formatAll] formats it again, in order, and throws the original error.
    return null;
  }
}
