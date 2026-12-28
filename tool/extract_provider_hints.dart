import 'dart:convert';
import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:terradart_codegen/src/codegen/exclusive_groups.dart';
import 'package:terradart_codegen/src/codegen/naming.dart';
import 'package:terradart_codegen/src/codegen/provider_enums.dart';
import 'package:terradart_codegen/src/codegen/wrapper_overrides/wrapper_override.dart';

import 'package:yaml/yaml.dart';

import 'fixture_digests.dart';
import 'http_retry.dart';
import 'provider_hints_aws.dart';
import 'provider_hints_aws_blocks.dart';
import 'provider_hints_azurerm.dart';
import 'provider_hints_framework_data.dart';
import 'provider_hints_framework_flat.dart';
import 'provider_hints_switch.dart';

const _exitUsage = 64;
const _exitData = 65;
const _exitFetch = 69;

final class GoEnumHint {
  const GoEnumHint({
    required this.path,
    required this.values,
    required this.caseInsensitive,
  });

  final List<String> path;
  final List<String> values;
  final bool caseInsensitive;

  String get dotted => path.join('.');
}

enum GoTok { string, ident, punct, number }

typedef GoToken = ({GoTok kind, String text});

/// [full] also keeps the numbers and puts a `;` at each line end that ends a
/// statement.
List<GoToken> tokenizeGo(String src, {bool full = false}) {
  final out = <GoToken>[];
  var i = 0;
  void endStatement() {
    final last = out.lastOrNull;
    if (!full || last == null) return;
    if (last.kind != GoTok.punct || const {')', ']', '}'}.contains(last.text)) {
      out.add((kind: GoTok.punct, text: ';'));
    }
  }

  bool isIdentStart(int c) =>
      (c >= 0x41 && c <= 0x5a) || (c >= 0x61 && c <= 0x7a) || c == 0x5f;
  bool isIdentPart(int c) => isIdentStart(c) || (c >= 0x30 && c <= 0x39);
  while (i < src.length) {
    final c = src.codeUnitAt(i);
    if (c == 0x2f && i + 1 < src.length && src[i + 1] == '/') {
      final end = src.indexOf('\n', i);
      i = end < 0 ? src.length : end;
    } else if (c == 0x2f && i + 1 < src.length && src[i + 1] == '*') {
      final end = src.indexOf('*/', i + 2);
      i = end < 0 ? src.length : end + 2;
    } else if (c == 0x22) {
      final buf = StringBuffer();
      i++;
      while (i < src.length && src[i] != '"') {
        if (src[i] == r'\' && i + 1 < src.length) {
          final e = src[i + 1];
          switch (e) {
            case 'n':
              buf.write('\n');
            case 't':
              buf.write('\t');
            case 'u':
              buf.writeCharCode(
                int.parse(src.substring(i + 2, i + 6), radix: 16),
              );
              i += 4;
            default:
              buf.write(e);
          }
          i += 2;
        } else {
          buf.write(src[i]);
          i++;
        }
      }
      i++;
      out.add((kind: GoTok.string, text: buf.toString()));
    } else if (c == 0x27) {
      i++;
      while (i < src.length && src[i] != "'") {
        i += src[i] == r'\' ? 2 : 1;
      }
      i++;
      if (full) out.add((kind: GoTok.number, text: "'"));
    } else if (c == 0x60) {
      final end = src.indexOf('`', i + 1);
      out.add((kind: GoTok.string, text: src.substring(i + 1, end)));
      i = end + 1;
    } else if (isIdentStart(c)) {
      final start = i;
      while (i < src.length && isIdentPart(src.codeUnitAt(i))) {
        i++;
      }
      out.add((kind: GoTok.ident, text: src.substring(start, i)));
    } else if (c >= 0x30 && c <= 0x39) {
      final start = i;
      while (i < src.length &&
          (isIdentPart(src.codeUnitAt(i)) || src[i] == '.')) {
        i++;
      }
      if (full) out.add((kind: GoTok.number, text: src.substring(start, i)));
    } else if (' \t\r\n'.contains(src[i])) {
      if (src[i] == '\n') endStatement();
      i++;
    } else {
      out.add((kind: GoTok.punct, text: src[i]));
      i++;
    }
  }
  return out;
}

const goClosers = {'{': '}', '(': ')', '[': ']'};
final goSchemaNode = RegExp(r'(Attribute|Block)$');

List<GoEnumHint> scanSchemaGo(String src) => scanFrameworkSchema(src).hints;

const _relationValidators = {
  'ExactlyOneOf',
  'AtLeastOneOf',
  'ConflictsWith',
  'Conflicting',
};

const configValidatorKinds = {'resourcevalidator', 'datasourcevalidator'};

const attributeValidatorKinds = {
  'boolvalidator',
  'dynamicvalidator',
  'float32validator',
  'float64validator',
  'int32validator',
  'int64validator',
  'listvalidator',
  'mapvalidator',
  'numbervalidator',
  'objectvalidator',
  'setvalidator',
  'stringvalidator',
};

typedef FrameworkSchemaScan = ({
  List<GoEnumHint> hints,
  List<String> unresolvedSites,
  List<List<List<String>>> groups,
  List<List<List<String>>> atMostOne,
  List<String> unsealed,

  /// The paths, each with its validator, whose relation is not evaluable.
  List<String> unresolvedGroupSites,
  int unresolved,
});

/// `values` is null when a validator's set is not evaluable, and empty when
/// the validator also accepts other values.
typedef GoValueSet = ({List<String>? values, bool caseInsensitive, int end});

