/// Orders Dart `import` or `export` directive lines into the canonical sections
/// enforced by the `directives_ordering` lint:
///
/// 1. `dart:` directives, sorted alphabetically by URI
/// 2. `package:` directives, sorted alphabetically by URI
/// 3. relative directives, sorted alphabetically by URI
///
/// Non-empty sections are separated by a blank line. Exact duplicate
/// directives are emitted once.
List<String> orderDirectives(Iterable<String> directives) {
  final dart = <({String uri, String line})>[];
  final pkg = <({String uri, String line})>[];
  final relative = <({String uri, String line})>[];
  final seen = <String>{};

  for (final raw in directives) {
    final line = raw.trim();
    if (line.isEmpty || !seen.add(line)) continue;
    final uri = _directiveUri(line);
    final entry = (uri: uri, line: line);
    if (uri.startsWith('dart:')) {
      dart.add(entry);
    } else if (uri.startsWith('package:')) {
      pkg.add(entry);
    } else {
      relative.add(entry);
    }
  }

  int byUri(({String uri, String line}) a, ({String uri, String line}) b) {
    final cmp = a.uri.compareTo(b.uri);
    return cmp != 0 ? cmp : a.line.compareTo(b.line);
  }

  dart.sort(byUri);
  pkg.sort(byUri);
  relative.sort(byUri);

  final sections = [
    if (dart.isNotEmpty) [for (final e in dart) e.line],
    if (pkg.isNotEmpty) [for (final e in pkg) e.line],
    if (relative.isNotEmpty) [for (final e in relative) e.line],
  ];
  final out = <String>[];
  for (var i = 0; i < sections.length; i++) {
    if (i > 0) out.add('');
    out.addAll(sections[i]);
  }
  return out;
}

final _uriPattern = RegExp(r'''['"]([^'"]+)['"]''');

String _directiveUri(String directive) =>
    _uriPattern.firstMatch(directive)?.group(1) ?? directive;
