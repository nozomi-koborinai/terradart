import 'dart:convert';
import 'dart:io';

import 'package:pub_semver/pub_semver.dart';
import 'package:yaml/yaml.dart';

import 'doc_expectations.dart';
import 'lane_surface.dart';
import 'quickstart_slugs.dart';
import 'wrap_lanes.dart';

/// Fixed files checked for stale `0.<n>.x` version lines and `^0.<n>.<p>`
/// carets; `tool/bump_version.sh`'s bare-minor sweep and stale-minor grep must
/// match this list plus [kNoStaleVersionLineGlobs].
const List<String> kNoStaleVersionLineFiles = [
  'README.md',
  'CONTRIBUTING.md',
  'website/src/content/docs/docs/index.md',
  'website/src/content/docs/docs/status.md',
  'website/src/content/docs/docs/getting-started.mdx',
  'website/src/content/docs/docs/why-terradart.md',
  'website/src/content/docs/docs/how-it-works.mdx',
  'website/src/content/docs/docs/how-its-built.mdx',
];

/// Directory globs expanded alongside [kNoStaleVersionLineFiles] for stale
/// `0.<n>.x` version lines and `^0.<n>.<p>` carets.
const List<String> kNoStaleVersionLineGlobs = [
  'website/src/content/docs/docs/providers/*.md',
  'cookbook/*/README.md',
];

/// Fixed non-lane files checked for a current `^0.<minor>.0` caret pin.
const List<String> kFixedCaretMinorFiles = [
  'README.md',
  'CONTRIBUTING.md',
  'SECURITY.md',
  'packages/terradart_core/README.md',
  'packages/terradart_codegen/README.md',
  'packages/terradart_codegen/example/main.dart',
  'packages/terradart_time/README.md',
  'website/src/content/docs/docs/getting-started.mdx',
];

/// Every fixed file plus every provider-lane package README (derived from
/// `tool/providers.yaml`) checked for a current `^0.<minor>.0` caret pin.
List<String> caretMinorDocFiles(List<WrapLane> lanes) => [
  ...kFixedCaretMinorFiles,
  for (final lane in lanes) '${lane.outputPackage}/README.md',
];

/// Docs that restate `terradart_google_beta`'s resource factory count.
const List<String> kGoogleBetaCountFiles = [
  'README.md',
  'CONTRIBUTING.md',
  'AGENTS.md',
  'website/src/content/docs/docs/status.md',
  'packages/terradart_google/README.md',
  'packages/terradart_google_beta/README.md',
];

/// Returns missing- or stale-count errors for docs that state
/// `terradart_google_beta`'s resource factory count (`<n> resource factories`).
List<String> betaCatalogCountViolations(
  String path,
  String text,
  int expectedCount,
) {
  final matches = RegExp(
    r'\b(\d+) resource factories\b',
  ).allMatches(text).toList();
  if (matches.isEmpty) {
    return [
      '$path: expected "$expectedCount resource factories" for '
          'terradart_google_beta',
    ];
  }
  final errors = <String>[];
  final reported = <int>{};
  for (final match in matches) {
    final found = int.parse(match.group(1)!);
    if (found != expectedCount && reported.add(found)) {
      errors.add(
        '$path: stale terradart_google_beta count "$found resource factories" '
        '(catalog has $expectedCount)',
      );
    }
  }
  return errors;
}

/// Returns violations for any `terradart_*` dependency in a pubspec whose
/// constraint does not match `^0.<minor>.<patch>` (or `^0.<minor>.<patch>-...`
/// when [allowPrerelease] is true).
List<String> pubspecTerradartCaretViolations(
  String path,
  String text,
  int minor, {
  bool allowPrerelease = false,
}) {
  final Object? doc;
  try {
    doc = loadYaml(text);
  } on YamlException catch (e) {
    return ['$path: invalid YAML (${e.message})'];
  }
  if (doc is! YamlMap) {
    return ['$path: expected a YAML mapping'];
  }
  final valid = RegExp(
    allowPrerelease
        ? '^\\^0\\.$minor\\.\\d+(?:-[0-9A-Za-z.-]+)?\$'
        : '^\\^0\\.$minor\\.\\d+\$',
  );
  final errors = <String>[];
  for (final section in const ['dependencies', 'dev_dependencies']) {
    final deps = doc[section];
    if (deps is! YamlMap) continue;
    for (final entry in deps.entries) {
      final pkg = entry.key;
      if (pkg is! String || !pkg.startsWith('terradart_')) continue;
      final value = entry.value;
      if (value is! String || !valid.hasMatch(value)) {
        errors.add(
          '$path: $section.$pkg constraint "$value" does not match ^0.$minor.N',
        );
      }
    }
  }
  return errors;
}

