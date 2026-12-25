import 'dart:io';

import 'package:yaml/yaml.dart';

const applyGatesPath = 'tool/apply_gated_types.yaml';

final _iamAdjunct = RegExp(r'_iam_(member|binding|policy|audit_config)$');

/// The checked-in list of types a reader cannot apply for free on a plain
/// standalone project.
final class ApplyGates {
  ApplyGates({required this.types, required this.knownViolations})
    : _patterns = {
        for (final pattern in types.keys)
          pattern: RegExp(
            '^${pattern.split('*').map(RegExp.escape).join('.*')}\$',
          ),
      };

  factory ApplyGates.parse(String source) {
    final doc = loadYaml(source) as YamlMap;
    Map<String, String> reasons(Object? map, String at) => {
      for (final MapEntry(:key, :value) in ((map as YamlMap?) ?? {}).entries)
        '$key': value is String && value.trim().isNotEmpty
            ? value.trim()
            : throw FormatException('$applyGatesPath: $at.$key needs a reason'),
    };
    return ApplyGates(
      types: reasons(doc['types'], 'types'),
      knownViolations: {
        for (final MapEntry(:key, :value)
            in ((doc['known_violations'] as YamlMap?) ?? {}).entries)
          '$key': reasons(value, 'known_violations.$key'),
      },
    );
  }

  /// Type pattern to the reason it is gated.
  final Map<String, String> types;

  /// Example to the gated types it already used without the section.
  final Map<String, Map<String, String>> knownViolations;

  final Map<String, RegExp> _patterns;

  /// The pattern that gates [tfType], or null when anyone can apply it.
  String? patternFor(String tfType) {
    final parent = tfType.replaceFirst(_iamAdjunct, '');
    for (final MapEntry(key: pattern, value: regExp) in _patterns.entries) {
      if (regExp.hasMatch(tfType) || regExp.hasMatch(parent)) return pattern;
    }
    return null;
  }
}

/// The body of the README's `## Before you apply` section, or null without
/// one.
String? beforeYouApply(String readme) => RegExp(
  r'^## Before you apply[ \t]*\r?$(.*?)(?=^## |(?![\s\S]))',
  multiLine: true,
  dotAll: true,
).firstMatch(readme)?.group(1)?.trim();

/// Fails when the example [slug] uses a gated type and its [readme] does not
/// say what a reader needs before applying it.
void checkExampleGating({
  required String slug,
  required Map<String, dynamic> synth,
  required String readme,
  required ApplyGates gates,
  required List<String> errors,
}) {
  final section = beforeYouApply(readme);
  if (section != null && section.isEmpty) {
    errors.add(
      'examples/$slug/README.md: the `## Before you apply` section is empty; '
      'say what a reader needs, or pays, to apply this example',
    );
  }
  if (slug.endsWith('_leftover_quickstart') &&
      !(section ?? '').contains('Never apply')) {
    errors.add(
      'examples/$slug/README.md: a coverage stack holds dummy values, so its '
      '`## Before you apply` section must say **Never apply**',
    );
  }

  final used = {
    for (final block in ['resource', 'data'])
      if (synth[block] case final Map<String, dynamic> byType) ...byType.keys,
  };
  final known = gates.knownViolations[slug] ?? const {};
  if (section == null) {
    for (final type in used.toList()..sort()) {
      final pattern = gates.patternFor(type);
      if (pattern == null || known.containsKey(type)) continue;
      errors.add(
        'examples/$slug: $type cannot be applied on a plain standalone '
        'project ($pattern: ${gates.types[pattern]}), and the README has no '
        '`## Before you apply` section. Anyone can apply an example without '
        'that section, so move the type to an example that has one, or to a '
        'new example with one',
      );
    }
  }
  for (final type in known.keys) {
    if (section == null && used.contains(type)) continue;
    errors.add(
      '$applyGatesPath: stale known_violations entry $slug / $type; delete it',
    );
  }
}

/// Fails on an entry of [gates] that names nothing.
void checkApplyGateEntries({
  required ApplyGates gates,
  required Set<String> catalogTypes,
  required Set<String> slugs,
  required List<String> errors,
}) {
  final live = {for (final type in catalogTypes) ?gates.patternFor(type)};
  for (final pattern in gates.types.keys) {
    if (live.contains(pattern)) continue;
    errors.add(
      '$applyGatesPath: $pattern gates no catalog type that an earlier entry '
      'does not gate already; delete it',
    );
  }
  for (final MapEntry(key: slug, value: types)
      in gates.knownViolations.entries) {
    if (!slugs.contains(slug)) {
      errors.add('$applyGatesPath: known_violations names no example: $slug');
    }
    for (final type in types.keys) {
      if (gates.patternFor(type) != null) continue;
      errors.add(
        '$applyGatesPath: known_violations $slug / $type is not gated',
      );
    }
  }
}

const applyTimeDebtPath = 'tool/example_debt_apply_time.yaml';

/// Words of a reason that only matters when someone applies the example.
final _applyTimeReason = RegExp(
  r'never_apply|sweep_only|gcp-cost|apply[-_]smoke|terradart-validate|'
  r'\bskip-(list|noted)|\bappl(y|ied|ies|ying|yable)\b|\bdestroy|'
  r'\bsweep\b|\b40\d\b|\bbill(s|ed|ing)?\b|\bhourly\b|\$\d|\bentitle|'
  r'\borganization\b|\borg-|\bsecond project\b|\bstandalone\b|'
  r'\bbare project\b',
  caseSensitive: false,
);

/// Reasons a machine writes or checks; their text can quote a provider message
/// or a type name.
const _checkedReasons = [
  'iam-adjunct-debt:',
  'awaiting-example:',
  'provider rejected the coverage stack:',
];

bool isApplyTimeReason(String reason) =>
    !_checkedReasons.any(reason.contains) && _applyTimeReason.hasMatch(reason);

/// Compares the entries of [debt] that have an apply-time reason with the
/// [capped] ones.
void checkApplyTimeDebt({
  required Map<String, String> debt,
  required Iterable<String> capped,
  required List<String> errors,
}) {
  final cap = capped.toSet();
  final applyTime = {
    for (final MapEntry(:key, :value) in debt.entries)
      if (isApplyTimeReason(value)) key,
  };
  for (final name in applyTime.difference(cap)) {
    final word = _applyTimeReason.firstMatch(debt[name]!)![0];
    errors.add(
      'tool/example_debt.yaml: $name has an apply-time reason ("$word"). '
      'That is no reason to skip an example, because examples are only synthed '
      'and validated: cover the factory in an example whose README has a '
      '`## Before you apply` section, or say why synth or validate fails',
    );
  }
  for (final name in cap.difference(applyTime)) {
    errors.add(
      '$applyTimeDebtPath: $name no longer has an apply-time reason in '
      'tool/example_debt.yaml; delete it here too, so it cannot come back',
    );
  }
  if (cap.length != capped.length) {
    errors.add('$applyTimeDebtPath: lists a factory twice');
  }
}

ApplyGates loadApplyGates() =>
    ApplyGates.parse(File(applyGatesPath).readAsStringSync());
