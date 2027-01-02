import 'package:terradart_migrate/src/migrate_manifest_decoder.dart';
import 'package:test/test.dart';

const _header = 'migrate-manifest 1 terradart_x caseInsensitiveEnums\n';

const _payload =
    '$_header'
    'resource x_thing XThing things principal\n'
    '  scalar display_name String required\n'
    '  reference network_id XNetwork id\n'
    '  helper rules XThingRule repeated\n'
    '  sealed =source merged\n'
    '    bucket XThingBucket\n'
    '    image XThingImage\n'
    '  scalar zone String defaultsFrom=networkId\n'
    '  manual odd "not derivable"\n'
    '  get id\n'
    '  get tag_map Map<String, String>\n'
    '  sensitive secret\n'
    'dataSource x_thing DataXThing data\n'
    'helper XThingBucket .bucket reason="why not"\n'
    '  scalar name=bucketName String required positional\n'
    'enum XThingTier\n'
    '  GOLD gold\n'
    '  "Free\\ttier" freeTier\n'
    'end\n';

String _wrap(String body) => '$_header${body}end\n';

Matcher _malformed(String message) => throwsA(
  isA<FormatException>().having(
    (e) => e.message,
    'message',
    allOf(startsWith('Malformed migration manifest'), contains(message)),
  ),
);

