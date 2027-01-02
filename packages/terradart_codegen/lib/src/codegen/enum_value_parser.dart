import 'dart:convert';

final RegExp _bracket = RegExp(r'Possible values:\s*(\[[^\]]+\])');
final RegExp _validAre = RegExp(
  r'Valid values are:\s*([^.]+)\.',
  caseSensitive: false,
);
final RegExp _doubleQuoted = RegExp(r'"([^"]+)"');
final RegExp _parenthetical = RegExp(r'\([^()]*\)');
final RegExp _listToken = RegExp(_token);
final RegExp _bulletToken = RegExp('\\*\\s+($_token)');
final RegExp _definitionToken = RegExp('(?:^|\\n)\\s*($_plainToken)\\s*:');
final RegExp _quotes = RegExp('^["\'`]|["\'`]\$');
final RegExp _escaped = RegExp(r'\\(.)');

List<String>? parseEnumValuesFromDescription(String? description) {
  if (description == null) return null;
  // Every rule below needs one of these literals, and most descriptions
  // hold none of them.
  final listed =
      description.contains('values') || description.contains('options');
  final oneOf = description.contains('of');
  final either = description.contains('ither');
  final validAre = description.contains(':') && _mayHoldValidAre(description);
  if (!listed && !oneOf && !either && !validAre) return null;
  if (describesOpenSet(description)) return null;

  final m = listed ? _bracket.firstMatch(description) : null;
  if (m != null) {
    try {
      final vals = jsonDecode(m.group(1)!.replaceAll("'", '"')) as List;
      final strings = vals.cast<String>();
      return strings.length >= 2 ? strings : null;
    } on FormatException catch (_) {}
  }

  final vm = validAre ? _validAre.firstMatch(description) : null;
  if (vm != null) {
    final quoted = _doubleQuoted
        .allMatches(vm.group(1)!)
        .map((m) => m.group(1)!)
        .toList();
    if (quoted.length >= 2) return quoted;
  }

  for (final (i, rule) in _listRules.indexed) {
    if (!(i == 0 ? listed : (i == 1 ? oneOf : either))) continue;
    final m = rule.firstMatch(description);
    if (m == null) continue;
    final values = _values(
      m.group(1)!.replaceAll(_parenthetical, ' '),
      _listToken,
    );
    if (values.length >= 2) return values;
  }
  if (!listed && !oneOf) return null;
  final b = description.contains('*')
      ? _bulletRule.firstMatch(description)
      : null;
  if (b != null) {
    final values = _values(b.group(1)!, _bulletToken);
    if (values.length >= 2) return values;
  }
  final d = description.contains('\n')
      ? _definitionRule.firstMatch(description)
      : null;
  if (d != null) {
    final values = _values(d.group(1)!, _definitionToken);
    if (values.length >= 2) return values;
  }
  return null;
}

/// Whether [description] holds `are:` in any case, which [_validAre] needs.
bool _mayHoldValidAre(String description) {
  for (
    var i = description.indexOf(':', 3);
    i >= 0;
    i = description.indexOf(':', i + 1)
  ) {
    if (description.codeUnitAt(i - 1) | 0x20 == 0x65 &&
        description.codeUnitAt(i - 2) | 0x20 == 0x72 &&
        description.codeUnitAt(i - 3) | 0x20 == 0x61) {
      return true;
    }
  }
  return false;
}

bool describesOpenSet(String description) => _openSet.hasMatch(description);

final RegExp _openSet = RegExp(
  r'\bfor\s+the\s+(?:full|complete)\s+list\b'
  r'|\b(?:values|modes|options|types)\b[^.]{0,40}\bmay\s+be\s+added\b'
  r'|\b(?:may|might)\s+be\s+more\s+(?:values|modes|options|types|states)\s+added\b'
  r'|\bunknown\s+values\b',
  caseSensitive: false,
);

List<String> _values(String list, RegExp token) {
  final values = <String>{
    for (final t in token.allMatches(list))
      (t.groupCount > 0 ? t.group(1)! : t.group(0)!).replaceAll(_quotes, ''),
  }.toList();
  return values.any(_formatChars.hasMatch) ? const [] : values;
}

final RegExp _formatChars = RegExp(r'[/{}<>]');