/// Returns stale-constraint errors in an example README against [minor].
List<String> exampleReadmeVersionViolations(
  String path,
  String text,
  int minor,
) {
  final errors = <String>[];
  final reported = <String>{};
  for (final match in RegExp(
    r'\^0\.(\d+)\.\d+(?:-[0-9A-Za-z.-]+)?(?![0-9A-Za-z._-])',
  ).allMatches(text)) {
    final token = match.group(0)!;
    final found = int.parse(match.group(1)!);
    final hasPrerelease = token.contains('-');
    if ((hasPrerelease || found < minor) && reported.add(token)) {
      errors.add(
        hasPrerelease
            ? '$path: stale prerelease caret "$token" (current minor is ^0.$minor.0)'
            : '$path: stale caret "$token" (current minor is ^0.$minor.0)',
      );
    }
  }
  return errors;
}

final _placeholderFenceOpen = RegExp(r'^\s*(`{3,}|~{3,})(.*)$');
final _placeholderIssuePattern = RegExp(
  r'(?:[A-Za-z0-9_.-]+/)?[A-Za-z0-9_.-]*#(?:[Xx]{3,}|TBD|TODO)\b',
);
final _placeholderTbdPattern = RegExp(
  r'\b(?:(?:link|url|issue|pr)\s+TBD(?:\s+post-tag)?|TBD\s+post-tag)\b',
  caseSensitive: false,
);
final _unfilledStubPattern = RegExp(
  r'\(filled in during\b[^)]*\)',
  caseSensitive: false,
);
final _branchRefPattern = RegExp(
  r'\bbranch\s+`([^`\s]+)`|`([^`\s]+)`\s+branch\b',
  caseSensitive: false,
);

bool _isTemplateBranchName(String name) =>
    name == 'HEAD' ||
    name.contains('*') ||
    name.contains('<') ||
    name.contains('>') ||
    name.contains('{') ||
    name.contains('}') ||
    name.contains(r'$') ||
    name.contains('...');

/// Parses `git for-each-ref --format=%(refname) refs/heads refs/remotes/origin`
/// output into short branch names (excluding `refs/remotes/origin/HEAD`).
Set<String> parseGitBranchRefs(String output) {
  final branches = <String>{};
  for (final rawLine in output.split('\n')) {
    final ref = rawLine.trim();
    if (ref.startsWith('refs/heads/')) {
      branches.add(ref.substring('refs/heads/'.length));
    } else if (ref.startsWith('refs/remotes/origin/') &&
        ref != 'refs/remotes/origin/HEAD') {
      branches.add(ref.substring('refs/remotes/origin/'.length));
    }
  }
  return branches;
}

/// Returns branch names known to exist in the local checkout (always including
/// `main` and CI head/base refs when present so shallow PR clones work).
Set<String> existingGitBranches({String? workingDirectory}) {
  final branches = <String>{'main'};
  for (final envVar in const ['GITHUB_BASE_REF', 'GITHUB_HEAD_REF']) {
    final value = Platform.environment[envVar]?.trim();
    if (value != null && value.isNotEmpty) {
      branches.add(value);
    }
  }
  try {
    final result = Process.runSync('git', const [
      'for-each-ref',
      '--format=%(refname)',
      'refs/heads',
      'refs/remotes/origin',
    ], workingDirectory: workingDirectory);
    if (result.exitCode == 0) {
      branches.addAll(parseGitBranchRefs(result.stdout as String));
    }
  } on ProcessException {
    // Keep the fallback set when git is unavailable.
  }
  return branches;
}

