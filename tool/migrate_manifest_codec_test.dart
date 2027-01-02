/// `terradart wrap` encodes migration manifests in `terradart_codegen` and
/// `terradart_migrate` decodes them. Neither package depends on the other,
/// so this test holds the encoder and the decoder together.
library;

import 'dart:io';

import 'package:analyzer/dart/analysis/utilities.dart';
import 'package:analyzer/dart/ast/ast.dart';
import 'package:terradart_codegen/src/codegen/migrate/migrate_manifest_data.dart'
    as gen;
import 'package:terradart_codegen/src/codegen/migrate/migrate_manifest_emitter.dart';
import 'package:terradart_migrate/src/manifests.dart';
import 'package:terradart_migrate/src/migrate_manifest_decoder.dart';
import 'package:test/test.dart';

import 'wrap_lanes.dart' show parseWrapLanes, providersPath;

typedef _Fields = Map<String, Object?>;

List<List<String>>? _pairs(Map<String, String>? map) => map == null
    ? null
    : [
        for (final MapEntry(:key, :value) in map.entries) [key, value],
      ];

// What the encoder was given.
_Fields _genSlot(gen.MigrateSlotData s) => {
  'tfName': s.tfName,
  'dartName': s.dartName,
  'kind': s.kind.name,
  'required': s.required,
  'repeated': s.repeated,
  'keyed': s.keyed,
  'wrapped': s.wrapped,
  'positional': s.positional,
  'merged': s.merged,
  'dartType': s.dartType,
  'helper': s.helper,
  'variants': _pairs(s.variants),
  'attribute': s.attribute,
  'defaultsFrom': s.defaultsFrom,
  'reason': s.reason,
};

_Fields _genGetter(gen.MigrateGetterData g) => {
  'tfName': g.tfName,
  'dartName': g.dartName,
  'dartType': g.dartType,
};

_Fields _genEntry(gen.MigrateEntryData e) => {
  'tfType': e.tfType,
  'className': e.className,
  'barrel': e.barrel,
  'kind': e.kind,
  'slots': e.slots.map(_genSlot).toList(),
  'getters': e.getters.map(_genGetter).toList(),
  'principal': e.principal,
  'sensitiveFields': e.sensitiveFields,
};

_Fields _genHelper(gen.MigrateHelperData h) => {
  'className': h.className,
  'shorthand': h.shorthand,
  'slots': h.slots.map(_genSlot).toList(),
  'reason': h.reason,
};

_Fields _genEnum(gen.MigrateEnumData e) => {
  'name': e.name,
  'members': _pairs(e.members),
};

// What the decoder returned.
_Fields _slot(MigrateSlot s) => {
  'tfName': s.tfName,
  'dartName': s.dartName,
  'kind': s.kind.name,
  'required': s.required,
  'repeated': s.repeated,
  'keyed': s.keyed,
  'wrapped': s.wrapped,
  'positional': s.positional,
  'merged': s.merged,
  'dartType': s.dartType,
  'helper': s.helper,
  'variants': _pairs(s.variants),
  'attribute': s.attribute,
  'defaultsFrom': s.defaultsFrom,
  'reason': s.reason,
};

_Fields _getter(MigrateGetter g) => {
  'tfName': g.tfName,
  'dartName': g.dartName,
  'dartType': g.dartType,
};

_Fields _entry(MigrateEntry e) => {
  'tfType': e.tfType,
  'className': e.className,
  'barrel': e.barrel,
  'kind': e.kind.name,
  'slots': e.slots.map(_slot).toList(),
  'getters': e.getters.map(_getter).toList(),
  'principal': e.principal,
  'sensitiveFields': e.sensitiveFields,
};

_Fields _helper(MigrateHelper h) => {
  'className': h.className,
  'shorthand': h.shorthand,
  'slots': h.slots.map(_slot).toList(),
  'reason': h.reason,
};

_Fields _enum(MigrateEnum e) => {'name': e.name, 'members': _pairs(e.members)};

