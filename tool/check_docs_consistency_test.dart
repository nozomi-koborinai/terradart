import 'dart:io';

import 'package:test/test.dart';
import 'package:yaml/yaml.dart';

import 'check_docs_consistency.dart'
    show
        betaCatalogCountViolations,
        caretMinorDocFiles,
        copyPasteConstraintViolations,
        exampleReadmeVersionViolations,
        existingGitBranches,
        kNoStaleVersionLineFiles,
        kNoStaleVersionLineGlobs,
        oldProductNameViolations,
        parseGitBranchRefs,
        placeholderDocFiles,
        publishPhaseProseViolations,
        pubspecTerradartCaretViolations,
        stalePlaceholderViolations,
        websiteReadmeStackViolations;
import 'wrap_lanes.dart' show WrapLane, parseWrapLanes, providersPath;

Set<String> _shellPathTokens(String raw) {
  final unwrapped = raw.replaceAll(RegExp(r'\\\r?\n'), ' ');
  return {
    for (final token in unwrapped.split(RegExp(r'\s+')))
      if (token.isNotEmpty && !token.startsWith('2>'))
        token.replaceAll(RegExp(r'^["\x27]|["\x27]$'), ''),
  };
}

/// Checks that `tool/bump_version.sh`'s bare-minor sweep (`4c`) and
/// stale-minor verification `grep` (`5`) match [kNoStaleVersionLineFiles] plus
/// [kNoStaleVersionLineGlobs] in both directions, and that `4c` also rewrites
/// carets with `$DOC_CARET_SED`.
List<String> bumpVersionSweepAlignmentViolations(String bumpScript) {
  final violations = <String>[];
  final sweepMatch =
      RegExp(
            r'for f in ([^;]+); do\s*\n\s*\[ -f "\$f" \] \|\| continue\s*\n((?:[^\n]*\n)*?)\s*done',
            multiLine: true,
          )
          .allMatches(bumpScript)
          .where(
            (m) => m.group(2)!.contains(r'sed_inplace "s#${OLD_MINOR_RE}\\.x#'),
          )
          .firstOrNull;
  final grepMatch = RegExp(
    r'grep -nE "\\\\b\$\{OLD_MINOR_RE\}\\\\.x\\\\b"((?:[^\n]*\\\n)*[^\n]*)',
    multiLine: true,
  ).firstMatch(bumpScript);

  final expected = {...kNoStaleVersionLineFiles, ...kNoStaleVersionLineGlobs};

  if (sweepMatch == null) {
    violations.add('tool/bump_version.sh has no bare-minor sweep loop (4c)');
  } else {
    final body = sweepMatch.group(2)!;
    final caretIdx = body.indexOf(r'sed_inplace "$DOC_CARET_SED" "$f"');
    final minorIdx = body.indexOf(r'sed_inplace "s#${OLD_MINOR_RE}\\.x#');
    if (caretIdx == -1) {
      violations.add(
        'tool/bump_version.sh bare-minor sweep (4c) omits '
        r'`sed_inplace "$DOC_CARET_SED" "$f"`',
      );
    } else if (caretIdx > minorIdx) {
      violations.add(
        'tool/bump_version.sh bare-minor sweep (4c) must run '
        r'`sed_inplace "$DOC_CARET_SED" "$f"` before the bare-minor rewrite '
        'so legacy `^<old>.x` pins rewrite to `^<new>.0`',
      );
    }
    final sweep = _shellPathTokens(sweepMatch.group(1)!);
    for (final path in expected.toList()..sort()) {
      if (!sweep.contains(path)) {
        violations.add(
          'tool/bump_version.sh bare-minor sweep (4c) omits $path '
          '(checked by check_docs_consistency.dart)',
        );
      }
    }
    for (final path in sweep.toList()..sort()) {
      if (!expected.contains(path)) {
        violations.add(
          'tool/check_docs_consistency.dart omits $path '
          '(swept by tool/bump_version.sh 4c)',
        );
      }
    }
  }

  if (grepMatch == null) {
    violations.add('tool/bump_version.sh has no bare-minor stale-check grep');
  } else {
    final grep = _shellPathTokens(grepMatch.group(1)!);
    for (final path in expected.toList()..sort()) {
      if (!grep.contains(path)) {
        violations.add(
          'tool/bump_version.sh stale-minor grep omits $path '
          '(checked by check_docs_consistency.dart)',
        );
      }
    }
    for (final path in grep.toList()..sort()) {
      if (!expected.contains(path)) {
        violations.add(
          'tool/check_docs_consistency.dart omits $path '
          '(checked by tool/bump_version.sh stale-minor grep)',
        );
      }
    }
  }
  return violations;
}