/// Returns stale placeholder violations in markdown/MDX prose and
/// `markdown`/`md` fences: placeholder issue numbers (`#XXX`, `#TBD`, `#TODO`),
/// `TBD post-tag` / `link TBD` placeholders, `(filled in during ...)` stubs,
/// and (when [existingBranches] is supplied) references to non-existent git
/// branches.
List<String> stalePlaceholderViolations(
  String path,
  String text, {
  Set<String>? existingBranches,
}) {
  final errors = <String>[];
  final lines = text.split('\n');
  String? fenceChar;
  var fenceLen = 0;
  var fenceLang = '';

  for (var i = 0; i < lines.length; i++) {
    final line = lines[i].replaceFirst(RegExp(r'\r$'), '');
    final lineNumber = i + 1;
    if (fenceChar != null) {
      final close = RegExp(
        '^\\s*${RegExp.escape(fenceChar)}{$fenceLen,}\\s*\$',
      );
      if (close.hasMatch(line)) {
        fenceChar = null;
        fenceLen = 0;
        fenceLang = '';
        continue;
      }
      if (fenceLang != 'markdown' && fenceLang != 'md') continue;
    } else {
      final open = _placeholderFenceOpen.firstMatch(line);
      if (open != null) {
        final marker = open.group(1)!;
        final info = open.group(2)!;
        if (!(marker.startsWith('`') && info.contains('`'))) {
          fenceChar = marker[0];
          fenceLen = marker.length;
          final trimmed = info.trim();
          fenceLang = trimmed.isEmpty
              ? ''
              : trimmed.split(RegExp(r'\s+')).first.toLowerCase();
          continue;
        }
      }
    }

    for (final match in _placeholderIssuePattern.allMatches(line)) {
      errors.add(
        '$path:$lineNumber: placeholder issue reference "${match.group(0)}" — '
        'replace with a real issue link or remove the placeholder',
      );
    }
    for (final match in _placeholderTbdPattern.allMatches(line)) {
      errors.add(
        '$path:$lineNumber: placeholder "${match.group(0)}" — '
        'resolve to a real link or remove',
      );
    }
    for (final match in _unfilledStubPattern.allMatches(line)) {
      errors.add(
        '$path:$lineNumber: unfilled placeholder "${match.group(0)}" — '
        'fill in or link to the completed section',
      );
    }
    if (existingBranches != null) {
      final reportedBranches = <String>{};
      for (final match in _branchRefPattern.allMatches(line)) {
        final branch = match.group(1) ?? match.group(2)!;
        if (_isTemplateBranchName(branch)) continue;
        final normalized = branch.startsWith('origin/')
            ? branch.substring('origin/'.length)
            : branch;
        if (!existingBranches.contains(branch) &&
            !existingBranches.contains(normalized) &&
            reportedBranches.add(branch)) {
          errors.add(
            '$path:$lineNumber: reference to non-existent branch "$branch" '
            '— update to an existing branch or remove',
          );
        }
      }
    }
  }
  return errors;
}

/// Every markdown/MDX doc file scanned for stale placeholders (excluding
/// `CHANGELOG.md`, `MIGRATING.md`, and generated coverage pages).
List<String> placeholderDocFiles() {
  final files = <String>{
    for (final name in [
      'README.md',
      'AGENTS.md',
      'CONTEXT.md',
      'CONTRIBUTING.md',
      'RELEASE.md',
      'SECURITY.md',
    ])
      if (File(name).existsSync()) name,
    ..._filesUnder('cookbook', (p) => p.endsWith('.md')),
    ..._filesUnder('packages/terradart_cli/help', (p) => p.endsWith('.md')),
    ..._filesUnder('.agents/skills', (p) => p.endsWith('.md')),
    ..._filesUnder('skills', (p) => p.endsWith('.md')),
    ..._filesUnder(
      'website/src/content/docs',
      (p) =>
          !p.startsWith('website/src/content/docs/docs/coverage/') &&
          (p.endsWith('.md') || p.endsWith('.mdx')),
    ),
  };
  for (final dir in const ['packages', 'examples']) {
    final base = Directory(dir);
    if (!base.existsSync()) continue;
    for (final entry in base.listSync().whereType<Directory>()) {
      final readme = '${entry.path.replaceAll(r'\', '/')}/README.md';
      if (File(readme).existsSync()) files.add(readme);
    }
  }
  return files.toList()..sort();
}

typedef _WebsiteFrameworkRule = ({
  String label,
  RegExp pattern,
  Set<String> packages,
});

