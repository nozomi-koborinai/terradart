import 'dart:io';

import 'package:test/test.dart';

import 'check_docs_consistency.dart'
    show exampleReadmeVersionViolations, kNoStaleVersionLineFiles;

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
    final sweep = sweepMatch.group(1)!;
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
    final grep = grepMatch.group(1)!;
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
      [contains('stale ^0.x.0-dev constraint')],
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
  });
}