const String _token = '(?:$_plainToken|$_pascalToken)';

const String _plainToken =
    '(?:"[^"\\s]+"|\'[^\'\\s]+\'|`[^`\\s]+`'
    '|[A-Z][A-Z0-9_]+(?:-[A-Z0-9_]+)*(?![A-Za-z0-9_]))';

const String _pascalToken =
    r'(?:[A-Z][a-z0-9]+(?:[A-Z][a-z0-9]*)+(?![A-Za-z0-9_]))';

final String _list = '(${_listOf(_token)})';
final String _plainList = '(${_listOf(_plainToken)})';

String _listOf(String token) =>
    '(?:-\\s*)?$token(?:\\s*\\([^()]*\\))?'
    '(?:(?:\\s*,\\s*(?:(?:or|and)\\s+)?|\\s*-\\s*|\\s+(?:(?:or|and)\\s+)?)'
    '$token(?:\\s*\\([^()]*\\))?)+';

const String _listEnd =
    '(?:\\s+or\\s+not\\s+specified)?'
    '(?=\\s*(?:[.;:)]|,(?!\\s*(?:(?:or|and)\\b|$_token))|\$)|\\s+[A-Z][a-z])';

const String _valuesLead =
    r'\[?\b(?:[Pp]ossible|[Aa]llowed|[Ss]upported|[Vv]alid|[Aa]ccepted|[Aa]cceptable)'
    r'\s+(?:values|options)\]?(?:\([^)\s]*\))?'
    r'(?:\s+for\s+(?:[A-Za-z]+\s+){0,4}?[A-Za-z]+(?=\s+are\b))?'
    r'(?:\s+(?:are|include)(?:\s+include)?(?:\s*\(case\s+insensitive\))?\s*:?|\s*:)\s*';

const String _oneOfLead =
    r'(?:(?:^|[.:!?]\s+)(?:One|Must\s+be\s+one|Set\s+to\s+one)\s+of'
    r'(?:\s+the\s+following(?:\s+values?)?(?:\s+is\s+required)?)?\s*:?'
    r'|\bThe\s+value\s+(?:can\s+only|must)\s+be\s+one\s+of'
    r'|\bone\s+of\s+the\s+followings?(?:\s+values?)?\s*:)\s*';

const String _eitherLead =
    r'(?:(?:^|[.:!?]\s+)(?:(?:[Mm]ust|[Ss]hould|[Cc]an(?:\s+currently)?)\s+be\s+[Ee]ither|Either)'
    r'|,\s*(?:can\s+be\s+)?either)\s+';

final List<RegExp> _listRules = [
  RegExp('$_valuesLead$_list$_listEnd'),
  RegExp('$_oneOfLead$_list$_listEnd'),
  RegExp('$_eitherLead$_plainList$_listEnd'),
];

final RegExp _bulletRule = RegExp(
  '(?:$_valuesLead|$_oneOfLead)'
  '((?:\\*\\s+$_token(?:\\s*:[^*]*|\\s*))+)\$',
);

final RegExp _definitionRule = RegExp(
  '(?:$_valuesLead|$_oneOfLead)'
  '($_plainToken\\s*:[^\\n]*(?:\\n\\s*$_plainToken\\s*:[^\\n]*)+)\\s*\$',
);

final RegExp _availableValues = RegExp(
  r'Available values:[ \t]*("(?:[^"\\]|\\.)*"(?:[ \t]*,[ \t]*"(?:[^"\\]|\\.)*")*)',
);
final RegExp _quoted = RegExp(r'"((?:[^"\\]|\\.)*)"');

// Cloudflare's Stainless-generated schemas also emit "Available values:" on
// wirefilter expression attributes to list expression fields, not enum values.
final RegExp _expressionLead = RegExp(
  r'^\s*(?:the |an? )?(?:wirefilter )?expression\b',
  caseSensitive: false,
);

List<String>? parseAvailableValues(String? description) {
  if (description == null || !description.contains('Available values:')) {
    return null;
  }
  final m = _availableValues.firstMatch(description);
  if (m == null || _expressionLead.hasMatch(description)) return null;
  return [
    for (final q in _quoted.allMatches(m.group(1)!))
      q.group(1)!.replaceAllMapped(_escaped, (e) => e.group(1)!),
  ];
}