final List<_WebsiteFrameworkRule> _websiteFrameworkRules = [
  (
    label: 'Astro',
    pattern: RegExp(
      r'(?<![A-Za-z0-9-])Astro(?![A-Za-z0-9-])',
      caseSensitive: false,
    ),
    packages: const {'astro'},
  ),
  (
    label: 'Starlight',
    pattern: RegExp(
      r'(?<![A-Za-z0-9-])Starlight(?![A-Za-z0-9-])',
      caseSensitive: false,
    ),
    packages: const {'@astrojs/starlight'},
  ),
  (
    label: 'starlight-llms-txt',
    pattern: RegExp(
      r'(?<![A-Za-z0-9-])starlight-llms-txt(?![A-Za-z0-9-])',
      caseSensitive: false,
    ),
    packages: const {'starlight-llms-txt'},
  ),
  (
    label: 'Tailwind CSS',
    pattern: RegExp(
      r'(?<![A-Za-z0-9-])Tailwind(?:\s*CSS)?(?![A-Za-z0-9-])',
      caseSensitive: false,
    ),
    packages: const {'tailwindcss', '@tailwindcss/vite', '@astrojs/tailwind'},
  ),
  (
    label: 'UnoCSS',
    pattern: RegExp(
      r'(?<![A-Za-z0-9-])UnoCSS(?![A-Za-z0-9-])',
      caseSensitive: false,
    ),
    packages: const {'unocss', '@unocss/astro'},
  ),
  (
    label: 'PostCSS',
    pattern: RegExp(
      r'(?<![A-Za-z0-9-])PostCSS(?![A-Za-z0-9-])',
      caseSensitive: false,
    ),
    packages: const {'postcss'},
  ),
  (
    label: 'Sass',
    pattern: RegExp(r'(?<![A-Za-z0-9-])(?:Sass|SCSS)(?![A-Za-z0-9-])'),
    packages: const {'sass', 'sass-embedded'},
  ),
  (
    label: 'React',
    pattern: RegExp(r'(?<![A-Za-z0-9-])React(?:\.js)?(?![A-Za-z0-9-])'),
    packages: const {'react', '@astrojs/react'},
  ),
  (
    label: 'Preact',
    pattern: RegExp(
      r'(?<![A-Za-z0-9-])Preact(?![A-Za-z0-9-])',
      caseSensitive: false,
    ),
    packages: const {'preact', '@astrojs/preact'},
  ),
  (
    label: 'Vue',
    pattern: RegExp(r'(?<![A-Za-z0-9-])Vue(?:\.js)?(?![A-Za-z0-9-])'),
    packages: const {'vue', '@astrojs/vue'},
  ),
  (
    label: 'Svelte',
    pattern: RegExp(
      r'(?<![A-Za-z0-9-])Svelte(?![A-Za-z0-9-])',
      caseSensitive: false,
    ),
    packages: const {'svelte', '@astrojs/svelte'},
  ),
  (
    label: 'SolidJS',
    pattern: RegExp(
      r'(?<![A-Za-z0-9-])Solid\.?JS(?![A-Za-z0-9-])',
      caseSensitive: false,
    ),
    packages: const {'solid-js', '@astrojs/solid-js'},
  ),
  (
    label: 'Alpine.js',
    pattern: RegExp(
      r'(?<![A-Za-z0-9-])Alpine\.js(?![A-Za-z0-9-])',
      caseSensitive: false,
    ),
    packages: const {'alpinejs', '@astrojs/alpinejs'},
  ),
  (
    label: 'MDX',
    pattern: RegExp(r'(?<![A-Za-z0-9-])MDX(?![A-Za-z0-9-])'),
    packages: const {'@astrojs/mdx'},
  ),
  (
    label: 'Mermaid',
    pattern: RegExp(
      r'(?<![A-Za-z0-9-])Mermaid(?![A-Za-z0-9-])',
      caseSensitive: false,
    ),
    packages: const {'mermaid', 'rehype-mermaid'},
  ),
];

final _astroMajorVersionPattern = RegExp(
  r'(?<![A-Za-z0-9_-])'
  r'(?:\*\*|\*|__|_|`)?'
  r'(?:\[(?:\*\*|\*|__|_|`)?Astro(?:\*\*|\*|__|_|`)?\]\([^)]*\)|Astro)'
  r'(?:\*\*|\*|__|_|`)?'
  r'(?![A-Za-z0-9_-])'
  r'[ \t]+'
  r'(?:\*\*|\*|__|_|`)?'
  r'v?(\d+)(?:\.(?:\d+|x))*'
  r'(?:\*\*|\*|__|_|`)?'
  r'(?![A-Za-z0-9_])',
  caseSensitive: false,
);

int? _parsePackageMajorVersion(String spec) {
  final match = RegExp(r'^[~^>=<\s]*v?(\d+)(?:\.|\b)').firstMatch(spec.trim());
  return match == null ? null : int.tryParse(match.group(1)!);
}

String _markdownProseOnly(String text) {
  final kept = <String>[];
  String? fenceChar;
  var fenceLen = 0;
  var fenceLang = '';
  for (final rawLine in text.split('\n')) {
    final line = rawLine.replaceFirst(RegExp(r'\r$'), '');
    if (fenceChar != null) {
      final close = RegExp(
        '^\\s*${RegExp.escape(fenceChar)}{$fenceLen,}\\s*\$',
      );
      if (close.hasMatch(line)) {
        fenceChar = null;
        fenceLen = 0;
        fenceLang = '';
        continue;
      }
      if (fenceLang != 'markdown' && fenceLang != 'md') continue;
    } else {
      final open = _placeholderFenceOpen.firstMatch(line);
      if (open != null) {
        final marker = open.group(1)!;
        final info = open.group(2)!;
        if (!(marker.startsWith('`') && info.contains('`'))) {
          fenceChar = marker[0];
          fenceLen = marker.length;
          final trimmed = info.trim();
          fenceLang = trimmed.isEmpty
              ? ''
              : trimmed.split(RegExp(r'\s+')).first.toLowerCase();
          continue;
        }
      }
    }
    kept.add(line);
  }
  return kept.join('\n');
}