GoValueSet? _readLiteralOneOf(List<GoToken> toks, int i) {
  bool at(int k, String text) => k < toks.length && toks[k].text == text;
  if (toks[i].kind != GoTok.ident ||
      !at(i, 'stringvalidator') ||
      !at(i + 1, '.') ||
      !(at(i + 2, 'OneOf') || at(i + 2, 'OneOfCaseInsensitive')) ||
      !at(i + 3, '(')) {
    return null;
  }
  final values = <String>[];
  var depth = 1;
  var j = i + 4;
  for (; j < toks.length && depth > 0; j++) {
    final u = toks[j];
    if (u.kind == GoTok.punct && goClosers.containsKey(u.text)) depth++;
    if (u.kind == GoTok.punct && goClosers.containsValue(u.text)) depth--;
    if (u.kind == GoTok.string && depth == 1) values.add(u.text);
  }
  return (
    values: values.isEmpty ? null : values,
    caseInsensitive: at(i + 2, 'OneOfCaseInsensitive'),
    end: j,
  );
}

/// The attribute and block fields that hold validators, directly or in a
/// nested schema.
const _validatorFields = {'Validators', 'Attributes', 'Blocks', 'NestedObject'};

FrameworkSchemaScan scanFrameworkSchema(
  String src, {
  GoValueSet? Function(List<GoToken> toks, int i) readValueSet =
      _readLiteralOneOf,
}) {
  final toks = tokenizeGo(src);
  final frames = <({String? key, String? field, String closer})>[];
  final byPath = <String, GoEnumHint>{};
  final unresolvedSites = <String>[];
  final exact = <List<String>>[];
  final atLeast = <List<String>>[];
  final conflicts = <(String, String)>[];
  final unresolvedGroupSites = <String>[];
  bool punct(int i, String t) =>
      i < toks.length && toks[i].kind == GoTok.punct && toks[i].text == t;
  bool ident(int i, [String? t]) =>
      i < toks.length &&
      toks[i].kind == GoTok.ident &&
      (t == null || toks[i].text == t);

  var i = 0;
  while (i < toks.length) {
    final t = toks[i];
    if (t.kind == GoTok.ident &&
        (configValidatorKinds.contains(t.text) ||
            attributeValidatorKinds.contains(t.text)) &&
        punct(i + 1, '.') &&
        ident(i + 2) &&
        _relationValidators.contains(toks[i + 2].text) &&
        punct(i + 3, '(')) {
      final close = matchGoBracket(
        toks,
        i + 3,
        unclosedMessage: 'unclosed validator call',
      );
      final here = [
        for (final f in frames)
          if (f.key != null) f.key!,
      ];
      final self = !configValidatorKinds.contains(t.text);
      final paths = parseFrameworkPaths(toks, i + 4, close, here);
      if (paths == null || (self && here.isEmpty)) {
        unresolvedGroupSites.add(
          '${here.join('.')} ${t.text}.${toks[i + 2].text}',
        );
      } else {
        final members = [
          for (final m in [if (self) here, ...paths]) m.join('.'),
        ];
        switch (toks[i + 2].text) {
          case 'ExactlyOneOf':
            exact.add(members);
          case 'AtLeastOneOf':
            atLeast.add(members);
          default:
            conflicts.addAll(conflictPairs(members, anchored: self));
        }
      }
      i = close + 1;
      continue;
    }
    if (t.kind == GoTok.string &&
        punct(i + 1, ':') &&
        ident(i + 2) &&
        punct(i + 3, '.') &&
        ident(i + 4) &&
        goSchemaNode.hasMatch(toks[i + 4].text) &&
        punct(i + 5, '{')) {
      frames.add((key: t.text, field: null, closer: '}'));
      i += 6;
      continue;
    }
    if (t.kind == GoTok.ident &&
        punct(i + 1, ':') &&
        frames.isNotEmpty &&
        frames.last.key != null) {
      final (:key, field: _, :closer) = frames.removeLast();
      frames.add((key: key, field: t.text, closer: closer));
      i += 2;
      continue;
    }
    final field = frames.reversed
        .where((f) => f.key != null)
        .firstOrNull
        ?.field;
    final set = _validatorFields.contains(field) ? readValueSet(toks, i) : null;
    if (set != null) {
      final path = [
        for (final f in frames)
          if (f.key != null) f.key!,
      ];
      final (:values, :caseInsensitive, :end) = set;
      if (values == null) {
        unresolvedSites.add(path.join('.'));
      } else if (values.isNotEmpty) {
        byPath.putIfAbsent(
          path.join('.'),
          () => GoEnumHint(
            path: path,
            values: values,
            caseInsensitive: caseInsensitive,
          ),
        );
      }
      i = end;
      continue;
    }
    if (t.kind == GoTok.punct) {
      final closer = goClosers[t.text];
      if (closer != null) {
        frames.add((key: null, field: null, closer: closer));
      } else if (goClosers.containsValue(t.text)) {
        if (frames.isEmpty || frames.last.closer != t.text) {
          throw FormatException('unbalanced "${t.text}" in schema.go');
        }
        frames.removeLast();
      }
    }
    i++;
  }
  if (frames.isNotEmpty) {
    throw const FormatException('unclosed bracket in schema.go');
  }
  final groups = exclusiveGroups(
    exactlyOne: exact,
    atLeastOne: atLeast,
    conflicts: conflicts,
  );
  List<List<List<String>>> split(List<List<String>> gs) => [
    for (final g in gs) [for (final m in g) m.split('.')],
  ];
  return (
    hints: byPath.values.toList(),
    unresolvedSites: unresolvedSites,
    groups: split(groups.exactlyOne),
    atMostOne: split(groups.atMostOne),
    unsealed: groups.unsealed,
    unresolvedGroupSites: unresolvedGroupSites,
    unresolved: unresolvedGroupSites.length,
  );
}

List<(String, String)> conflictPairs(
  List<String> members, {
  required bool anchored,
}) => [
  for (var a = 0; a < (anchored ? 1 : members.length); a++)
    for (var b = a + 1; b < members.length; b++) (members[a], members[b]),
];

