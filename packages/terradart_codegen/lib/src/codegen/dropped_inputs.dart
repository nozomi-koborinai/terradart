import '../ir/nested_block.dart';
import '../ir/provider_schema_ir.dart';
import '../ir/resource_def.dart';
import 'constructor_params.dart';
import 'hand_sealed_groups.dart';
import 'override_linter.dart';
import 'wrapper_overrides/wrapper_override.dart';
import 'wrapper_overrides/yaml_loader.dart';

const droppedInputDebtPrefix = 'awaiting-decision:';

/// `<lint key>.<input>` → reason.
typedef DroppedInputDebt = Map<String, String>;

/// The settable top-level inputs of [def] that no constructor parameter of its
/// factory writes, in schema order.
///
/// Settable is what the constructor takes without a `paramOrder`, so
/// `tags_all`, `timeouts` and computed-only inputs never count.
List<String> droppedInputs(ResourceDef def, WrapperOverride override) {
  final settable = switch (override.kind) {
    WrapperOverrideKind.resource => orderedConstructorParams(def, null),
    WrapperOverrideKind.dataSource => orderedDataSourceConstructorParams(
      def,
      null,
    ),
  };
  final slots = override.customSlots ?? const {};
  final params = override.paramOrder ?? settable;
  final written = override.argMapOrder ?? params;
  final reached = {
    for (final name in params)
      if (!slots.containsKey(name) && written.contains(name)) name,
    ...customSlotInputs(override),
  };
  final outputOnly = {
    for (final block in def.root.nestedBlocks)
      if (_isOutputOnly(block)) block.name,
  };
  return [
    for (final name in settable)
      if (!reached.contains(name) && !outputOnly.contains(name)) name,
  ];
}

// An SDKv2 schema cannot mark a block computed, so an output-only block looks
// settable until its leaves are read. A block with no fields at all is a
// marker the caller sets.
bool _isOutputOnly(NestedBlockDef block) {
  final BlockDef(:attributes, :nestedBlocks) = block.block;
  return (attributes.isNotEmpty || nestedBlocks.isNotEmpty) &&
      attributes.every((a) => a.constraints.computedOnly) &&
      nestedBlocks.every((b) => b.constraints.computedOnly || _isOutputOnly(b));
}

/// Lint key → dropped inputs, for every override of a lane that drops one.
///
/// A type absent from [ir] is left to `wrap`, which fails on it.
Map<String, List<String>> laneDroppedInputs(
  LoadedOverrides loaded,
  ProviderSchemaIR ir,
) => {
  for (final (kind, defs) in [
    (WrapperOverrideKind.resource, ir.resources),
    (WrapperOverrideKind.dataSource, ir.dataSources),
  ])
    for (final MapEntry(key: type, value: override) in loaded.of(kind).entries)
      if (defs[type] case final def?)
        if (droppedInputs(def, override) case final inputs
            when inputs.isNotEmpty)
          loaded.lintKey(type, kind): inputs,
};

/// The override a `<lint key>.<input>` ledger key names, and its input (empty
/// when the key names none).
({String type, String input}) splitDroppedInputKey(String key) {
  final dot = key.lastIndexOf('.');
  return dot < 0
      ? (type: key, input: '')
      : (type: key.substring(0, dot), input: key.substring(dot + 1));
}

/// Fails each input of [dropped] that [debt] does not list, and each [debt]
/// line of a [laneKeys] override that names no dropped input.
List<LintViolation> lintDroppedInputs(
  Map<String, List<String>> dropped, {
  required Set<String> laneKeys,
  required DroppedInputDebt debt,
}) => [
  for (final MapEntry(key: type, value: inputs) in dropped.entries)
    for (final input in inputs)
      if (!debt.containsKey('$type.$input'))
        LintViolation(
          tfType: type,
          rule: 'input-not-in-constructor',
          detail:
              'the provider schema takes "$input", but no constructor '
              'parameter writes it, so a caller cannot set it. Add "$input" '
              'to paramOrder (and argMapOrder when set), or record why it '
              'stays out as `$type.$input: <reason>` in '
              'tool/dropped_input_debt.yaml.',
        ),
  for (final key in debt.keys)
    if (splitDroppedInputKey(key) case (:final type, :final input)
        when laneKeys.contains(type) &&
            !(dropped[type] ?? const []).contains(input))
      LintViolation(
        tfType: type,
        rule: 'dropped-input-debt-stale',
        detail:
            'the "$key" line in tool/dropped_input_debt.yaml names no dropped '
            'input: the constructor writes it, or the provider schema no '
            'longer takes it. Delete the line.',
      ),
];

/// [debt] after a regenerate of the lane whose overrides are [laneKeys]: every
/// input of [dropped] has a line ([reason] when it is new), a lane line that
/// names no dropped input is gone, and so is a line whose override no other
/// lane has ([ownedElsewhere]), which a removed type leaves behind.
DroppedInputDebt syncDroppedInputDebt(
  DroppedInputDebt debt, {
  required Map<String, List<String>> dropped,
  required Set<String> laneKeys,
  required bool Function(String type) ownedElsewhere,
  required String reason,
}) => {
  for (final MapEntry(:key, :value) in debt.entries)
    if (splitDroppedInputKey(key) case (
      :final type,
      input: _,
    ) when !laneKeys.contains(type) && ownedElsewhere(type))
      key: value,
  for (final MapEntry(key: type, value: inputs) in dropped.entries)
    for (final input in inputs) '$type.$input': debt['$type.$input'] ?? reason,
};

String renderDroppedInputDebt(DroppedInputDebt debt) => [
  _header,
  for (final key in debt.keys.toList()..sort()) '$key: ${debt[key]}\n',
].join();

const _header = '''
# Settable provider inputs that no constructor parameter writes.
#
# Each line is `<override>.<input>: reason`, where <override> is the Terraform
# type, or `data.<type>` for a data source whose type is also a resource.
# `terradart lint-override` fails on a dropped input without a line here and on
# a stale line (the constructor writes the input, or the schema lost it).
#
# To expose an input, add it to the override's `paramOrder`, re-run `wrap` and
# delete its line. To keep it out for good, replace `awaiting-decision:` with
# the reason.
#
# The regenerate of a schema bump (`tool/wrap_lanes.dart --gate regen`) writes
# an `awaiting-decision:` line for each input the new provider version adds
# that the override does not list, so the bump still opens its PR, and deletes
# stale lines. It rewrites this file as this header and the sorted lines.
# `tool/release_ledger_check.dart` reports the `awaiting-decision:` lines.
''';
