import 'dart:io';
import 'dart:isolate';

import 'package:args/command_runner.dart';
import 'package:meta/meta.dart';
import 'package:path/path.dart' as p;
import 'package:yaml/yaml.dart';

import '../codegen/dropped_inputs.dart';
import '../codegen/override_linter.dart';
import '../codegen/wrapper_overrides/_registry.dart';
import '../codegen/wrapper_overrides/wrapper_override.dart';
import '../codegen/wrapper_overrides/yaml_loader.dart';
import '../parser/mm_yaml_parser.dart';
import '../parser/schema_parser.dart';
import 'exit_codes.dart';

class LintOverrideCommand extends Command<int> {
  LintOverrideCommand() {
    argParser
      ..addOption(
        'dir',
        help:
            'Override-YAML directory to lint. Defaults to the bundled '
            'package:terradart_codegen registry.',
        valueHelp: 'DIR',
      )
      ..addOption(
        'source',
        help:
            'Directory of the lane\'s schema.json (`wrap --source`), which '
            'the dropped-input rule reads. Defaults to '
            'test/fixtures/wrap/source for the bundled registry; with --dir '
            'and no --source the rule does not run.',
        valueHelp: 'DIR',
      )
      ..addOption(
        'mm-dir',
        help:
            'MM YAML fixture directory for phase-2 lint rules. Defaults to '
            'test/fixtures/wrap/source/mm beside the bundled override root.',
        valueHelp: 'DIR',
      )
      ..addOption(
        'generated',
        help:
            'The lane\'s generated wrapper directory (`wrap --output`). '
            'Types the migration-shape rules cannot find in a prelude '
            'resolve against the derived helpers and enums declared there.',
        valueHelp: 'DIR',
      );
  }

  @override
  String get name => 'lint-override';

  @override
  String get description =>
      'Lint wrapper override YAML for dead/conflicting derive-gate config.';