/// Index of the bracket closing `tokens[open]`, skipping non-punctuation
/// tokens so string literals containing brackets cannot skew nesting depth.
///
/// When [unclosed] is provided, returns it instead of throwing if no matching
/// closer appears before [end] (default `tokens.length`).
int matchGoBracket(
  List<GoToken> tokens,
  int open, {
  int? end,
  int? unclosed,
  String unclosedMessage = 'unclosed bracket',
}) {
  final stop = end ?? tokens.length;
  var depth = 0;
  for (var k = open; k < stop; k++) {
    final token = tokens[k];
    if (token.kind != GoTok.punct) continue;
    if (goClosers.containsKey(token.text)) depth++;
    if (goClosers.containsValue(token.text) && --depth == 0) return k;
  }
  if (unclosed != null) return unclosed;
  throw FormatException(unclosedMessage);
}

final _goModuleDecl = RegExp(r'^module\s+(\S+)', multiLine: true);

/// Module path declared by a `go.mod` file's `module <path>` directive.
String parseGoModule(String goMod) {
  final match = _goModuleDecl.firstMatch(goMod);
  if (match == null) {
    throw const FormatException('missing module directive in go.mod');
  }
  return match.group(1)!;
}

/// Module path from `go.mod` in [root].
String readGoModule(Directory root) =>
    parseGoModule(File(p.join(root.path, 'go.mod')).readAsStringSync());

List<List<String>>? parseFrameworkPaths(
  List<GoToken> t,
  int i,
  int close,
  List<String> here,
) {
  bool punct(int k, String s) =>
      k < t.length && t[k].kind == GoTok.punct && t[k].text == s;
  bool ident(int k, [String? s]) =>
      k < t.length && t[k].kind == GoTok.ident && (s == null || t[k].text == s);
  if (ident(i, 'path') &&
      punct(i + 1, '.') &&
      ident(i + 2, 'Expressions') &&
      punct(i + 3, '{')) {
    final inner = matchGoBracket(
      t,
      i + 3,
      unclosedMessage: 'unclosed validator call',
    );
    var k = inner + 1;
    if (punct(k, '.') && punct(k + 1, '.') && punct(k + 2, '.')) k += 3;
    if (punct(k, ',')) k++;
    if (k != close) return null;
    return parseFrameworkPaths(t, i + 4, inner, here);
  }
  final out = <List<String>>[];
  while (i < close) {
    if (!ident(i, 'path') || !punct(i + 1, '.')) return null;
    final List<String> path;
    if (ident(i + 2, 'MatchRoot') &&
        punct(i + 3, '(') &&
        i + 4 < t.length &&
        t[i + 4].kind == GoTok.string &&
        punct(i + 5, ')')) {
      path = [t[i + 4].text];
      i += 6;
    } else if (ident(i + 2, 'MatchRelative') &&
        punct(i + 3, '(') &&
        punct(i + 4, ')')) {
      path = [...here];
      i += 5;
    } else {
      return null;
    }
    while (punct(i, '.') && ident(i + 1) && punct(i + 2, '(')) {
      final step = t[i + 1].text;
      final end = matchGoBracket(
        t,
        i + 2,
        unclosedMessage: 'unclosed validator call',
      );
      if (step == 'AtParent' && end == i + 3) {
        if (path.isEmpty) return null;
        path.removeLast();
      } else if (step == 'AtName' &&
          end == i + 4 &&
          t[i + 3].kind == GoTok.string) {
        path.add(t[i + 3].text);
      } else if (step != 'AtListIndex' &&
          step != 'AtAnyListIndex' &&
          step != 'AtAnySetValue' &&
          step != 'AtAnyMapKey' &&
          step != 'AtMapKey') {
        return null;
      }
      i = end + 1;
    }
    if (path.isEmpty) return null;
    out.add(path);
    if (punct(i, ',')) {
      i++;
    } else if (i != close) {
      return null;
    }
  }
  return out;
}

final _typeNameRe = RegExp(
  r'resp\.TypeName\s*=\s*req\.ProviderTypeName\s*\+\s*"(_[a-z0-9_]+)"',
);

final _typeNameFormatRe = RegExp(
  r'resp\.TypeName\s*=\s*fmt\.Sprintf\(\s*"%s((?:_[a-z0-9]+|_%s)+)"\s*,'
  r'\s*req\.ProviderTypeName\s*,',
);

String? resourceTypeName(String resourceGo, {required String provider}) {
  final m = _typeNameRe.firstMatch(resourceGo);
  return m == null ? null : '$provider${m.group(1)}';
}

List<String> resourceTypeNames(
  String resourceGo, {
  required String provider,
  required Iterable<String> knownTypes,
}) {
  final literal = resourceTypeName(resourceGo, provider: provider);
  if (literal != null) return [literal];
  final m = _typeNameFormatRe.firstMatch(resourceGo);
  if (m == null) return const [];
  final pattern = RegExp(
    '^${RegExp.escape('$provider${m.group(1)}').replaceAll('%s', '[a-z0-9]+')}\$',
  );
  return [
    for (final t in knownTypes)
      if (pattern.hasMatch(t)) t,
  ]..sort();
}

List<({File schema, File typeName})> resourceSources(Directory dir) {
  final schemaGo = File(p.join(dir.path, 'schema.go'));
  final resourceGo = File(p.join(dir.path, 'resource.go'));
  if (schemaGo.existsSync()) {
    return resourceGo.existsSync()
        ? [(schema: schemaGo, typeName: resourceGo)]
        : const [];
  }
  final files = dir.listSync().whereType<File>().where((f) {
    final name = p.basename(f.path);
    return name == 'resource.go' ||
        (name.endsWith('_resource.go') &&
            !name.endsWith('_ephemeral_resource.go'));
  }).toList()..sort((a, b) => a.path.compareTo(b.path));
  return [for (final f in files) (schema: f, typeName: f)];
}

enum HintResolution { string, missing, map, notString }

