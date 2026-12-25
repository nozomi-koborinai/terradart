import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:terradart_codegen/src/cli/lint_override_command.dart';
import 'package:terradart_codegen/src/codegen/dropped_inputs.dart';
import 'package:terradart_codegen/src/codegen/wrapper_overrides/_registry.dart';
import 'package:terradart_codegen/src/parser/schema_parser.dart';

import 'wrap_lanes.dart' show WrapLane;

const droppedInputDebtPath = 'tool/$droppedInputDebtFileName';

/// Brings [droppedInputDebtPath] in line with [lane]'s schema and overrides:
/// each new dropped input gets an `awaiting-decision:` line, so a schema bump
/// passes `lint-override` with the input on record, and stale lines go.
///
/// Returns the keys that changed, `+` for a new line and `-` for a deleted one.
List<String> recordDroppedInputs(
  WrapLane lane,
  List<WrapLane> allLanes,
  String repoRoot,
) {
  final loaded = loadWrapperOverrides(
    rootDir: p.join(repoRoot, lane.overridesRoot),
  );
  final schemaDir = p.join(repoRoot, lane.schemaDir);
  final ir = const SchemaJsonParser().parseString(
    File(p.join(schemaDir, 'schema.json')).readAsStringSync(),
  );
  final version = File(
    p.join(schemaDir, 'provider_version.txt'),
  ).readAsStringSync().trim();
  final otherStems = {
    for (final other in allLanes)
      if (other.name != lane.name)
        for (final file in Directory(
          p.join(repoRoot, other.overridesRoot),
        ).listSync())
          p.basenameWithoutExtension(file.path),
  };

  final ledger = File(p.join(repoRoot, droppedInputDebtPath));
  final before = loadLintDebtLedger(ledger.path);
  final after = syncDroppedInputDebt(
    before,
    dropped: laneDroppedInputs(loaded, ir),
    laneKeys: loaded.asLintMap().keys.toSet(),
    ownedElsewhere: (key) {
      final type = key.replaceFirst(RegExp(r'^data\.'), '');
      return otherStems.contains(type) || otherStems.contains('data_$type');
    },
    reason: '$droppedInputDebtPrefix not exposed at ${lane.source} $version',
  );
  final changed = [
    for (final key in after.keys)
      if (!before.containsKey(key)) '+$key',
    for (final key in before.keys)
      if (!after.containsKey(key)) '-$key',
  ];
  if (changed.isNotEmpty) {
    ledger.writeAsStringSync(renderDroppedInputDebt(after));
  }
  return changed;
}