void main() {
  test('decodes every kind of record', () {
    final m = decodeMigrateManifest(_payload);
    expect(m.package, 'terradart_x');
    expect(m.caseInsensitiveEnums, isTrue);
    expect(m.entries.map((e) => e.className), ['XThing', 'DataXThing']);

    final e = m.entries.first;
    expect(e.tfType, 'x_thing');
    expect(e.barrel, 'things');
    expect(e.kind, CatalogKind.resource);
    expect(e.principal, isTrue);
    expect(e.sensitiveFields, ['secret']);
    expect(e.slots.map((s) => '${s.tfName}>${s.dartName}'), [
      'display_name>displayName',
      'network_id>networkId',
      'rules>rules',
      '>source',
      'zone>zone',
      'odd>odd',
    ]);
    expect(e.slots[0].required, isTrue);
    expect(e.slots[0].wrapped, isTrue);
    expect(e.slots[0].variants, isNull);
    expect(e.slots[1].attribute, 'id');
    expect(e.slots[2].helper, 'XThingRule');
    expect(e.slots[2].repeated, isTrue);
    expect(e.slots[2].wrapped, isFalse);
    expect(e.slots[3].merged, isTrue);
    expect(e.slots[3].variants, {
      'bucket': 'XThingBucket',
      'image': 'XThingImage',
    });
    expect(e.slots[4].defaultsFrom, 'networkId');
    expect(e.slots[5].reason, 'not derivable');
    expect(e.getters.map((g) => '${g.dartName}:${g.dartType}'), [
      'id:String',
      'tagMap:Map<String, String>',
    ]);

    final h = m.helpers['XThingBucket']!;
    expect(h.shorthand, 'bucket');
    expect(h.reason, 'why not');
    expect(h.slots.single.dartName, 'bucketName');
    expect(h.slots.single.positional, isTrue);
    expect(m.enums['XThingTier']!.members, {
      'GOLD': 'gold',
      'Free\ttier': 'freeTier',
    });
  });

  test('decoded collections are unmodifiable', () {
    for (final m in [
      decodeMigrateManifest(_payload),
      lazyMigrateManifest(_payload),
      decodeMigrateManifest(_wrap('')),
    ]) {
      expect(() => m.entries.add(_entry), throwsUnsupportedError);
      expect(m.helpers.clear, throwsUnsupportedError);
      expect(m.enums.clear, throwsUnsupportedError);
    }
    final m = decodeMigrateManifest(_payload);
    final full = m.entries.first;
    for (final e in m.entries) {
      expect(() => e.slots.add(full.slots.first), throwsUnsupportedError);
      expect(() => e.getters.add(full.getters.first), throwsUnsupportedError);
      expect(() => e.sensitiveFields.add('x'), throwsUnsupportedError);
    }
    expect(m.entries.first.slots[3].variants!.clear, throwsUnsupportedError);
    expect(m.helpers.values.single.slots.clear, throwsUnsupportedError);
    expect(m.enums.values.single.members.clear, throwsUnsupportedError);
  });

  group('lazyMigrateManifest', () {
    // The body fails to decode, which shows when decoding happens.
    final broken = _wrap('resource x_thing XThing things\n  bogus a\n');

    test('reads the package and answers a miss without decoding', () {
      final m = lazyMigrateManifest(broken);
      expect(m.package, 'terradart_x');
      expect(m.entryFor('y_other', CatalogKind.resource), isNull);
      expect(
        () => m.entryFor('x_thing', CatalogKind.resource),
        _malformed("unknown slot kind 'bogus a'"),
      );
      expect(() => m.entries, throwsFormatException);
      expect(() => m.helpers, throwsFormatException);
      expect(() => m.enums, throwsFormatException);
      expect(() => m.caseInsensitiveEnums, throwsFormatException);
    });

    test('a malformed record is reported by any lookup', () {
      final m = lazyMigrateManifest(_wrap('resourse x_thing XThing things\n'));
      expect(m.package, 'terradart_x');
      expect(
        () => m.entryFor('y_other', CatalogKind.resource),
        _malformed('unknown record'),
      );
    });

    test('rejects a malformed header at once', () {
      expect(() => lazyMigrateManifest('nope\n'), _malformed('header'));
    });

    test('decodes once and looks entries up by type and kind', () {
      final m = lazyMigrateManifest(_payload);
      final data = m.entryFor('x_thing', CatalogKind.dataSource);
      expect(data, same(m.entries[1]));
      expect(m.entryFor('x_thing', CatalogKind.resource), same(m.entries[0]));
      expect(m.entryFor('x_none', CatalogKind.resource), isNull);
      expect(m.entries, same(m.entries));
      expect(m.caseInsensitiveEnums, isTrue);
    });
  });

  group('decodeMigrateManifestSource', () {
    const source = "final m = lazyMigrateManifest(r'''\n$_payload''');\n";

    test('reads the embedded payload, with CRLF line ends too', () {
      expect(isEncodedManifestSource(source), isTrue);
      expect(decodeMigrateManifestSource(source).entries, hasLength(2));
      expect(
        decodeMigrateManifestSource(source.replaceAll('\n', '\r\n')).entries,
        hasLength(2),
      );
    });

    test('rejects source without a whole payload', () {
      expect(isEncodedManifestSource('void main() {}'), isFalse);
      expect(
        () => decodeMigrateManifestSource('void main() {}'),
        _malformed('no r'),
      );
      expect(
        () => decodeMigrateManifestSource("f(r'''\n$_payload"),
        _malformed('unterminated payload'),
      );
    });
  });

  group('rejects', () {
    const entry = 'resource x_a XA a\n';
    final cases = <String, (String, String)>{
      'empty input': ('', "line 1: expected a 'migrate-manifest' header"),
      'another version': (
        'migrate-manifest 2 terradart_x\nend\n',
        "unsupported format version '2'",
      ),
      'no package': ('migrate-manifest 1\nend\n', 'missing a package name'),
      'unknown header flag': (
        'migrate-manifest 1 terradart_x fast\nend\n',
        "unknown header flag 'fast'",
      ),
      'no final newline': ('${_header}end', 'no final newline'),
      'no end': (_header, "of terradart_x at line 2: missing 'end' record"),
      'text after end': ('${_wrap('')}enum E\n', "line 3: text after 'end'"),
      'unknown record': (_wrap('thing a\n'), "unknown record 'thing a'"),
      'blank line': (_wrap('\n'), 'unknown record'),
      'stray child': (_wrap('  get a\n'), 'unknown record'),
      'short entry': (_wrap('resource x_a XA\n'), 'line 2: missing a barrel'),
      'unknown entry flag': (
        _wrap('resource x_a XA a b\n'),
        "unknown entry flag 'b'",
      ),
      'duplicate entry': (_wrap('$entry$entry'), 'line 3: duplicate entry'),
      'entry after helper': (_wrap('helper H\n$entry'), 'entry after'),
      'helper after enum': (_wrap('enum E\nhelper H\n'), 'helper after enums'),
      'duplicate helper': (_wrap('helper H\nhelper H\n'), 'duplicate helper'),
      'duplicate enum': (_wrap('enum E\nenum E\n'), 'duplicate enum'),
      'bad indent': (_wrap('$entry get a\n'), 'two spaces of indent'),
      'deep indent': (_wrap('$entry    a B\n'), 'unknown slot kind'),
      'slot without name': (_wrap('$entry  scalar\n'), 'line 3: missing'),
      'unknown kind': (_wrap('$entry  blob a\n'), "unknown slot kind 'blob"),
      'unknown flag': (
        _wrap('$entry  scalar a String loud\n'),
        "unknown slot flag 'loud'",
      ),
      'repeated flag': (
        _wrap('$entry  scalar a required required\n'),
        "flag 'required' given twice",
      ),
      'both wrappings': (
        _wrap('$entry  scalar a wrapped bare\n'),
        "both 'wrapped' and 'bare'",
      ),
      'unknown field': (_wrap('$entry  scalar a b=c\n'), "slot field 'b'"),
      'repeated field': (
        _wrap('$entry  scalar a String dartType=int\n'),
        "'dartType' given twice",
      ),
      'extra quoted value': (
        _wrap('$entry  sealed a "b"\n'),
        'unexpected quoted value',
      ),
      'double space': (_wrap('$entry  scalar a  b\n'), 'expected a value'),
      'trailing space': (_wrap('$entry  scalar a \n'), 'expected a value'),
      'dangling comma': (
        _wrap('$entry  get a Map<String, \n'),
        'expected a type argument',
      ),
      'variants flag and lines': (
        _wrap('$entry  sealed a variants\n    b C\n'),
        'empty map only',
      ),
      'duplicate variant': (
        _wrap('$entry  sealed a\n    b C\n    b D\n'),
        "line 5: duplicate key 'b'",
      ),
      'slot after getter': (
        _wrap('$entry  get a\n  scalar b\n'),
        'slot after getters',
      ),
      'getter after sensitive': (
        _wrap('$entry  sensitive a\n  get b\n'),
        "getter after 'sensitive'",
      ),
      'extra getter field': (_wrap('$entry  get a int b\n'), "unexpected 'b'"),
      'bad helper field': (_wrap('helper H x\n'), "expected '.shorthand'"),
      'member without value': (_wrap('enum E\n  A\n'), 'missing a value'),
      'unterminated quote': (_wrap('enum "E\n'), 'unterminated quoted value'),
      'text after quote': (_wrap('enum "E"x\n'), "unexpected character 'x'"),
      'unknown escape': (_wrap('enum "\\q"\n'), r'unknown escape \q'),
      'bad unicode escape': (_wrap('enum "\\u12G4"\n'), r'bad \u escape'),
      'cut unicode escape': ('${_header}enum "\\u12\n', r'bad \u escape'),
      'raw control character': (_wrap('enum "a\tb"\n'), 'U+0009'),
    };
    for (final MapEntry(key: name, value: (payload, message))
        in cases.entries) {
      test(name, () {
        expect(() => decodeMigrateManifest(payload), _malformed(message));
      });
    }

    test('every truncation of a valid payload', () {
      for (var n = 0; n < _payload.length; n++) {
        expect(
          () => decodeMigrateManifest(_payload.substring(0, n)),
          throwsFormatException,
          reason: 'cut at $n',
        );
      }
    });
  });
}

const _entry = MigrateEntry(
  tfType: 't',
  className: 'T',
  barrel: 'b',
  kind: CatalogKind.resource,
  slots: [],
  getters: [],
);