_Fields _manifest(MigrateManifest m) => {
  'package': m.package,
  'entries': m.entries.map(_entry).toList(),
  'helpers': [
    for (final MapEntry(:key, :value) in m.helpers.entries)
      [key, _helper(value)],
  ],
  'enums': [
    for (final MapEntry(:key, :value) in m.enums.entries) [key, _enum(value)],
  ],
  'caseInsensitiveEnums': m.caseInsensitiveEnums,
};

/// The public instance fields each class in [path] declares.
Map<String, Set<String>> _declaredFields(String path) {
  final unit = parseString(content: File(path).readAsStringSync()).unit;
  return {
    for (final c in unit.declarations.whereType<ClassDeclaration>())
      c.namePart.typeName.lexeme: {
        for (final f in c.body.members.whereType<FieldDeclaration>())
          if (!f.isStatic)
            for (final v in f.fields.variables)
              if (!v.name.lexeme.startsWith('_')) v.name.lexeme,
      },
  };
}

final _odd = <String>[
  '',
  ' ',
  '  padded  ',
  'two words',
  "it's",
  "'''",
  '"quoted"',
  r'$dollar ${x}',
  r'back\slash\n',
  r'\',
  'line\nbreak',
  'crlf\r\nend',
  'tab\there',
  '\u0000\u001f\u007f',
  'héllo wörld',
  '日本語_テキスト',
  'emoji 🎉_x',
  String.fromCharCode(0xd800),
  'a=b',
  '=',
  '=lead',
  'required',
  'bare',
  'variants',
  'end',
  'get',
  'reason=x',
  '.dot',
  '/// comment',
  '/* c */',
  'Map<String, String>',
  'List<Map<String, Object?>>',
  'trailing,',
  'a,  b',
  'a,\nb',
  ', lead',
  '<',
  'snake_case_name',
  '_lead__double_9_',
  'ünï_code_x',
  '日本_go_1',
  'x' * 300 + '_long_name',
];

String _camel(String s) =>
    s.replaceAllMapped(RegExp('_([a-z0-9])'), (m) => m[1]!.toUpperCase());

List<gen.MigrateSlotData> _slots() {
  final out = <gen.MigrateSlotData>[];
  for (final kind in gen.MigrateSlotKind.values) {
    gen.MigrateSlotData slot({
      String tf = 'some_name',
      String dart = 'someName',
      int bits = 8,
      String? dartType,
      String? helper,
      Map<String, String>? variants,
      String? attribute,
      String? defaultsFrom,
      String? reason,
    }) => gen.MigrateSlotData(
      tfName: tf,
      dartName: dart,
      kind: kind,
      required: bits & 1 != 0,
      repeated: bits & 2 != 0,
      keyed: bits & 4 != 0,
      wrapped: bits & 8 != 0,
      positional: bits & 16 != 0,
      merged: bits & 32 != 0,
      dartType: dartType,
      helper: helper,
      variants: variants,
      attribute: attribute,
      defaultsFrom: defaultsFrom,
      reason: reason,
    );

    for (var bits = 0; bits < 64; bits++) {
      out.add(slot(bits: bits));
    }
    // Every combination of present and absent optional fields.
    for (var mask = 0; mask < 64; mask++) {
      for (final value in const ['', 'Value', 'required']) {
        String? pick(int bit) => mask & bit != 0 ? value : null;
        out.add(
          slot(
            bits: mask,
            dartType: pick(1),
            helper: pick(2),
            variants: mask & 4 == 0
                ? null
                : value.isEmpty
                ? const {}
                : {'zeta': 'Zeta', value: value, 'alpha': 'Alpha'},
            attribute: pick(8),
            defaultsFrom: pick(16),
            reason: pick(32),
          ),
        );
      }
    }
    for (final (i, odd) in _odd.indexed) {
      final other = _odd[(i + 1) % _odd.length];
      out
        ..add(
          slot(
            tf: odd,
            dart: _camel(odd),
            dartType: odd,
            helper: odd,
            variants: {odd: other, other: odd},
            attribute: odd,
            defaultsFrom: odd,
            reason: odd,
          ),
        )
        ..add(
          slot(
            tf: odd,
            dart: other,
            dartType: odd,
            helper: odd,
            attribute: odd,
            reason: odd,
          ),
        )
        ..add(slot(tf: odd, dart: odd, attribute: odd));
    }
  }
  return out;
}

