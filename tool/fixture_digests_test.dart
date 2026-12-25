import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:test/test.dart';

import 'fixture_digests.dart';

void main() {
  late Directory dir;
  File file(String name) => File(p.join(dir.path, name));
  void write(String name, String text) => file(name)
    ..createSync(recursive: true)
    ..writeAsStringSync(text);
  List<String> drift() => [for (final d in fixtureDrift(dir.path)) d.reason];

  setUp(() {
    dir = Directory.systemTemp.createTempSync('digests_');
    write('schema.json', '{"description": "upstream"}\n');
    write('provider_version.txt', '1.0.0\n');
    write('hints/a.yaml', 'values: [A]\n');
    write('hints/data/b.yaml', 'values: [B]\n');
    write('hints/README.md', 'prose\n');
    write('mm/c.yaml', 'name: C\n');
    for (final part in FixturePart.values) {
      recordFixture(dir.path, part);
    }
  });
  tearDown(() => dir.deleteSync(recursive: true));

  test('is clean after the tools recorded what they wrote', () {
    expect(drift(), isEmpty);
  });

  test('names a file that was edited, added or deleted', () {
    write('schema.json', '{"description": "mine"}\n');
    write('hints/new.yaml', 'values: [N]\n');
    file('mm/c.yaml').deleteSync();
    expect(drift(), [
      'hints/new.yaml has no digest in digests.yaml',
      'mm/c.yaml is in digests.yaml but missing',
      'schema.json does not match its digest in digests.yaml',
    ]);
  });

  test('a tool never records the edit of another part', () {
    write('hints/a.yaml', 'values: [A, MINE]\n');
    recordFixture(dir.path, FixturePart.schema);
    recordFixture(dir.path, FixturePart.mm);
    expect(drift(), ['hints/a.yaml does not match its digest in digests.yaml']);
    recordFixture(dir.path, FixturePart.hints);
    expect(drift(), isEmpty);
  });

  test('a tool that wrote some files records only those', () {
    write('mm/c.yaml', 'name: MINE\n');
    write('mm/d.yaml', 'name: D\n');
    recordFixture(dir.path, FixturePart.mm, written: {'mm/d.yaml'});
    expect(drift(), ['mm/c.yaml does not match its digest in digests.yaml']);
  });

  test('a deleted file leaves the record unless its fetch failed', () {
    file('mm/c.yaml').deleteSync();
    recordFixture(
      dir.path,
      FixturePart.mm,
      written: const {},
      failed: {'mm/c.yaml'},
    );
    expect(drift(), ['mm/c.yaml is in digests.yaml but missing']);
    recordFixture(dir.path, FixturePart.mm, written: const {});
    expect(drift(), isEmpty);
  });

  test('ignores READMEs, CRLF checkouts and what roots.yaml pins', () {
    write('hints/README.md', 'other prose\n');
    write('provider_version.txt', '1.0.0\r\n');
    write('discovery/pubsub.v1.json', '{}');
    expect(drift(), isEmpty);
    write('discovery/roots.yaml', 'digests: {}\n');
    expect(drift(), ['discovery/roots.yaml has no digest in digests.yaml']);
  });
}