/// Returns violations when `website/README.md` drifts from `website/package.json`:
/// any stated Astro major version must match `astro` in `package.json`, and
/// claimed frameworks must exist in `dependencies` or `devDependencies`.
List<String> websiteReadmeStackViolations(
  String readmeText,
  String packageJsonText, {
  String readmePath = 'website/README.md',
  String packageJsonPath = 'website/package.json',
}) {
  final Object? decoded;
  try {
    decoded = jsonDecode(packageJsonText);
  } on FormatException catch (e) {
    return ['$packageJsonPath: invalid JSON (${e.message})'];
  }
  if (decoded is! Map<String, dynamic>) {
    return ['$packageJsonPath: expected a JSON object'];
  }

  final deps = <String, String>{};
  for (final section in const ['dependencies', 'devDependencies']) {
    final raw = decoded[section];
    if (raw is! Map) continue;
    for (final entry in raw.entries) {
      final key = entry.key;
      final value = entry.value;
      if (key is String && value is String) {
        deps[key] = value;
      }
    }
  }

  final errors = <String>[];
  final prose = _markdownProseOnly(readmeText);

  final astroSpec = deps['astro'];
  if (astroSpec != null) {
    final astroMajor = _parsePackageMajorVersion(astroSpec);
    if (astroMajor == null) {
      errors.add(
        '$packageJsonPath: could not parse astro major version from '
        '"$astroSpec"',
      );
    } else {
      final reportedVersions = <String>{};
      for (final match in _astroMajorVersionPattern.allMatches(prose)) {
        final foundMajor = int.parse(match.group(1)!);
        final token = match.group(0)!;
        if (foundMajor != astroMajor && reportedVersions.add(token)) {
          errors.add(
            '$readmePath: stale Astro major version "$token" '
            '($packageJsonPath declares astro "$astroSpec", major $astroMajor)',
          );
        }
      }
    }
  }

  for (final rule in _websiteFrameworkRules) {
    if (!rule.pattern.hasMatch(prose)) continue;
    if (!rule.packages.any(deps.containsKey)) {
      final expected = (rule.packages.toList()..sort()).join(', ');
      errors.add(
        '$readmePath: mentions ${rule.label}, which is not in '
        '$packageJsonPath dependencies/devDependencies '
        '(expected one of: $expected)',
      );
    }
  }

  return errors;
}

final _publishPhasePattern = RegExp(
  r'(?:publish\.yml\b[^\n]*\bPhase\s+\d+\b|\bPhase\s+\d+\b[^\n]*publish\.yml\b|'
  r'\bpublish(?:es|ing|ed)?\b[^\n.]*\bPhase\s+\d+\b)',
  caseSensitive: false,
);

/// Rejects docs that hard-code `publish.yml` phase numbers; `.github/workflows/publish.yml`
/// and `tool/workflow_duplication_test.dart` own the publish DAG.
List<String> publishPhaseProseViolations(String path, String text) {
  final errors = <String>[];
  final lines = text.split('\n');
  for (var i = 0; i < lines.length; i++) {
    if (!_publishPhasePattern.hasMatch(lines[i])) continue;
    errors.add(
      '$path:${i + 1}: hard-codes a `publish.yml` phase number — reference '
      '`.github/workflows/publish.yml` (verified by '
      '`tool/workflow_duplication_test.dart`) instead of repeating phase '
      'numbers',
    );
  }
  return errors;
}