/// Checks that `tool/bump_version.sh`'s `DOC_CARET_SED` passes and stale-caret
/// `grep`s match every file checked for carets in `check_docs_consistency.dart`
/// ([caretMinorDocFiles], [kNoStaleVersionLineFiles], and
/// [kNoStaleVersionLineGlobs]) in both directions.
List<String> bumpVersionCaretAlignmentViolations(
  String bumpScript,
  List<WrapLane> lanes,
) {
  final violations = <String>[];
  final checked = {
    ...caretMinorDocFiles(lanes),
    ...kNoStaleVersionLineFiles,
    ...kNoStaleVersionLineGlobs,
  };

  final loopBumped = <String>{};
  var caretLoopCount = 0;
  for (final m in RegExp(
    r'for (\w+) in ([^;]+); do\s*\n((?:[^\n]*\n)*?)\s*done',
    multiLine: true,
  ).allMatches(bumpScript)) {
    final varName = m.group(1)!;
    final body = m.group(3)!;
    if (body.contains('sed_inplace "\$DOC_CARET_SED" "\$$varName"')) {
      caretLoopCount++;
      loopBumped.addAll(_shellPathTokens(m.group(2)!));
    }
  }
  final standalone = {
    for (final m in RegExp(
      r'^\s*sed_inplace "\$DOC_CARET_SED" ([^\s"$]+)\s*$',
      multiLine: true,
    ).allMatches(bumpScript))
      m.group(1)!,
  };

  if (caretLoopCount == 0) {
    violations.add('tool/bump_version.sh has no DOC_CARET_SED loop');
  } else {
    final bumped = {...loopBumped, ...standalone};
    for (final path in checked.toList()..sort()) {
      if (!bumped.contains(path)) {
        violations.add(
          'tool/bump_version.sh DOC_CARET_SED omits $path '
          '(checked by check_docs_consistency.dart)',
        );
      }
    }
    for (final path in bumped.toList()..sort()) {
      if (!checked.contains(path)) {
        violations.add(
          'tool/check_docs_consistency.dart omits $path '
          '(bumped by tool/bump_version.sh DOC_CARET_SED)',
        );
      }
    }
  }

  final grepMatches = RegExp(
    r'grep -nE "\\\\\^\$\{OLD_MINOR_RE\}\\\\\.\(0\|x\)[^"]*"((?:[^\n]*\\\n)*[^\n]*)',
    multiLine: true,
  ).allMatches(bumpScript).toList();
  if (grepMatches.isEmpty) {
    violations.add('tool/bump_version.sh has no stale-caret grep');
  } else {
    final grepped = {
      for (final m in grepMatches) ..._shellPathTokens(m.group(1)!),
    };
    for (final path in checked.toList()..sort()) {
      if (!grepped.contains(path)) {
        violations.add(
          'tool/bump_version.sh stale-caret grep omits $path '
          '(checked by check_docs_consistency.dart)',
        );
      }
    }
    for (final path in grepped.toList()..sort()) {
      if (!checked.contains(path)) {
        violations.add(
          'tool/check_docs_consistency.dart omits $path '
          '(checked by tool/bump_version.sh stale-caret grep)',
        );
      }
    }
  }
  return violations;
}

bool _matchesSegmentGlob(String glob, String path) => RegExp(
  '^${RegExp.escape(glob).replaceAll(r'\*', '[^/]+')}\$',
).hasMatch(path);