HintResolution resolveHint(Map<String, dynamic> block, List<String> path) {
  var current = block;
  for (var k = 0; k < path.length; k++) {
    final key = path[k];
    final last = k == path.length - 1;
    final attrs = (current['attributes'] as Map?)?.cast<String, dynamic>();
    final blocks = (current['block_types'] as Map?)?.cast<String, dynamic>();
    final attr = (attrs?[key] as Map?)?.cast<String, dynamic>();
    if (last) {
      if (attr == null) return HintResolution.missing;
      final type = attr['type'];
      final stringish =
          type == 'string' ||
          (type is List &&
              type.length == 2 &&
              (type[0] == 'list' || type[0] == 'set') &&
              type[1] == 'string');
      if (stringish) return HintResolution.string;
      return type is List && type.first == 'map'
          ? HintResolution.map
          : HintResolution.notString;
    }
    final nested = (attr?['nested_type'] as Map?)?.cast<String, dynamic>();
    final blockBody = ((blocks?[key] as Map?)?['block'] as Map?)
        ?.cast<String, dynamic>();
    final next = nested ?? blockBody;
    if (next == null) return HintResolution.missing;
    current = next;
  }
  return HintResolution.missing;
}

String renderHintsYaml({
  required String repo,
  required String version,
  required String sourcePath,
  required List<GoEnumHint> hints,
  List<List<List<String>>> groups = const [],
  List<List<List<String>>> atMostOne = const [],
  List<String> requiredBlocks = const [],
  List<String> singleBlocks = const [],
}) {
  final tree = <String, Object?>{};
  for (final h in [...hints]..sort((a, b) => a.dotted.compareTo(b.dotted))) {
    var node = tree;
    for (final key in h.path.take(h.path.length - 1)) {
      node =
          (node.putIfAbsent(key, () => <String, Object?>{})
              as Map<String, Object?>);
    }
    (node.putIfAbsent(h.path.last, () => <String, Object?>{})
            as Map<String, Object?>)['\u0000enum'] =
        h.values;
  }
  final buf = StringBuffer()
    ..writeln('# Generated by tool/extract_provider_hints.dart from $repo')
    ..writeln('# v$version $sourcePath. Never hand-edit;')
    ..writeln('# re-extract with the command in README.md.')
    ..writeln('provider_version: ${jsonEncode(version)}');
  void writeProps(Map<String, Object?> node, String indent) {
    buf.writeln('${indent}properties:');
    final keys = node.keys.where((k) => !k.startsWith('\u0000')).toList()
      ..sort();
    for (final key in keys) {
      final child = node[key]! as Map<String, Object?>;
      buf.writeln('$indent  - api_name: $key');
      final values = child['\u0000enum'] as List<String>?;
      if (values != null) {
        buf.writeln('$indent    enum_values:');
        for (final v in values) {
          buf.writeln('$indent      - ${jsonEncode(v)}');
        }
      }
      if (child.keys.any((k) => !k.startsWith('\u0000'))) {
        writeProps(child, '$indent    ');
      }
    }
  }

  if (tree.isNotEmpty) writeProps(tree, '');
  for (final (key, list) in [
    ('exactly_one_of_groups', groups),
    ('at_most_one_of_groups', atMostOne),
  ]) {
    if (list.isEmpty) continue;
    buf.writeln('$key:');
    final sorted = [
      for (final g in list) [for (final m in g) m.join('.')],
    ]..sort((a, b) => a.join(',').compareTo(b.join(',')));
    for (final g in sorted) {
      buf.writeln('  - [${g.map(jsonEncode).join(', ')}]');
    }
  }
  for (final (key, paths) in [
    ('required_blocks', requiredBlocks),
    ('single_blocks', singleBlocks),
  ]) {
    if (paths.isEmpty) continue;
    buf.writeln('$key:');
    for (final path in [...paths]..sort()) {
      buf.writeln('  - ${jsonEncode(path)}');
    }
  }
  return buf.toString();
}

String? groupSkipReason(Map<String, dynamic> block, List<List<String>> group) {
  final parent = group.first.sublist(0, group.first.length - 1).join('.');
  for (final m in group) {
    if (m.sublist(0, m.length - 1).join('.') != parent) {
      return 'members in different blocks';
    }
    var current = block;
    for (final key in m.sublist(0, m.length - 1)) {
      final attrs = (current['attributes'] as Map?)?.cast<String, dynamic>();
      final blocks = (current['block_types'] as Map?)?.cast<String, dynamic>();
      final nested = ((attrs?[key] as Map?)?['nested_type'] as Map?)
          ?.cast<String, dynamic>();
      final body = ((blocks?[key] as Map?)?['block'] as Map?)
          ?.cast<String, dynamic>();
      final next = nested ?? body;
      if (next == null) return '${m.join('.')} is not in schema.json';
      current = next;
    }
    final attr = ((current['attributes'] as Map?)?[m.last] as Map?);
    final blk = (current['block_types'] as Map?)?[m.last];
    if (attr == null && blk == null) {
      return '${m.join('.')} is not in schema.json';
    }
    if (attr != null &&
        attr['computed'] == true &&
        attr['optional'] != true &&
        attr['required'] != true) {
      return '${m.join('.')} is computed-only';
    }
  }
  return null;
}

String _readme({
  required String repo,
  required String schemaDir,
  required _HintDialect dialect,
}) =>
    '''
# Provider enum hints — $repo

One file per resource type: the enum value sets the provider's Go source
enforces (${switch (dialect) {
      _HintDialect.aws => _awsSources,
      _HintDialect.azurerm => _azurermSources,
      _HintDialect.framework => _frameworkSources,
      _HintDialect.flatFramework => _flatFrameworkSources,
    }}), as a Magic Modules YAML subset
(`properties[].api_name` / `enum_values`). `terradart wrap
--provider-enums` merges them into the schema IR (top-level attributes)
and the nested helper types. `provider_version` must match
`../provider_version.txt`; `wrap` fails otherwise.${switch (dialect) {
      _HintDialect.framework || _HintDialect.flatFramework => _frameworkGroups,
      _HintDialect.aws => '$_awsGroups$_awsBlockLimits',
      _HintDialect.azurerm => _awsGroups,
    }}

Never hand-edit. Re-extract at the fixture's pin with:

```bash
dart tool/extract_provider_hints.dart \\
  --repo=$repo \\
  --version="\$(cat $schemaDir/provider_version.txt)" \\
  --schema-dir=$schemaDir
```
''';