Future<void> main(List<String> args) async {
  if (args.contains('--fix')) {
    for (final path in googleCountPages) {
      final file = File(path);
      if (!file.existsSync()) continue;
      final text = file.readAsStringSync();
      final fixed = fixGoogleCounts(text);
      if (fixed != text) {
        file.writeAsStringSync(fixed);
        print('fixed catalog counts: $path');
      }
    }
    final page = File(bumpSchedulePage);
    if (page.existsSync()) {
      final text = page.readAsStringSync();
      try {
        final fixed = fixBumpSchedule(text, bumpLanes);
        if (fixed != text) {
          page.writeAsStringSync(fixed);
          print('fixed bump schedule: $bumpSchedulePage');
        }
      } on FormatException catch (e) {
        print('$bumpSchedulePage: ${e.message}');
      }
    }
  }
  final errors = <String>[];

  final workspace = _workspaceVersion();
  final minor = workspace.minor;
  print(
    'Workspace minor: 0.$minor.x (from packages/terradart_core/pubspec.yaml)',
  );

  final lanes = parseWrapLanes(File(providersPath).readAsStringSync());
  final providerPages = _providerPages();
  final staleChecked = <String>{
    ...kNoStaleVersionLineFiles,
    ...providerPages,
    ..._cookbookReadmes(),
  };

  final mustContainByPath = <String, List<String>>{
    'README.md': [curatedCatalogPhrase, catalogEntriesPhrase],
    'CONTRIBUTING.md': [curatedCatalogPhrase],
    'packages/terradart_google/README.md': [curatedCatalogPhrase],
  };
  for (final path in caretMinorDocFiles(lanes)) {
    _checkCaretMinor(
      errors,
      minor,
      path,
      mustContain: mustContainByPath[path] ?? const [],
      checkStaleCarets: !staleChecked.contains(path),
    );
  }
  _checkPhrase(
    errors,
    'website/src/content/docs/docs/coverage/google.md',
    '$curatedFactoryCount curated resource factories + $dataSourceCatalogPhrase',
    '($catalogEntryCount catalog entries)',
  );
  for (final page in staleChecked) {
    _checkNoStaleVersionLine(errors, minor, page);
  }
  for (final page in providerPages) {
    _checkCaretMinor(errors, minor, page);
  }
  final betaLane = lanes.firstWhere((lane) => lane.name == 'google-beta');
  final betaResourceCount = parseCatalogEntries(
    File(
      '${betaLane.outputPackage}/lib/src/_catalog.g.dart',
    ).readAsStringSync(),
  ).where((entry) => entry.kind == 'resource').length;
  for (final path in kGoogleBetaCountFiles) {
    final file = File(path);
    if (!file.existsSync()) {
      errors.add('Missing file: $path');
      continue;
    }
    errors.addAll(
      betaCatalogCountViolations(
        path,
        file.readAsStringSync(),
        betaResourceCount,
      ),
    );
  }
  for (final page in [
    'README.md',
    'packages/terradart_migrate/README.md',
    'website/src/content/docs/docs/migrate-from-hcl.md',
  ]) {
    _checkPhrase(errors, page, migrateInstallPhrase);
  }
  _checkPhrase(
    errors,
    'website/src/content/docs/docs/index.md',
    '/docs/migrate-from-hcl/',
  );
  for (final lane in exactPinLanes) {
    _checkNoExactPinCopies(errors, lane);
  }
  _checkCopyPasteConstraints(errors);
  _checkBumpSchedule(errors);
  _checkWebsiteReadmeStack(errors);
  for (final path in {
    ..._proseFiles(),
    if (File('RELEASE.md').existsSync()) 'RELEASE.md',
  }) {
    errors.addAll(
      publishPhaseProseViolations(path, File(path).readAsStringSync()),
    );
  }
  final branches = existingGitBranches();
  for (final path in placeholderDocFiles()) {
    errors.addAll(
      stalePlaceholderViolations(
        path,
        File(path).readAsStringSync(),
        existingBranches: branches,
      ),
    );
  }
  for (final template in [
    '.github/ISSUE_TEMPLATE/bug.yml',
    '.github/ISSUE_TEMPLATE/feature.yml',
    '.github/ISSUE_TEMPLATE/question.yml',
  ]) {
    _checkCaretMinor(errors, minor, template);
  }

  for (final example in quickstartSlugs()) {
    final path = 'examples/$example/pubspec.yaml';
    final pubspec = File(path);
    if (!pubspec.existsSync()) continue;
    final text = pubspec.readAsStringSync();
    final depErrors = pubspecTerradartCaretViolations(
      path,
      text,
      minor,
      allowPrerelease: workspace.isPrerelease,
    );
    if (depErrors.isNotEmpty) {
      errors.addAll(depErrors);
    } else if (!text.contains('^0.$minor.')) {
      errors.add('$path: expected caret ^0.$minor.N');
    }
  }

  for (final path in _cookbookPubspecs()) {
    final text = File(path).readAsStringSync();
    errors.addAll(
      pubspecTerradartCaretViolations(
        path,
        text,
        minor,
        allowPrerelease: workspace.isPrerelease,
      ),
    );
  }

  for (final readme in _exampleReadmes()) {
    final text = File(readme).readAsStringSync();
    errors.addAll(exampleReadmeVersionViolations(readme, text, minor));
  }

  if (errors.isEmpty) {
    print('check_docs_consistency: OK');
    exit(0);
  }
  stderr.writeln('check_docs_consistency: FAILED');
  for (final e in errors) {
    stderr.writeln('  - $e');
  }
  exit(1);
}

({int minor, bool isPrerelease}) _workspaceVersion() {
  final pubspec = File(
    'packages/terradart_core/pubspec.yaml',
  ).readAsStringSync();
  final match = RegExp(
    r'^version:\s*0\.(\d+)\.\d+(-[0-9A-Za-z.-]+)?',
    multiLine: true,
  ).firstMatch(pubspec);
  if (match == null) {
    stderr.writeln(
      'Could not parse packages/terradart_core/pubspec.yaml version',
    );
    exit(2);
  }
  return (
    minor: int.parse(match.group(1)!),
    isPrerelease: match.group(2) != null,
  );
}