  @override
  Future<int> run() async {
    final dirArg = argResults!['dir'] as String?;
    final sourceArg = argResults!['source'] as String?;
    final mmDirArg = argResults!['mm-dir'] as String?;
    final generatedArg = argResults!['generated'] as String?;

    final String rootDir;
    if (dirArg != null && dirArg.isNotEmpty) {
      rootDir = dirArg;
    } else {
      final uri = await Isolate.resolvePackageUri(
        Uri.parse(
          'package:terradart_codegen/src/codegen/wrapper_overrides/yaml/',
        ),
      );
      if (uri == null) {
        stderr.writeln(
          'terradart lint-override: could not resolve the bundled '
          'package:terradart_codegen yaml root.',
        );
        return CliExitCodes.software;
      }
      rootDir = uri.toFilePath();
    }

    final LoadedOverrides loaded;
    try {
      loaded = loadWrapperOverrides(rootDir: rootDir);
    } on StateError catch (e) {
      stderr.writeln('terradart lint-override: $e');
      return CliExitCodes.dataError;
    }
    final bundled = dirArg == null || dirArg.isEmpty;
    final sourceDir = sourceArg != null && sourceArg.isNotEmpty
        ? sourceArg
        : bundled
        ? p.dirname(defaultMmFixtureDirForOverrideRoot(rootDir))
        : null;
    final mmDir = (mmDirArg != null && mmDirArg.isNotEmpty)
        ? mmDirArg
        : defaultMmFixtureDirForOverrideRoot(rootDir);
    final lintBag = loaded.asLintMap();
    final mmByType = loadMmFixtures(mmDir, lintBag.keys);
    final debt = laneLedgerEntries(
      _loadLedger(exactlyOneLintDebtPathForOverrideRoot(rootDir)),
      lintBag.keys,
    );
    if (debt.isNotEmpty) {
      stderr.writeln(
        'lint-override: tool/exactly_one_lint_debt.yaml must stay empty; '
        'every exclusive group is one sealed argument:',
      );
      for (final tf in debt.keys) {
        stderr.writeln(
          '  $tf (seal it with deriveExactlyOne, or give the reason in the '
          'override\'s unsealedGroups)',
        );
      }
      return CliExitCodes.dataError;
    }
    final migrateContext = preludeShapeContext(
      lintBag,
      emitted: generatedArg == null
          ? const []
          : [
              for (final f in Directory(generatedArg).listSync(recursive: true))
                if (f is File && f.path.endsWith('.dart')) f.readAsStringSync(),
            ],
    );
    final migrateDebt = laneLedgerEntries(
      _loadLedger(migrateManifestDebtPathForOverrideRoot(rootDir)),
      lintBag.keys,
    );
    final staleMigrateDebt = staleMigrateManifestDebt(
      lintBag,
      context: migrateContext,
      debt: migrateDebt.keys.toSet(),
    );
    if (staleMigrateDebt.isNotEmpty) {
      stderr.writeln(
        'lint-override: stale tool/migrate_manifest_debt.yaml entries:',
      );
      for (final tf in staleMigrateDebt) {
        stderr.writeln(
          '  $tf (override no longer violates migrate-shape-underivable)',
        );
      }
      return CliExitCodes.dataError;
    }
    final backlog = _loadCurationBacklog(
      curationBacklogPathForOverrideRoot(rootDir),
    );
    final violations = lintOverrides(
      lintBag,
      mmByType: mmByType,
      migrate: MigrateShapeLintInput(
        context: migrateContext,
        debt: migrateDebt.keys.toSet(),
      ),
      rawSources: loaded.rawSourcesAsLintMap(),
      curationBacklog: backlogLintKeysFor(loaded, backlog),
    );
    if (sourceDir == null) {
      stdout.writeln(
        'lint-override: no --source; the dropped-input rule did not run.',
      );
    } else {
      final schema = File(p.join(sourceDir, 'schema.json'));
      if (!schema.existsSync()) {
        stderr.writeln('lint-override: ${schema.path} not found.');
        return CliExitCodes.dataError;
      }
      violations.addAll(
        lintDroppedInputs(
          laneDroppedInputs(
            loaded,
            const SchemaJsonParser().parseString(schema.readAsStringSync()),
          ),
          laneKeys: lintBag.keys.toSet(),
          debt: _loadLedger(droppedInputDebtPathForOverrideRoot(rootDir)),
        ),
      );
    }

    if (violations.isEmpty) {
      stdout.writeln('lint-override: ${loaded.length} overrides clean.');
      return CliExitCodes.success;
    }

    stderr.writeln('lint-override: ${violations.length} violation(s):');
    for (final v in violations) {
      stderr.writeln('  ${v.tfType}: [${v.rule}] ${v.detail}');
    }
    return CliExitCodes.dataError;
  }
}

@visibleForTesting
String defaultMmFixtureDirForOverrideRoot(String overrideYamlRoot) {
  final codegenPackageRoot = p.normalize(
    p.join(overrideYamlRoot, '..', '..', '..', '..', '..'),
  );
  return p.join(codegenPackageRoot, 'test', 'fixtures', 'wrap', 'source', 'mm');
}

const lintDebtLedgerFileNames = [
  'exactly_one_lint_debt.yaml',
  'migrate_manifest_debt.yaml',
];

String? lintDebtToolDirForOverrideRoot(String overrideYamlRoot) {
  final parts = p.split(p.normalize(p.absolute(overrideYamlRoot)));
  final i = parts.lastIndexOf('wrapper_overrides');
  const codegenPath = [
    'packages',
    'terradart_codegen',
    'lib',
    'src',
    'codegen',
  ];
  if (i < codegenPath.length) return null;
  final above = parts.sublist(i - codegenPath.length, i);
  for (var k = 0; k < codegenPath.length; k++) {
    if (above[k] != codegenPath[k]) return null;
  }
  return p.joinAll([...parts.take(i - codegenPath.length), 'tool']);
}

String? exactlyOneLintDebtPathForOverrideRoot(String overrideYamlRoot) =>
    _ledgerPath(overrideYamlRoot, lintDebtLedgerFileNames[0]);