const _frameworkSources =
    '`stringvalidator.OneOf` / `OneOfCaseInsensitive` in the resource and\n'
    'data source schemas under `internal/services/`, and the `switch` over an\n'
    'attribute in `Create` whose `default:` is an error';
const _flatFrameworkSources =
    '`stringvalidator.OneOf` / `OneOfCaseInsensitive` in the resource and\n'
    'data source schemas under `internal/provider/`, also through a helper\n'
    'function or a slice, with an imported Go module\'s constants read at the\n'
    'version the provider\'s `go.mod` requires';
const _frameworkGroups =
    '\n\n`exactly_one_of_groups` lists the input sets the provider requires\n'
    'exactly one of (`<kind>validator.ExactlyOneOf` on an attribute or\n'
    '`resourcevalidator.ExactlyOneOf` in `ConfigValidators`, or an\n'
    '`AtLeastOneOf` set whose members all pairwise `ConflictsWith` /\n'
    '`Conflicting`, or the `account_id` / `zone_id` pair that `Create` or\n'
    '`Read` branches on), as dotted paths that share one parent block; `wrap`\n'
    'turns each into a required sealed type. `at_most_one_of_groups` lists\n'
    'the other sets of one block\'s inputs that pairwise `ConflictsWith` /\n'
    '`Conflicting` (and conflict with nothing else): the provider accepts\n'
    'none of them, so `wrap` turns each into a nullable sealed type. A\n'
    'conflict neither expresses is listed on stdout.';
const _awsGroups =
    '\n\n`exactly_one_of_groups` lists the input sets the provider requires\n'
    'exactly one of (`ExactlyOneOf` in SDKv2 schemas, `*validator.ExactlyOneOf`\n'
    'in framework schemas and `ConfigValidators`, or an `AtLeastOneOf` set\n'
    'whose members all pairwise `ConflictsWith` / `Conflicting`), as dotted\n'
    'paths that share one parent block; `wrap` turns each into a required\n'
    'sealed type. `at_most_one_of_groups` lists the other sets of one\n'
    'block\'s inputs that pairwise `ConflictsWith` / `Conflicting` (and\n'
    'conflict with nothing else): the provider accepts none of them, so\n'
    '`wrap` turns each into a nullable sealed type. A conflict neither\n'
    'expresses is listed on stdout.';

const _awsBlockLimits =
    '\n\n`required_blocks` and `single_blocks` list the plugin-framework blocks,\n'
    'as dotted paths, that `<kind>validator.IsRequired` makes required and\n'
    'that `<kind>validator.SizeAtMost(1)` or `SizeBetween(n, 1)` limits to\n'
    'one. `schema.json` shows neither. `wrap` makes the first a required\n'
    'parameter and gives the second one helper in place of a `List`.\n'
    '`SizeAtLeast` makes no block required: it accepts an absent block.';

enum _HintDialect { framework, flatFramework, aws, azurerm }

const _azurermSources =
    '`validation.StringInSlice` in the resource schemas under\n'
    '`internal/services/`, including `PossibleValuesFor*()` sets from the\n'
    'vendored `go-azure-sdk`';

const _awsSources =
    '`enum.Validate[T]`, `fwtypes.StringEnumType[T]`,\n'
    '`validation.StringInSlice` and `stringvalidator.OneOf` in the resource\n'
    'and data source schemas under `internal/service/`, with `T`\'s members\n'
    'read from the aws-sdk-go-v2 `types/enums.go` at the version the\n'
    'provider\'s `go.mod` requires';

Map<String, String> readUnresolvedLedger(
  String provider, {
  String path = 'tool/provider_hints_unresolved.yaml',
}) {
  final file = File(path);
  if (!file.existsSync()) return const {};
  final doc = loadYaml(file.readAsStringSync());
  final section = doc is YamlMap ? doc[provider] : null;
  if (section is! YamlMap) return const {};
  return {
    for (final MapEntry(:key, :value) in section.entries)
      key as String: value as String,
  };
}

List<String> unresolvedSiteErrors(
  List<String> sites,
  Map<String, String> ledger,
) {
  final found = sites.toSet();
  return [
    for (final site in found.toList()..sort())
      if (!ledger.containsKey(site))
        'unresolved validator: $site (resolve it in the scanner, '
            'or give a reason in tool/provider_hints_unresolved.yaml)',
    for (final key in ledger.keys.toList()..sort())
      if (!found.contains(key))
        'stale tool/provider_hints_unresolved.yaml entry: $key',
  ];
}

Never _fail(int code, String message) {
  stderr.writeln('extract_provider_hints: $message');
  exit(code);
}

Future<Directory> _download(String repo, String version) async {
  final tmp = await Directory.systemTemp.createTemp('provider_hints_');
  final tarball = File(p.join(tmp.path, 'src.tar.gz'));
  final url = Uri.parse(
    'https://codeload.github.com/$repo/tar.gz/refs/tags/v$version',
  );
  final client = HttpClient();
  try {
    final response = await getRetryingTransient(client, url);
    if (response.statusCode != 200) {
      _fail(_exitFetch, 'GET $url: HTTP ${response.statusCode}');
    }
    await response.pipe(tarball.openWrite());
  } finally {
    client.close();
  }
  final tar = await Process.run('tar', [
    'xzf',
    tarball.path,
    '-C',
    tmp.path,
    '--strip-components=1',
  ]);
  if (tar.exitCode != 0) _fail(_exitFetch, 'tar: ${tar.stderr}');
  return tmp;
}