void main() {
  final emitter = MigrateManifestEmitter();

  final slots = _slots();
  final entries = [
    gen.MigrateEntryData(
      tfType: 'x_a',
      className: 'XA',
      barrel: 'things',
      kind: 'resource',
      slots: slots,
      getters: [
        const gen.MigrateGetterData(
          tfName: 'zone_id',
          dartName: 'zoneId',
          dartType: 'String',
        ),
        const gen.MigrateGetterData(
          tfName: 'a',
          dartName: 'b',
          dartType: 'Map<String, String>',
        ),
        for (final (i, odd) in _odd.indexed)
          gen.MigrateGetterData(
            tfName: odd,
            dartName: i.isEven ? _camel(odd) : 'other',
            dartType: odd,
          ),
      ],
      principal: true,
      sensitiveFields: ['z.secret', 'a.*.secret', ..._odd],
    ),
    const gen.MigrateEntryData(
      tfType: 'x_a',
      className: 'DataXA',
      barrel: 'data',
      kind: 'dataSource',
      slots: [],
      getters: [],
    ),
    for (final odd in _odd)
      gen.MigrateEntryData(
        tfType: 'x_b$odd',
        className: odd,
        barrel: odd,
        kind: 'resource',
        slots: const [],
        getters: const [],
      ),
  ];
  final helpers = [
    gen.MigrateHelperData(
      className: 'Full',
      slots: slots.take(200).toList(),
      shorthand: 'full',
      reason: 'spreads a dynamic key',
    ),
    const gen.MigrateHelperData(className: 'Empty', slots: []),
    const gen.MigrateHelperData(
      className: 'Blank',
      slots: [],
      shorthand: '',
      reason: '',
    ),
    const gen.MigrateHelperData(className: 'Why', slots: [], reason: 'why'),
    for (final odd in _odd)
      gen.MigrateHelperData(
        className: 'H$odd',
        slots: const [],
        shorthand: odd,
        reason: odd,
      ),
  ];
  final enums = [
    gen.MigrateEnumData(
      name: 'Odd',
      members: {for (final (i, odd) in _odd.reversed.indexed) odd: _odd[i]},
    ),
    const gen.MigrateEnumData(name: 'None', members: {}),
    for (final odd in _odd)
      gen.MigrateEnumData(name: 'E$odd', members: {'same': 'same'}),
  ];

  List<T> sorted<T>(List<T> items, String Function(T) key) =>
      [...items]..sort((a, b) => key(a).compareTo(key(b)));

  final builds = [
    gen.MigrateEntryBuild(entry: entries[1], helpers: helpers, enums: enums),
    for (final e in [entries[0], ...entries.skip(2).toList().reversed])
      gen.MigrateEntryBuild(entry: e, helpers: const [], enums: const []),
  ];
  final expectedEntries = [
    entries[0],
    entries[1],
    ...sorted(entries.skip(2).toList(), (e) => e.tfType),
  ];

  _Fields expected({required bool caseInsensitive}) => {
    'package': 'terradart_x',
    'entries': expectedEntries.map(_genEntry).toList(),
    'helpers': [
      for (final h in sorted(helpers, (h) => h.className))
        [h.className, _genHelper(h)],
    ],
    'enums': [
      for (final e in sorted(enums, (e) => e.name)) [e.name, _genEnum(e)],
    ],
    'caseInsensitiveEnums': caseInsensitive,
  };

  test('the comparison covers every field of both models', () {
    final model = _declaredFields(
      'packages/terradart_migrate/lib/src/migrate_manifest.dart',
    );
    final data = _declaredFields(
      'packages/terradart_codegen/lib/src/codegen/migrate/'
      'migrate_manifest_data.dart',
    );
    final covered = {
      'MigrateSlot': _genSlot(slots.first).keys.toSet(),
      'MigrateGetter': _genGetter(entries.first.getters.first).keys.toSet(),
      'MigrateEntry': _genEntry(entries.first).keys.toSet(),
      'MigrateHelper': _genHelper(helpers.first).keys.toSet(),
      'MigrateEnum': _genEnum(enums.first).keys.toSet(),
    };
    for (final MapEntry(key: name, value: fields) in covered.entries) {
      expect(fields, model[name], reason: '$name: extend this test');
      expect(fields, data['${name}Data'], reason: '${name}Data');
    }
    expect(
      expected(caseInsensitive: false).keys.toSet(),
      model['MigrateManifest'],
    );
    expect(
      gen.MigrateSlotKind.values.map((k) => k.name),
      MigrateSlotKind.values.map((k) => k.name),
    );
  });

  for (final caseInsensitive in [false, true]) {
    test('every field round-trips '
        '(caseInsensitiveEnums: $caseInsensitive)', () {
      final want = expected(caseInsensitive: caseInsensitive);
      final payload = emitter.encode(
        builds,
        package: 'terradart_x',
        caseInsensitiveEnums: caseInsensitive,
      );
      expect(
        payload.codeUnits.every((c) => c == 0x0a || (c >= 0x20 && c < 0x7f)),
        isTrue,
        reason: 'the payload is printable ASCII',
      );
      expect(payload, isNot(contains("'")));
      expect(_manifest(decodeMigrateManifest(payload)), want);
      final lazy = lazyMigrateManifest(payload);
      expect(lazy.entryFor('x_a', CatalogKind.dataSource)?.className, 'DataXA');
      expect(_manifest(lazy), want);
      final source = emitter.emit(
        builds,
        package: 'terradart_x',
        caseInsensitiveEnums: caseInsensitive,
      );
      expect(_manifest(decodeMigrateManifestSource(source)), want);
    });
  }

  test('an empty manifest round-trips', () {
    final m = decodeMigrateManifestSource(
      emitter.emit(const [], package: 'terradart_x'),
    );
    expect(m.package, 'terradart_x');
    expect(m.entries, isEmpty);
    expect(m.helpers, isEmpty);
    expect(m.enums, isEmpty);
  });

  test('every committed manifest re-encodes to the same payload', () {
    gen.MigrateSlotData slot(MigrateSlot s) => gen.MigrateSlotData(
      tfName: s.tfName,
      dartName: s.dartName,
      kind: gen.MigrateSlotKind.values.byName(s.kind.name),
      required: s.required,
      repeated: s.repeated,
      keyed: s.keyed,
      wrapped: s.wrapped,
      positional: s.positional,
      merged: s.merged,
      dartType: s.dartType,
      helper: s.helper,
      variants: s.variants,
      attribute: s.attribute,
      defaultsFrom: s.defaultsFrom,
      reason: s.reason,
    );
    final lanes = parseWrapLanes(File(providersPath).readAsStringSync());
    for (final lane in lanes) {
      final m = manifestForPackage(lane.outputPackage.split('/').last)!;
      final again = emitter.encode(
        [
          for (final (i, e) in m.entries.indexed)
            gen.MigrateEntryBuild(
              entry: gen.MigrateEntryData(
                tfType: e.tfType,
                className: e.className,
                barrel: e.barrel,
                kind: e.kind.name,
                slots: e.slots.map(slot).toList(),
                getters: [
                  for (final g in e.getters)
                    gen.MigrateGetterData(
                      tfName: g.tfName,
                      dartName: g.dartName,
                      dartType: g.dartType,
                    ),
                ],
                principal: e.principal,
                sensitiveFields: e.sensitiveFields,
              ),
              helpers: [
                if (i == 0)
                  for (final h in m.helpers.values)
                    gen.MigrateHelperData(
                      className: h.className,
                      slots: h.slots.map(slot).toList(),
                      shorthand: h.shorthand,
                      reason: h.reason,
                    ),
              ],
              enums: [
                if (i == 0)
                  for (final en in m.enums.values)
                    gen.MigrateEnumData(name: en.name, members: en.members),
              ],
            ),
        ],
        package: m.package,
        caseInsensitiveEnums: m.caseInsensitiveEnums,
      );
      final source = File(lane.migrateManifest).readAsStringSync();
      expect(source.contains("r'''\n$again'''"), isTrue, reason: lane.name);
    }
  });
}
