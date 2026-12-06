import 'dart:io';

import 'package:test/test.dart';

import 'check_docs_consistency.dart'
    show exampleReadmeVersionViolations, kNoStaleVersionLineFiles;

Set<String> _shellPathTokens(String raw) {
  final unwrapped = raw.replaceAll('\\\n', ' ');
  return {
    for (final token in unwrapped.split(RegExp(r'\s+')))
      if (token.isNotEmpty) token.replaceAll(RegExp(r'^["\x27]|["\x27]$'), ''),
  };
}

/// Checks that `tool/bump_version.sh`'s bare-minor sweep (`4c`) and
/// stale-minor verification `grep` (`5`) both cover every file in
/// [kNoStaleVersionLineFiles] plus `website/src/content/docs/docs/providers/*.md`.
List<String> bumpVersionSweepAlignmentViolations(String bumpScript) {
  final violations = <String>[];
  final sweepMatch = RegExp(
    r'for f in ([^;]+); do\s*\n\s*\[ -f "\$f" \] \|\| continue\s*\n\s*sed_inplace "s#\$\{OLD_MINOR_RE\}\\\\.x#',
    multiLine: true,
  ).firstMatch(bumpScript);
  final grepMatch = RegExp(
    r'grep -nE "\\\\b\$\{OLD_MINOR_RE\}\\\\.x\\\\b"((?:[^\n]*\\\n)*[^\n]*)',
    multiLine: true,
  ).firstMatch(bumpScript);

  final expected = [
    ...kNoStaleVersionLineFiles,
    'website/src/content/docs/docs/providers/*.md',
  ];

  if (sweepMatch == null) {
    violations.add('tool/bump_version.sh has no bare-minor sweep loop (4c)');
  } else {
    final sweep = _shellPathTokens(sweepMatch.group(1)!);
    for (final path in expected) {
      if (!sweep.contains(path)) {
        violations.add(
          'tool/bump_version.sh bare-minor sweep (4c) omits $path '
          '(checked by check_docs_consistency.dart)',
        );
      }
    }
  }

  if (grepMatch == null) {
    violations.add('tool/bump_version.sh has no bare-minor stale-check grep');
  } else {
    final grep = _shellPathTokens(grepMatch.group(1)!);
    for (final path in expected) {
      if (!grep.contains(path)) {
        violations.add(
          'tool/bump_version.sh stale-minor grep omits $path '
          '(checked by check_docs_consistency.dart)',
        );
      }
    }
  }
  return violations;
}

void main() {
  test('exampleReadmeVersionViolations catches any stale minor < current', () {
    expect(
      exampleReadmeVersionViolations('examples/a/README.md', '^0.35.0', 38),
      [contains('stale caret "^0.35.0"')],
    );
    expect(
      exampleReadmeVersionViolations('examples/a/README.md', '^0.20.4', 38),
      [contains('stale caret "^0.20.4"')],
    );
    expect(
      exampleReadmeVersionViolations('examples/a/README.md', '^0.38.0-dev', 38),
      [contains('stale prerelease caret "^0.38.0-dev"')],
    );
    expect(
      exampleReadmeVersionViolations(
        'examples/a/README.md',
        '^0.38.0-dev.1',
        38,
      ),
      [contains('stale prerelease caret "^0.38.0-dev.1"')],
    );
    expect(
      exampleReadmeVersionViolations('examples/a/README.md', '^0.35.0-dev', 38),
      [contains('stale prerelease caret "^0.35.0-dev"')],
    );
    expect(
      exampleReadmeVersionViolations('examples/a/README.md', '^0.38.0', 38),
      isEmpty,
    );
    expect(
      exampleReadmeVersionViolations('examples/a/README.md', '^0.38.1', 38),
      isEmpty,
    );
  });

  test('bump_version.sh sweep covers check_docs_consistency file set', () {
    final script = File('tool/bump_version.sh').readAsStringSync();
    expect(bumpVersionSweepAlignmentViolations(script), isEmpty);

    // Dropping root README.md is caught even though cookbook/*/README.md remains.
    final withoutRootReadme = script.replaceAll(
      RegExp(r'(?<= )README\.md(?= )'),
      '',
    );
    expect(
      bumpVersionSweepAlignmentViolations(withoutRootReadme),
      containsAll([
        contains('bare-minor sweep (4c) omits README.md'),
        contains('stale-minor grep omits README.md'),
      ]),
    );
  });
}