/// Scans a plugin-framework provider that keeps its resources and data sources
/// under `internal/services/`. Each of [dataSourceTypes] must have a source.
AwsHintsScan scanFrameworkProvider(
  Directory root, {
  required String provider,
  required Iterable<String> knownTypes,
  Iterable<String> dataSourceTypes = const [],
}) {
  final services = Directory(p.join(root.path, 'internal', 'services'));
  if (!services.existsSync()) {
    throw FileSystemException(
      'no internal/services and no internal/provider/*_resource.go',
      root.path,
    );
  }
  final module = readGoModule(root);
  final sets = FrameworkValueSets(root, module, external: (_) => null);
  final dirs = services.listSync().whereType<Directory>().toList()
    ..sort((a, b) => a.path.compareTo(b.path));
  final result = AwsHintsScan({});
  for (final (kind, known, sourcesOf) in [
    (WrapperOverrideKind.resource, knownTypes, resourceSources),
    (WrapperOverrideKind.dataSource, dataSourceTypes, dataSourceSources),
  ]) {
    final sources = [
      for (final dir in dirs)
        for (final source in sourcesOf(dir))
          (source: source, typeNameSrc: source.typeName.readAsStringSync()),
    ];
    final claimed = {
      for (final s in sources)
        ?resourceTypeName(s.typeNameSrc, provider: provider),
    };
    final unclaimed = [
      for (final t in known)
        if (!claimed.contains(t)) t,
    ];
    for (final s in sources) {
      final types = resourceTypeNames(
        s.typeNameSrc,
        provider: provider,
        knownTypes: unclaimed,
      );
      if (types.isEmpty) continue;
      final sourcePath = p.relative(s.source.schema.path, from: root.path);
      final src = s.source.schema.readAsStringSync();
      final imports = parseGoImports(src);
      final packageDir = p.posix.joinAll(
        p.split(p.relative(s.source.schema.parent.path, from: root.path)),
      );
      final FrameworkSchemaScan scan;
      try {
        scan = scanFrameworkSchema(
          src,
          readValueSet: (toks, i) => sets.read(
            toks,
            i,
            imports: imports,
            packagePath: '$module/$packageDir',
          ),
        );
      } on FormatException catch (e) {
        throw FormatException('$sourcePath: ${e.message}');
      }
      final groups = withScopeBranches(
        scan,
        scanScopeBranches(s.source.typeName, kind),
      );
      result
        ..groupValidators += groups.exactlyOne.length + groups.atMostOne.length
        ..unresolvedGroups += scan.unresolved;
      final SwitchValueSets switches = kind == WrapperOverrideKind.resource
          ? scanCreateSwitches(s.source.typeName)
          : (hints: const [], unresolvedSites: const []);
      final validated = {
        for (final h in scan.hints) h.dotted,
        ...scan.unresolvedSites,
      };
      for (final type in types) {
        final label = kind.label(type);
        result.unresolvedSites.addAll([
          for (final site in scan.unresolvedSites) '$label $site',
          for (final site in switches.unresolvedSites)
            if (!validated.contains(site)) '$label $site',
          if (kind == WrapperOverrideKind.dataSource)
            for (final site in scan.unresolvedGroupSites) '$label $site',
        ]);
        result.of(kind)[type] = (
          sourcePath: sourcePath,
          hints: [
            ...scan.hints,
            for (final h in switches.hints)
              if (!validated.contains(h.dotted)) h,
          ],
          groups: groups.exactlyOne,
          atMostOne: groups.atMostOne,
        );
        result.unsealed.addAll([for (final u in scan.unsealed) '$label $u']);
      }
    }
  }
  final unnamed = [
    for (final type in dataSourceTypes)
      if (!result.dataSourcesByType.containsKey(type)) type,
  ];
  if (unnamed.isNotEmpty) {
    throw FormatException(
      'no internal/services/*/*data_source.go names ${unnamed.join(', ')}',
    );
  }
  return result;
}