void _checkBumpSchedule(List<String> errors) {
  final file = File(bumpSchedulePage);
  if (!file.existsSync()) {
    errors.add('Missing file: $bumpSchedulePage');
    return;
  }
  final text = file.readAsStringSync();
  final String fixed;
  try {
    fixed = fixBumpSchedule(text, bumpLanes);
  } on FormatException catch (e) {
    errors.add('$bumpSchedulePage: ${e.message}');
    return;
  }
  if (fixed != text) {
    errors.add(
      '$bumpSchedulePage: the bump-schedule table differs from '
      'tool/providers.yaml; run dart tool/check_docs_consistency.dart --fix',
    );
  }
}

void _checkWebsiteReadmeStack(List<String> errors) {
  const readmePath = 'website/README.md';
  const packageJsonPath = 'website/package.json';
  final readmeFile = File(readmePath);
  final packageJsonFile = File(packageJsonPath);
  if (!readmeFile.existsSync()) {
    errors.add('Missing file: $readmePath');
    return;
  }
  if (!packageJsonFile.existsSync()) {
    errors.add('Missing file: $packageJsonPath');
    return;
  }
  errors.addAll(
    websiteReadmeStackViolations(
      readmeFile.readAsStringSync(),
      packageJsonFile.readAsStringSync(),
      readmePath: readmePath,
      packageJsonPath: packageJsonPath,
    ),
  );
}

void _checkPhrase(
  List<String> errors,
  String path,
  String phrase, [
  String? phrase2,
  String? phrase3,
  String? phrase4,
]) {
  final file = File(path);
  if (!file.existsSync()) {
    errors.add('Missing file: $path');
    return;
  }
  final text = file.readAsStringSync();
  for (final p in [phrase, phrase2, phrase3, phrase4]) {
    if (p != null && !text.contains(p)) {
      errors.add('$path: expected phrase "$p"');
    }
  }
}

List<String> _providerPages() => [
  for (final f in Directory(
    'website/src/content/docs/docs/providers',
  ).listSync().whereType<File>())
    if (f.path.endsWith('.md') || f.path.endsWith('.mdx')) f.path,
]..sort();

void _checkNoStaleVersionLine(List<String> errors, int minor, String path) {
  final file = File(path);
  if (!file.existsSync()) {
    errors.add('Missing file: $path');
    return;
  }
  final text = file.readAsStringSync();
  final reported = <String>{};
  for (final match in RegExp(r'\b0\.(\d+)\.x\b').allMatches(text)) {
    final found = int.parse(match.group(1)!);
    if (found != minor && reported.add('0.$found.x')) {
      errors.add(
        '$path: stale version line "0.$found.x" (current minor is 0.$minor.x)',
      );
    }
  }
  for (final match in RegExp(r'\^0\.(\d+)\.\d+\b').allMatches(text)) {
    final found = int.parse(match.group(1)!);
    if (found < minor && reported.add(match.group(0)!)) {
      errors.add(
        '$path: stale caret "${match.group(0)}" (current minor is '
        '^0.$minor.0)',
      );
    }
  }
}

void _checkCaretMinor(
  List<String> errors,
  int minor,
  String path, {
  List<String> mustContain = const [],
  bool checkStaleCarets = false,
}) {
  final file = File(path);
  if (!file.existsSync()) {
    errors.add('Missing file: $path');
    return;
  }
  final text = file.readAsStringSync();
  final caret = '^0.$minor.0';
  if (!text.contains('^0.$minor.')) {
    if (path.endsWith('.yml')) {
      if (!text.contains('0.$minor')) {
        errors.add('$path: expected reference to 0.$minor.x line');
      }
    } else {
      errors.add('$path: expected $caret (or ^0.$minor.N patch caret)');
    }
  }
  if (checkStaleCarets) {
    errors.addAll(exampleReadmeVersionViolations(path, text, minor));
  }
  for (final phrase in mustContain) {
    if (!text.contains(phrase)) {
      errors.add('$path: expected phrase "$phrase"');
    }
  }
}

void _checkNoExactPinCopies(List<String> errors, ExactPinLane lane) {
  final phrases = lane.stalePhrases;
  for (final path in _proseFiles()) {
    final lines = File(path).readAsLinesSync();
    for (var i = 0; i < lines.length; i++) {
      for (final phrase in phrases) {
        final match = phrase.firstMatch(lines[i]);
        if (match == null) continue;
        errors.add(
          '$path:${i + 1}: "${match.group(0)}" copies the ${lane.package} '
          'pin or catalog count; name `${lane.pinConstant}` or say "at the '
          'current pin" instead',
        );
      }
    }
  }
}