String? migrateManifestDebtPathForOverrideRoot(String overrideYamlRoot) =>
    _ledgerPath(overrideYamlRoot, lintDebtLedgerFileNames[1]);

/// Keyed by input rather than by override, so not in [lintDebtLedgerFileNames].
const droppedInputDebtFileName = 'dropped_input_debt.yaml';

String? droppedInputDebtPathForOverrideRoot(String overrideYamlRoot) =>
    _ledgerPath(overrideYamlRoot, droppedInputDebtFileName);

String? curationBacklogPathForOverrideRoot(String overrideYamlRoot) =>
    _ledgerPath(overrideYamlRoot, 'curation_backlog.yaml');

String? _ledgerPath(String overrideYamlRoot, String fileName) {
  final toolDir = lintDebtToolDirForOverrideRoot(overrideYamlRoot);
  return toolDir == null ? null : p.join(toolDir, fileName);
}

typedef CurationBacklog = ({Set<String> resources, Set<String> dataSources});

const CurationBacklog emptyCurationBacklog = (
  resources: <String>{},
  dataSources: <String>{},
);

CurationBacklog _loadCurationBacklog(String? path) =>
    path == null ? emptyCurationBacklog : loadCurationBacklog(path);

CurationBacklog loadCurationBacklog(String path) {
  final file = File(path);
  if (!file.existsSync()) return emptyCurationBacklog;
  final doc = loadYaml(file.readAsStringSync());
  if (doc is! YamlMap) return emptyCurationBacklog;
  final raw = doc['entries'];
  if (raw is! YamlList) return emptyCurationBacklog;
  final resources = <String>{};
  final dataSources = <String>{};
  for (final item in raw) {
    if (item is! YamlMap) continue;
    final resource = item['resource'];
    if (resource is String && resource.isNotEmpty) resources.add(resource);
    final dataSource = item['data_source'];
    if (dataSource is String && dataSource.isNotEmpty) {
      dataSources.add(dataSource);
    }
  }
  return (resources: resources, dataSources: dataSources);
}

Set<String> backlogLintKeysFor(
  LoadedOverrides loaded,
  CurationBacklog backlog,
) => {
  for (final tfType in loaded.resources.keys)
    if (backlog.resources.contains(tfType)) tfType,
  for (final tfType in loaded.dataSources.keys)
    if (backlog.dataSources.contains(tfType))
      loaded.lintKey(tfType, WrapperOverrideKind.dataSource),
};

Map<String, String> _loadLedger(String? path) =>
    path == null ? const {} : loadLintDebtLedger(path);

Map<String, String> laneLedgerEntries(
  Map<String, String> ledger,
  Iterable<String> overrideNames,
) {
  final names = overrideNames.toSet();
  return {
    for (final MapEntry(:key, :value) in ledger.entries)
      if (names.contains(key)) key: value,
  };
}

Map<String, String> loadLintDebtLedger(String path) {
  final file = File(path);
  if (!file.existsSync()) return const {};
  final label = p.join('tool', p.basename(path));
  final entries = <String, String>{};
  for (final raw in file.readAsLinesSync()) {
    final line = raw.trim();
    if (line.isEmpty || line.startsWith('#')) continue;
    final sep = line.indexOf(':');
    if (sep <= 0) {
      throw FormatException('$label: unparsable line "$raw"');
    }
    final name = line.substring(0, sep).trim();
    final reason = line.substring(sep + 1).trim();
    if (reason.isEmpty) {
      throw FormatException('$label: $name needs a reason');
    }
    entries[name] = reason;
  }
  return entries;
}

@visibleForTesting
Map<String, MmResourceOverrides> loadMmFixtures(
  String mmDir,
  Iterable<String> tfTypes,
) {
  const parser = MmYamlParser();
  final out = <String, MmResourceOverrides>{};
  for (final tfType in tfTypes) {
    final file = File(p.join(mmDir, '$tfType.yaml'));
    if (!file.existsSync()) continue;
    out[tfType] = parser.parseString(file.readAsStringSync());
  }
  return out;
}