Future<void> main(List<String> args) async {
  String? repo;
  String? version;
  String? schemaDir;
  String? sourceDir;
  String? sdkDir;
  for (final a in args) {
    if (a.startsWith('--repo=')) {
      repo = a.substring(7);
    } else if (a.startsWith('--version=')) {
      version = a.substring(10);
    } else if (a.startsWith('--schema-dir=')) {
      schemaDir = a.substring(13);
    } else if (a.startsWith('--source-dir=')) {
      sourceDir = a.substring(13);
    } else if (a.startsWith('--sdk-dir=')) {
      sdkDir = a.substring(10);
    } else {
      _fail(_exitUsage, 'unknown argument $a');
    }
  }
  if (repo == null || version == null || schemaDir == null) {
    _fail(_exitUsage, '--repo, --version and --schema-dir are required');
  }

  final schema =
      jsonDecode(File(p.join(schemaDir, 'schema.json')).readAsStringSync())
          as Map<String, dynamic>;
  final providerSchemas = (schema['provider_schemas'] as Map)
      .cast<String, dynamic>();
  final schemas = byKind(
    (kind) => <String, Map<String, dynamic>>{
      for (final body in providerSchemas.values)
        for (final MapEntry(:key, :value)
            in ((body as Map)[switch (kind) {
                          WrapperOverrideKind.resource => 'resource_schemas',
                          WrapperOverrideKind.dataSource =>
                            'data_source_schemas',
                        }]
                        as Map? ??
                    const {})
                .entries)
          key as String: ((value as Map)['block'] as Map)
              .cast<String, dynamic>(),
    },
  );
  final provider = repo.split('/').last.replaceFirst('terraform-provider-', '');

  final root = sourceDir != null
      ? Directory(sourceDir)
      : await _download(repo, version);
  final dialect = isAwsProviderSource(root)
      ? _HintDialect.aws
      : isAzurermProviderSource(root)
      ? _HintDialect.azurerm
      : isFlatFrameworkProviderSource(root)
      ? _HintDialect.flatFramework
      : _HintDialect.framework;
  final found = byKind((_) => <String, AwsTypeHints>{});
  final unsealed = <String>[];
  var blockLimits = byKind((_) => <String, BlockLimits>{});
  if (dialect == _HintDialect.aws) {
    var sdk = sdkDir;
    if (sdk == null) {
      sdk = (await Directory.systemTemp.createTemp('aws_sdk_enums_')).path;
      try {
        await downloadAwsSdkEnums(awsSdkTypesModules(root), sdk);
      } on IOException catch (e) {
        _fail(_exitFetch, 'aws-sdk-go-v2 enums: $e');
      }
    }
    final scan = scanAwsProvider(
      root,
      sdkDir: sdk,
      inSchema: (type, path) => switch (schemas.dataSources[type]) {
        null => false,
        final block => _hasPath(block, path),
      },
    );
    for (final kind in WrapperOverrideKind.values) {
      found.of(kind).addAll(scan.of(kind));
    }
    unsealed.addAll(scan.unsealed);
    print(
      'extract_provider_hints: ${scan.validators} value-set validator(s) '
      'in resource and data source schemas, ${scan.unresolved} not evaluable (dropped); '
      '${scan.openSets} Any(...) alternative(s) skipped',
    );
    print(
      'extract_provider_hints: ${scan.groupValidators} exactly-one '
      'validator(s), ${scan.unresolvedGroups} relation validator(s) not '
      'evaluable (dropped)',
    );
    final sites = [...scan.unresolvedSites];
    for (final kind in WrapperOverrideKind.values) {
      final unread = unreadBlockLimits(
        schemas.of(kind),
        scan.blockLimits.of(kind),
        scanned: scan.of(kind).keys.toSet(),
      );
      for (final MapEntry(:key, :value) in unread.entries) {
        print('block limit not read: ${kind.label(key)} ($value)');
        sites.add(kind.label(key));
      }
    }
    for (final site in scan.unread) {
      print('validator not read: $site');
      if (site.startsWith('data.')) sites.add(site);
    }
    final unresolved = unresolvedSiteErrors(
      sites,
      readUnresolvedLedger(provider),
    );
    if (unresolved.isNotEmpty) {
      _fail(_exitData, unresolved.join('\n'));
    }
    blockLimits = scan.blockLimits;
  } else if (dialect == _HintDialect.azurerm) {
    final scan = scanAzurermProvider(root);
    found.resources.addAll(scan.byType);
    found.dataSources.addAll(scan.dataSourcesByType);
    unsealed.addAll(scan.unsealed);
    print(
      'extract_provider_hints: ${scan.validators} value-set validator(s) '
      'in resource and data source schemas, ${scan.unresolved} not '
      'evaluable (dropped)',
    );
    final unresolved = unresolvedSiteErrors(
      scan.unresolvedSites,
      readUnresolvedLedger(provider),
    );
    if (unresolved.isNotEmpty) {
      _fail(_exitData, unresolved.join('\n'));
    }
    print(
      'extract_provider_hints: ${scan.groupValidators} relation '
      'validator(s), ${scan.unresolvedGroups} not evaluable (dropped)',
    );
  } else if (dialect == _HintDialect.flatFramework) {
    final AwsHintsScan scan;
    try {
      scan = await scanFlatFrameworkProvider(
        root,
        provider: provider,
        resourceTypes: schemas.resources.keys,
        modulesDir:
            sdkDir ??
            (await Directory.systemTemp.createTemp('go_modules_')).path,
      );
    } on IOException catch (e) {
      _fail(_exitFetch, 'Go module: $e');
    } on FormatException catch (e) {
      _fail(_exitData, e.message);
    }
    final unresolved = unresolvedSiteErrors(
      scan.unresolvedSites,
      readUnresolvedLedger(provider),
    );
    if (unresolved.isNotEmpty) {
      _fail(_exitData, unresolved.join('\n'));
    }
    found.resources.addAll(scan.byType);
    unsealed.addAll(scan.unsealed);
    print(
      'extract_provider_hints: ${scan.groupValidators} exactly-one / '
      'at-most-one group(s) in resource schemas, ${scan.unresolvedGroups} '
      'relation validator(s) not evaluable (dropped)',
    );
  } else {
    final AwsHintsScan scan;
    try {
      scan = scanFrameworkProvider(
        root,
        provider: provider,
        knownTypes: schemas.resources.keys,
        dataSourceTypes: schemas.dataSources.keys,
      );
    } on FileSystemException catch (e) {
      _fail(_exitFetch, '${e.message} under ${e.path}');
    } on FormatException catch (e) {
      _fail(_exitData, e.message);
    }
    final unresolved = unresolvedSiteErrors(
      scan.unresolvedSites,
      readUnresolvedLedger(provider),
    );
    if (unresolved.isNotEmpty) {
      _fail(_exitData, unresolved.join('\n'));
    }
    for (final kind in WrapperOverrideKind.values) {
      found.of(kind).addAll(scan.of(kind));
    }
    unsealed.addAll(scan.unsealed);
    print(
      'extract_provider_hints: ${scan.groupValidators} exactly-one / '
      'at-most-one group(s) in resource and data source schemas, '
      '${scan.unresolvedGroups} '
      'relation validator(s) not evaluable (dropped)',
    );
  }

  final HintsWriteReport report;
  try {
    report = writeProviderHints(
      schemaDir: schemaDir,
      repo: repo,
      version: version,
      found: found,
      blockLimits: blockLimits,
      schemas: schemas,
      readme: _readme(repo: repo, schemaDir: schemaDir, dialect: dialect),
    );
  } on FormatException catch (e) {
    _fail(_exitData, e.message);
  }
  for (final s in report.skipped) {
    print('skipped: $s');
  }
  for (final s in unsealed) {
    print('conflict not sealed: $s');
  }
  print(
    'extract_provider_hints: wrote ${report.hints} enum hint(s), '
    '${report.groups} exactly-one group(s), ${report.atMostOne} '
    'at-most-one group(s), ${report.requiredBlocks} required block(s) and '
    '${report.singleBlocks} single block(s) for ${report.files} type(s) to '
    '${providerHintsDir(schemaDir, WrapperOverrideKind.resource)}',
  );
}