bool _hasTerradartDependency(String pubspecYaml) {
  final doc = loadYaml(pubspecYaml);
  if (doc is! YamlMap) return false;
  for (final section in const ['dependencies', 'dev_dependencies']) {
    final deps = doc[section];
    if (deps is! YamlMap) continue;
    if (deps.keys.any((k) => k is String && k.startsWith('terradart_'))) {
      return true;
    }
  }
  return false;
}

/// Checks that `tool/bump_version.sh`'s cookbook pubspec loop (`3b`) and
/// stale-caret `grep` (`5`) agree and match every [terradartCookbookPubspecs]
/// file.
List<String> bumpVersionCookbookPubspecAlignmentViolations(
  String bumpScript,
  List<String> terradartCookbookPubspecs,
) {
  final violations = <String>[];
  final loopMatch = RegExp(
    r'for f in (cookbook/[^;]+); do\s*\n\s*\[ -f "\$f" \] \|\| continue\s*\n\s*sed_inplace "\$STACK_CARET_SED"',
    multiLine: true,
  ).firstMatch(bumpScript);
  final grepMatch = RegExp(
    r'grep -nE "terradart_\([^"]*\): \\\\\^\$\{OLD_RE\}[^"]*"((?:[^\n]*\\\n)*[^\n]*)',
    multiLine: true,
  ).firstMatch(bumpScript);

  if (loopMatch == null) {
    violations.add('tool/bump_version.sh has no cookbook pubspec loop (3b)');
    return violations;
  }
  final loopGlobs = _shellPathTokens(loopMatch.group(1)!);
  if (grepMatch == null) {
    violations.add('tool/bump_version.sh has no pubspec stale-caret grep');
  } else {
    final grepGlobs = _shellPathTokens(
      grepMatch.group(1)!,
    ).where((t) => t.startsWith('cookbook/')).toSet();
    for (final glob in loopGlobs.difference(grepGlobs).toList()..sort()) {
      violations.add(
        'tool/bump_version.sh pubspec stale-caret grep omits $glob',
      );
    }
    for (final glob in grepGlobs.difference(loopGlobs).toList()..sort()) {
      violations.add('tool/bump_version.sh cookbook loop (3b) omits $glob');
    }
  }

  for (final path in terradartCookbookPubspecs) {
    if (!loopGlobs.any((g) => _matchesSegmentGlob(g, path))) {
      violations.add(
        'tool/bump_version.sh cookbook loop (3b) does not match $path',
      );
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

  test('caretMinorDocFiles derives provider package READMEs from lanes', () {
    const fakeYaml = '''
providers:
  fake:
    source: example/fake
    schemaDir: fixtures/fake
    outputPackage: packages/terradart_fake
    overridesRoot: overrides/fake
    barrelsManifest: barrels_fake.yaml
    migrateManifest: manifest/fake.g.dart
''';
    expect(
      caretMinorDocFiles(parseWrapLanes(fakeYaml)),
      contains('packages/terradart_fake/README.md'),
    );
  });

  test('pubspecTerradartCaretViolations validates only terradart_* deps', () {
    expect(
      pubspecTerradartCaretViolations('cookbook/a/pubspec.yaml', '''
name: a
dependencies:
  terradart_core: ^0.38.1
  terradart_google: ^0.38.0
  genkit: ^0.14.1
  flutter:
    sdk: flutter
''', 38),
      isEmpty,
    );
    expect(
      pubspecTerradartCaretViolations('cookbook/a/pubspec.yaml', '''
name: a
dependencies:
  terradart_core: ^0.38.1
  terradart_google: ^0.37.0
dev_dependencies:
  terradart_codegen: ^0.38.0-dev
''', 38),
      [
        contains('dependencies.terradart_google constraint "^0.37.0"'),
        contains('dev_dependencies.terradart_codegen constraint "^0.38.0-dev"'),
      ],
    );
    expect(
      pubspecTerradartCaretViolations(
        'cookbook/a/pubspec.yaml',
        '''
name: a
dependencies:
  terradart_core: ^0.38.0-dev
''',
        38,
        allowPrerelease: true,
      ),
      isEmpty,
    );
  });

  test('betaCatalogCountViolations catches missing or stale beta counts', () {
    expect(
      betaCatalogCountViolations(
        'README.md',
        '1422 curated resource factories; beta (**99 resource factories**)',
        99,
      ),
      isEmpty,
    );
    expect(
      betaCatalogCountViolations(
        'packages/terradart_google_beta/README.md',
        'First: 99 resource factories. Second: 98 resource factories.',
        99,
      ),
      [contains('stale terradart_google_beta count "98 resource factories"')],
    );
    expect(
      betaCatalogCountViolations(
        'README.md',
        '1422 curated resource factories only',
        99,
      ),
      [contains('expected "99 resource factories"')],
    );
  });

  test('bump_version.sh sweep matches check_docs_consistency bidirectionally', () {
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

    // Adding an extra file to 4c without checking it in Dart is caught.
    final withExtraSwept = script.replaceFirst(
      'cookbook/*/README.md; do',
      'cookbook/*/README.md docs/extra.md; do',
    );
    expect(
      bumpVersionSweepAlignmentViolations(withExtraSwept),
      contains(contains('check_docs_consistency.dart omits docs/extra.md')),
    );

    // Dropping DOC_CARET_SED from 4c is caught by both sweep and caret checks.
    final withoutSweepCarets = script.replaceFirst(
      '  sed_inplace "\$DOC_CARET_SED" "\$f"\n'
          '  sed_inplace "s#\${OLD_MINOR_RE}\\\\.x#\${NEW_MINOR}.x#g" "\$f"',
      '  sed_inplace "s#\${OLD_MINOR_RE}\\\\.x#\${NEW_MINOR}.x#g" "\$f"',
    );
    expect(
      bumpVersionSweepAlignmentViolations(withoutSweepCarets),
      contains(contains('bare-minor sweep (4c) omits')),
    );
    expect(
      bumpVersionCaretAlignmentViolations(
        withoutSweepCarets,
        parseWrapLanes(File(providersPath).readAsStringSync()),
      ),
      contains(contains('DOC_CARET_SED omits cookbook/*/README.md')),
    );

    // Running DOC_CARET_SED after the bare-minor rewrite in 4c is caught.
    final reversedSweepCarets = script.replaceFirst(
      '  sed_inplace "\$DOC_CARET_SED" "\$f"\n'
          '  sed_inplace "s#\${OLD_MINOR_RE}\\\\.x#\${NEW_MINOR}.x#g" "\$f"',
      '  sed_inplace "s#\${OLD_MINOR_RE}\\\\.x#\${NEW_MINOR}.x#g" "\$f"\n'
          '  sed_inplace "\$DOC_CARET_SED" "\$f"',
    );
    expect(
      bumpVersionSweepAlignmentViolations(reversedSweepCarets),
      contains(contains('before the bare-minor rewrite')),
    );
  });

  test('bump_version.sh carets match check_docs_consistency bidirectionally', () {
    final script = File('tool/bump_version.sh').readAsStringSync();
    final lanes = parseWrapLanes(File(providersPath).readAsStringSync());
    expect(bumpVersionCaretAlignmentViolations(script, lanes), isEmpty);

    // A new lane in providers.yaml that bump_version.sh omits is caught.
    final extraLanes = [
      ...lanes,
      const WrapLane(
        name: 'fake',
        source: 'example/fake',
        schemaDir: 'fixtures/fake',
        outputPackage: 'packages/terradart_fake',
        overridesRoot: 'overrides/fake',
        barrelsManifest: 'barrels_fake.yaml',
        resourceProvider: null,
        migrateManifest: 'manifest/fake.g.dart',
      ),
    ];
    expect(
      bumpVersionCaretAlignmentViolations(script, extraLanes),
      containsAll([
        contains('DOC_CARET_SED omits packages/terradart_fake/README.md'),
        contains('stale-caret grep omits packages/terradart_fake/README.md'),
      ]),
    );

    // A file added to bump_version.sh's DOC_CARET_SED loop without Dart checks is caught.
    final withExtraCaret = script.replaceFirst(
      'packages/terradart_codegen/example/main.dart; do',
      'packages/terradart_codegen/example/main.dart packages/terradart_cli/README.md; do',
    );
    expect(
      bumpVersionCaretAlignmentViolations(withExtraCaret, lanes),
      contains(
        contains(
          'check_docs_consistency.dart omits packages/terradart_cli/README.md',
        ),
      ),
    );
  });

  test('bump_version.sh cookbook pubspecs match repo layout', () {
    final script = File('tool/bump_version.sh').readAsStringSync();
    final cookbookPubspecs = [
      for (final f in Directory(
        'cookbook',
      ).listSync(recursive: true).whereType<File>())
        if (!f.path.contains('/.dart_tool/') &&
            !f.path.contains('/build/') &&
            f.path.endsWith('/pubspec.yaml') &&
            _hasTerradartDependency(f.readAsStringSync()))
          f.path,
    ]..sort();
    expect(cookbookPubspecs, isNotEmpty);
    expect(
      bumpVersionCookbookPubspecAlignmentViolations(script, cookbookPubspecs),
      isEmpty,
    );
    expect(
      bumpVersionCookbookPubspecAlignmentViolations(script, [
        ...cookbookPubspecs,
        'cookbook/a/b/c/pubspec.yaml',
      ]),
      [contains('does not match cookbook/a/b/c/pubspec.yaml')],
    );

    final withoutNestedCookbook = script.replaceFirst(
      'cookbook/*/*/pubspec.yaml; do',
      '; do',
    );
    expect(
      bumpVersionCookbookPubspecAlignmentViolations(
        withoutNestedCookbook,
        cookbookPubspecs,
      ),
      containsAll([
        contains('cookbook loop (3b) omits cookbook/*/*/pubspec.yaml'),
        contains('does not match cookbook/lunch-concierge/infra/pubspec.yaml'),
      ]),
    );
  });

  test('parseGitBranchRefs extracts local and origin branches only', () {
    const raw = '''
refs/heads/main
refs/heads/feature/demo
refs/remotes/origin/HEAD
refs/remotes/origin/main
refs/remotes/origin/chore/schema-bump-appwrite
refs/tags/v0.9.0
''';
    expect(parseGitBranchRefs(raw), {
      'main',
      'feature/demo',
      'chore/schema-bump-appwrite',
    });
  });

  test(
    'stalePlaceholderViolations catches placeholders and missing branches',
    () {
      final sample = [
        '# Historical log',
        '',
        'Resolved in v0.9.0 (link TBD post-tag). Migrated on branch `migrate/v0.9`.',
        'Also see the `stale/branch` branch and branch `origin/gone`.',
        'See issue TBD and URL TBD.',
        '',
        '```markdown',
        '**Tracked:** terradart#XXX (added after issue is filed).',
        'Also #TBD and #TODO.',
        '```',
        '',
        '(filled in during the D1b apply cycle.)',
      ].join('\n');
      final violations = stalePlaceholderViolations(
        'cookbook/demo/FRICTIONS.md',
        sample,
        existingBranches: const {'main'},
      );
      expect(violations, [
        contains(':3: placeholder "link TBD post-tag"'),
        contains(':3: reference to non-existent branch "migrate/v0.9"'),
        contains(':4: reference to non-existent branch "stale/branch"'),
        contains(':4: reference to non-existent branch "origin/gone"'),
        contains(':5: placeholder "issue TBD"'),
        contains(':5: placeholder "URL TBD"'),
        contains(':8: placeholder issue reference "terradart#XXX"'),
        contains(':9: placeholder issue reference "#TBD"'),
        contains(':9: placeholder issue reference "#TODO"'),
        contains(
          ':12: unfilled placeholder "(filled in during the D1b apply cycle.)"',
        ),
      ]);
    },
  );

  test(
    'stalePlaceholderViolations allows valid docs, tables, and non-md fences',
    () {
      const valid = '''
| **Beta** | TBD | Planned milestone. |
| Future beta line (TBD) | Best-effort |

Resolved in [v0.9.0](https://example.com) (#52) on branch `main`.
See the `main` branch, branch `origin/main`, branch `chore/schema-bump-*`,
and branch `cursor/<name>` (or `HEAD` branch). Also [jump](#todo).

```dart
// #XXX and link TBD post-tag inside a Dart fence are ignored.
final note = 'on branch `not-a-branch`';
```
''';
      expect(
        stalePlaceholderViolations(
          'docs/example.md',
          valid,
          existingBranches: const {'main'},
        ),
        isEmpty,
      );
    },
  );

  test('the old product name fails everywhere but in the records', () {
    const old =
        'Terra'
        'Dart';
    String hits(String migratingHeading) => oldProductNameViolations(
      [
        'README.md:3:$old turns a Stack into Terraform JSON.',
        'CHANGELOG.md:7:$old 0.1.0',
        'packages/terradart_core/CHANGELOG.md:7:$old 0.1.0',
        'MIGRATING.md:5:$old, not released yet',
        'MIGRATING.md:9:$old, released',
        '',
      ].join('\n'),
      '# Migrating terradart\n\n## $migratingHeading\n\nnew\n\n## 0.1.x → 0.2.0\n\nold\n',
    ).map((error) => error.split(': ').first).join(' ');

    expect(hits('Unreleased'), 'README.md:3 MIGRATING.md:5');
    expect(hits('0.2.x → 0.3.0'), 'README.md:3');
  });

  test('repo docs have no stale placeholders or missing branch references', () {
    final docs = placeholderDocFiles();
    expect(
      docs,
      containsAll([
        'cookbook/single-project-app/FRICTIONS.md',
        'cookbook/remote-backend/FRICTIONS.md',
      ]),
    );
    final branches = existingGitBranches();
    final violations = <String>[
      for (final path in docs)
        ...stalePlaceholderViolations(
          path,
          File(path).readAsStringSync(),
          existingBranches: branches,
        ),
    ];
    expect(violations, isEmpty, reason: violations.join('\n'));
  });

  test(
    'websiteReadmeStackViolations catches stale Astro 6 and Tailwind CSS v4',
    () {
      const staleReadme = '''
# Terradart site (`terradart.dev`)

- [Astro](https://astro.build/) 6 + [Starlight](https://starlight.astro.build/) (minimal docs)
- [Tailwind CSS](https://tailwindcss.com/) v4
- [starlight-llms-txt](https://github.com/adrian-ub/starlight-llms-txt) → `/llms.txt`
''';
      final packageJson = File('website/package.json').readAsStringSync();
      final violations = websiteReadmeStackViolations(staleReadme, packageJson);
      expect(
        violations,
        containsAll([
          contains(
            'stale Astro major version "[Astro](https://astro.build/) 6"',
          ),
          contains(
            'mentions Tailwind CSS, which is not in website/package.json',
          ),
        ]),
      );
      expect(violations, hasLength(2));
    },
  );

  test(
    'websiteReadmeStackViolations passes on checked-in website/README.md',
    () {
      final readme = File('website/README.md').readAsStringSync();
      final packageJson = File('website/package.json').readAsStringSync();
      expect(websiteReadmeStackViolations(readme, packageJson), isEmpty);
    },
  );

  test(
    'websiteReadmeStackViolations validates Astro major versions and frameworks',
    () {
      const pkg = '''
{
  "dependencies": {
    "astro": "^7.4.7",
    "@astrojs/starlight": "^0.42.7"
  },
  "devDependencies": {
    "@tailwindcss/vite": "^4.0.0"
  }
}
''';
      expect(
        websiteReadmeStackViolations(
          '- Astro v7 + Starlight\n- Tailwind CSS v4\n',
          pkg,
        ),
        isEmpty,
      );
      expect(
        websiteReadmeStackViolations(
          '- Astro + Starlight (no major version stated)\n',
          pkg,
        ),
        isEmpty,
      );
      expect(
        websiteReadmeStackViolations(
          '- Astro 6.x + Starlight\n- Built with React and UnoCSS\n',
          pkg,
        ),
        containsAll([
          contains('stale Astro major version "Astro 6.x"'),
          contains('mentions React, which is not in website/package.json'),
          contains('mentions UnoCSS, which is not in website/package.json'),
        ]),
      );
      expect(websiteReadmeStackViolations('- Astro 7', 'not-json'), [
        contains('invalid JSON'),
      ]);
      expect(
        websiteReadmeStackViolations(
          '- Astro 7',
          '{"dependencies": {"astro": "latest"}}',
        ),
        [contains('could not parse astro major version')],
      );
    },
  );

  test(
    'websiteReadmeStackViolations keeps Astro version matches on one line',
    () {
      const pkg = '{"dependencies": {"astro": "7.4.7"}}';
      const multilineReadme = '''
Powered by Astro
1. Run `bun install`
2. Run `bun run dev`

Built with [Astro](https://astro.build/)

6. Unrelated numbered item
''';
      expect(websiteReadmeStackViolations(multilineReadme, pkg), isEmpty);
    },
  );

  test(
    'websiteReadmeStackViolations catches stale Astro versions wrapped in markdown',
    () {
      const pkg = '{"dependencies": {"astro": "7.4.7"}}';
      for (final snippet in const [
        'Astro `6`',
        'Astro **6**',
        'Astro *v6*',
        '**Astro 6**',
        '_Astro_ _6_',
        '[Astro](https://astro.build/) **v6**',
        '[Astro](https://astro.build/) `6.2`',
      ]) {
        expect(websiteReadmeStackViolations(snippet, pkg), [
          contains('stale Astro major version "$snippet"'),
        ], reason: 'Expected violation for: $snippet');
      }
      expect(
        websiteReadmeStackViolations(
          'Astro `7` and [Astro](https://astro.build/) **v7**',
          pkg,
        ),
        isEmpty,
      );
    },
  );

  test('publishPhaseProseViolations catches stale publish.yml phase '
      'numbers and allows DAG references', () {
    const stale = '''
The package releases in lockstep and publishes as `publish.yml` Phase 5.
The package releases in lockstep and publishes as `publish.yml` Phase 8, before `terradart_migrate`.
Publishes in `publish.yml` Phase 10, after `terradart_migrate`.
`publish.yml` publishes `terradart_hcl` in its own Phase 1 job and `terradart_migrate` in Phase 9.
Phase 4.5 Wave 2 added Cloud DNS wrappers.
''';
    final violations = publishPhaseProseViolations('GUIDE.md', stale);
    expect(violations, hasLength(4));
    expect(violations[0], startsWith('GUIDE.md:1:'));
    expect(violations[1], startsWith('GUIDE.md:2:'));
    expect(violations[2], startsWith('GUIDE.md:3:'));
    expect(violations[3], startsWith('GUIDE.md:4:'));

    final release = File('RELEASE.md').readAsStringSync();
    expect(release, contains('`publish.yml`'));
    expect(publishPhaseProseViolations('RELEASE.md', release), isEmpty);
  });

  test('copyPasteConstraintViolations handles tilde, uppercase, inline spans, '
      'and nested fences via scanFencedMarkdownLines', () {
    const doc = '''
```inline``` prose does not flip fence state.

~~~yaml
dependencies:
  terradart_core: not-a-version
~~~

```YAML
dependencies:
  terradart_google: also-bad
```

````markdown
```yaml
dependencies:
  terradart_core: ignored-inside-markdown-fence
```
````

```yaml
dependencies:
  terradart_core: ^0.40.0
```
''';
    final violations = copyPasteConstraintViolations('README.md', doc);
    expect(violations, [
      allOf(startsWith('README.md:5:'), contains('"not-a-version"')),
      allOf(startsWith('README.md:10:'), contains('"also-bad"')),
    ]);
  });
}