void _checkCopyPasteConstraints(List<String> errors) {
  final caretX = RegExp(r'\^\d+\.\d+\.x\b');
  final fence = RegExp(r'^\s*```+\s*(\w*)');
  final dependency = RegExp(r'^\s*#?\s*terradart_\w+:\s*([^\s#`]+)');
  final install = RegExp(r'dart install terradart_\w+@([^\s`]+)');
  final files = {
    ..._proseFiles(),
    ..._filesUnder('skills', (p) => p.endsWith('.md')),
    ..._filesUnder('cookbook', (p) => p.endsWith('README.md')),
    ..._filesUnder('packages', (p) => p.contains('/example/')),
    ..._filesUnder('.github/ISSUE_TEMPLATE', (p) => p.endsWith('.yml')),
  }.where((p) => !p.endsWith('CHANGELOG.md') && !p.endsWith('MIGRATING.md'));
  for (final path in files.toList()..sort()) {
    final lines = File(path).readAsLinesSync();
    String? fenceLang;
    for (var i = 0; i < lines.length; i++) {
      final line = lines[i];
      final where = '$path:${i + 1}';
      final open = fence.firstMatch(line);
      if (open != null) {
        fenceLang = fenceLang == null ? open.group(1)! : null;
        continue;
      }
      final caret = caretX.firstMatch(line);
      if (caret != null) {
        errors.add(
          '$where: "${caret.group(0)}" is not a pub version constraint '
          '(`dart pub get` rejects it); write '
          '"${caret.group(0)!.replaceFirst(RegExp(r'x$'), '0')}"',
        );
        continue;
      }
      final constraints = [
        if (fenceLang == 'yaml') dependency.firstMatch(line)?.group(1),
        install.firstMatch(line)?.group(1),
      ].nonNulls;
      for (final constraint in constraints) {
        try {
          VersionConstraint.parse(constraint);
        } on FormatException catch (e) {
          errors.add(
            '$where: "$constraint" is not a pub version constraint '
            '(${e.message})',
          );
        }
      }
    }
  }
}

List<String> _filesUnder(String root, bool Function(String) keep) {
  final d = Directory(root);
  if (!d.existsSync()) return const [];
  final out = <String>[];
  for (final f in d.listSync(recursive: true).whereType<File>()) {
    final normalized = f.path.replaceAll(r'\', '/');
    if (!normalized.contains('/.dart_tool/') &&
        !normalized.contains('/build/') &&
        !normalized.contains('/tf-out/') &&
        keep(normalized)) {
      out.add(normalized);
    }
  }
  return out;
}

List<String> _proseFiles() {
  final files = <String>[
    for (final name in [
      'README.md',
      'AGENTS.md',
      'CONTEXT.md',
      'CONTRIBUTING.md',
      'SECURITY.md',
    ])
      if (File(name).existsSync()) name,
  ];
  for (final dir in ['packages', 'examples']) {
    for (final entry in Directory(dir).listSync().whereType<Directory>()) {
      for (final name in ['README.md', 'pubspec.yaml']) {
        final f = File('${entry.path}/$name');
        if (f.existsSync()) files.add(f.path);
      }
    }
  }
  void under(String root, bool Function(String) keep) {
    final d = Directory(root);
    if (!d.existsSync()) return;
    for (final f in d.listSync(recursive: true).whereType<File>()) {
      if (keep(f.path)) files.add(f.path);
    }
  }

  under(
    'packages/terradart_codegen/lib/src/codegen/barrels',
    (p) => p.endsWith('.yaml'),
  );
  under('.agents/skills', (p) => p.endsWith('.md'));
  under(
    'website/src',
    (p) =>
        !p.startsWith('website/src/content/docs/docs/coverage/') &&
        (p.endsWith('.md') || p.endsWith('.mdx') || p.endsWith('.astro')),
  );
  return files..sort();
}

List<String> _cookbookPubspecs() =>
    _filesUnder('cookbook', (p) => p.endsWith('/pubspec.yaml'))..sort();

List<String> _cookbookReadmes() {
  final dir = Directory('cookbook');
  if (!dir.existsSync()) return const [];
  return [
    for (final entry in dir.listSync().whereType<Directory>())
      if (File('${entry.path}/README.md').existsSync())
        '${entry.path}/README.md',
  ]..sort();
}

List<String> _exampleReadmes() {
  return Directory('examples')
      .listSync()
      .whereType<Directory>()
      .map((d) => '${d.path}/README.md')
      .where((p) => File(p).existsSync())
      .toList();
}