final class HintsWriteReport {
  var files = 0;
  var hints = 0;
  var groups = 0;
  var atMostOne = 0;
  var requiredBlocks = 0;
  var singleBlocks = 0;

  final skipped = <String>[];
}

bool _hasPath(Map<String, dynamic> block, List<String> path) {
  Map<String, dynamic>? current = block;
  for (final name in path) {
    if (current == null) return false;
    final attributes = current['attributes'] as Map<String, dynamic>?;
    final blocks = current['block_types'] as Map<String, dynamic>?;
    final attribute = attributes?[name] as Map<String, dynamic>?;
    final nested = blocks?[name] as Map<String, dynamic>?;
    if (attribute == null && nested == null) return false;
    current =
        (attribute?['nested_type'] ?? nested?['block'])
            as Map<String, dynamic>?;
  }
  return true;
}

bool _isListBlock(Map<String, dynamic> block, List<String> path) {
  Map<String, dynamic>? current = block;
  Map<String, dynamic>? body;
  for (final name in path) {
    body =
        (current?['block_types'] as Map<String, dynamic>?)?[name]
            as Map<String, dynamic>?;
    current = body?['block'] as Map<String, dynamic>?;
  }
  return const {'list', 'set'}.contains(body?['nesting_mode']);
}

HintsWriteReport writeProviderHints({
  required String schemaDir,
  required String repo,
  required String version,
  required ByKind<Map<String, AwsTypeHints>> found,
  required ByKind<Map<String, Map<String, dynamic>>> schemas,
  required String readme,
  ByKind<Map<String, BlockLimits>> blockLimits = (
    resources: const {},
    dataSources: const {},
  ),
}) {
  final root = Directory(providerHintsDir(schemaDir, .resource));
  if (root.existsSync()) root.deleteSync(recursive: true);
  root.createSync(recursive: true);
  final report = HintsWriteReport();
  final notString = <String>[];
  for (final kind in WrapperOverrideKind.values) {
    final out = Directory(providerHintsDir(schemaDir, kind));
    final kindFound = found.of(kind);
    for (final type in kindFound.keys.toList()..sort()) {
      final label = kind.label(type);
      final block = schemas.of(kind)[type];
      if (block == null) {
        report.skipped.add('$label (not in schema.json)');
        continue;
      }
      final (:sourcePath, :hints, :groups, :atMostOne) = kindFound[type]!;
      List<List<List<String>>> keep(List<List<List<String>>> gs, String rule) {
        final kept = <List<List<String>>>[];
        for (final g in gs) {
          final reason = groupSkipReason(block, g);
          if (reason == null) {
            kept.add(g);
          } else {
            report.skipped.add(
              '$label $rule [${g.map((m) => m.join('.')).join(', ')}] '
              '($reason)',
            );
          }
        }
        return kept;
      }

      final keptGroups = keep(groups, 'exactly_one_of');
      final keptAtMostOne = keep(atMostOne, 'at_most_one_of');
      final kept = <GoEnumHint>[];
      for (final h in hints) {
        switch (resolveHint(block, h.path)) {
          case HintResolution.string:
            kept.add(h);
          case HintResolution.missing:
            report.skipped.add('$label.${h.dotted} (not in schema.json)');
          case HintResolution.map:
            report.skipped.add(
              '$label.${h.dotted} (a map: the set constrains keys)',
            );
          case HintResolution.notString:
            notString.add('$label.${h.dotted}');
        }
      }
      final limits = blockLimits.of(kind)[type] ?? const <String, BlockLimit>{};
      final listed = <String, BlockLimit>{};
      for (final MapEntry(key: path, value: limit) in limits.entries) {
        if (!limit.required && !limit.single) continue;
        if (_isListBlock(block, path.split('.'))) {
          listed[path] = limit;
        } else {
          report.skipped.add('$label.$path (no list or set block)');
        }
      }
      List<String> limited(bool Function(BlockLimit limit) test) => [
        for (final MapEntry(key: path, value: limit) in listed.entries)
          if (test(limit)) path,
      ];
      final requiredBlocks = limited((l) => l.required);
      final singleBlocks = limited((l) => l.single);
      if (kept.isEmpty &&
          keptGroups.isEmpty &&
          keptAtMostOne.isEmpty &&
          requiredBlocks.isEmpty &&
          singleBlocks.isEmpty) {
        continue;
      }
      out.createSync(recursive: true);
      File(p.join(out.path, '$type.yaml')).writeAsStringSync(
        renderHintsYaml(
          repo: repo,
          version: version,
          sourcePath: sourcePath,
          hints: kept,
          groups: keptGroups,
          atMostOne: keptAtMostOne,
          requiredBlocks: requiredBlocks,
          singleBlocks: singleBlocks,
        ),
      );
      report
        ..files += 1
        ..hints += kept.length
        ..groups += keptGroups.length
        ..atMostOne += keptAtMostOne.length
        ..requiredBlocks += requiredBlocks.length
        ..singleBlocks += singleBlocks.length;
    }
  }
  if (notString.isNotEmpty) {
    root.deleteSync(recursive: true);
    throw FormatException(
      '${notString.length} hint(s) name a non-string attribute in '
      'schema.json:\n${notString.map((u) => '  $u').join('\n')}',
    );
  }
  File(p.join(root.path, 'README.md')).writeAsStringSync(readme);
  recordFixture(schemaDir, FixturePart.hints);
  return report;
}
