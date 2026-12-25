import 'package:test/test.dart';

import 'check_migrating_entries.dart';

const _pkg = 'terradart_google';

Map<String, Object?> _slot(
  String owner, {
  String sig = 'scalar|String||||',
  bool required = false,
}) => {'sig': sig, 'required': required, 'owner': 'class:$_pkg:$owner'};

ApiSurface _surface(Map<String, Map<String, Object?>> entries) => {
  for (final MapEntry(:key, :value) in entries.entries)
    key.replaceFirst(':', ':$_pkg:'): value,
};

final _topic = _surface({
  'class:GoogleTopic': {'sig': 'barrel=pubsub'},
  'slot:GoogleTopic.name': _slot('GoogleTopic', required: true),
  'slot:GoogleTopic.labels': _slot('GoogleTopic'),
  'slot:GoogleTopic.push': _slot('GoogleTopic', sig: 'helper||PushConfig|||'),
  'getter:GoogleTopic.id': {'sig': 'String|id'},
  'helper:PushConfig': {'sig': ''},
  'slot:PushConfig.endpoint': _slot('PushConfig'),
  'enum:TopicMode.pull': {'sig': 'PULL'},
  'slot:GoogleTopic.source': _slot('GoogleTopic', sig: 'sealed|||||'),
  'variant:GoogleTopic.source/disk_id': {'sig': 'TopicSourceDiskId'},
});

ApiSurface _without(ApiSurface surface, String part) => {
  for (final e in surface.entries)
    if (!e.key.contains(part)) e.key: e.value,
};

ApiSurface _with(String key, Map<String, Object?> value) => {
  ..._topic,
  ..._surface({key: value}),
};

List<BrokenApi> _broken(
  ApiSurface head, {
  ApiSurface? base,
  ApiSurface? release,
  Set<String> published = const {_pkg},
}) => brokenApis(
  base: base ?? _topic,
  head: head,
  release: release ?? _topic,
  published: published,
);

List<String> _lines(List<BrokenApi> broken) => [
  for (final api in broken) '${api.label}: ${api.changes.join(', ')}',
];

void main() {
  group('brokenApis names', () {
    void names(String what, ApiSurface head, List<String> expected) =>
        test(what, () => expect(_lines(_broken(head)), expected));

    names('nothing when nothing broke', _topic, []);
    names(
      'nothing for an addition',
      _with('slot:GoogleTopic.extra', _slot('GoogleTopic')),
      [],
    );
    names('a removed argument', _without(_topic, '.labels'), [
      'GoogleTopic.labels: argument removed',
    ]);
    names(
      'a changed argument',
      _with(
        'slot:GoogleTopic.labels',
        _slot('GoogleTopic', sig: 'enumValue|TopicMode||||'),
      ),
      [
        'GoogleTopic.labels: argument changed '
            '(scalar String → enumValue TopicMode)',
      ],
    );
    names(
      'an argument that became required',
      _with('slot:GoogleTopic.labels', _slot('GoogleTopic', required: true)),
      ['GoogleTopic.labels: argument now required'],
    );
    names(
      'a new required argument',
      _with('slot:GoogleTopic.extra', _slot('GoogleTopic', required: true)),
      ['GoogleTopic.extra: argument new required'],
    );
    names('a removed getter', _without(_topic, '.id'), [
      'GoogleTopic.id: getter removed',
    ]);
    names(
      'a removed enum member',
      {
        ..._without(_topic, '.pull'),
        ..._surface({
          'enum:TopicMode.push': {'sig': 'PUSH'},
        }),
      },
      ['TopicMode.pull: enum member removed'],
    );
    names('a removed variant', _without(_topic, '/disk_id'), [
      'GoogleTopic.source.diskId: variant removed',
    ]);
    names(
      'a renamed variant class',
      _with('variant:GoogleTopic.source/disk_id', {'sig': 'TopicDisk'}),
      ['TopicSourceDiskId: type changed (TopicSourceDiskId → TopicDisk)'],
    );
    names(
      'a removed variant beside another change of its argument',
      {
        ..._without(_topic, '/disk_id'),
        ..._surface({
          'slot:GoogleTopic.source': _slot(
            'GoogleTopic',
            sig: 'sealed|||||',
            required: true,
          ),
          'variant:GoogleTopic.source/image_id': {
            'sig': 'TopicSourceImageId',
            'owner': 'slot:$_pkg:GoogleTopic.source',
          },
        }),
      },
      [
        'GoogleTopic.source: argument now required',
        'GoogleTopic.source.diskId: variant removed',
      ],
    );
    names(
      'an argument that is no longer sealed, not each variant',
      {
        ..._without(_topic, '/disk_id'),
        ..._surface({'slot:GoogleTopic.source': _slot('GoogleTopic')}),
      },
      ['GoogleTopic.source: argument changed (sealed → scalar String)'],
    );
    names(
      'a removed type once, for all its members',
      {
        'class:$_pkg:GoogleOther': {'sig': 'barrel=pubsub'},
      },
      ['GoogleTopic: type removed', 'TopicMode: type removed'],
    );
    names(
      'a renamed helper, not the argument that follows it',
      {
        ..._without(_topic, 'PushConfig'),
        ..._surface({
          'helper:Push': {'sig': ''},
          'slot:Push.endpoint': _slot('Push'),
          'slot:GoogleTopic.push': _slot('GoogleTopic', sig: 'helper||Push|||'),
        }),
      },
      ['PushConfig: type removed'],
    );
  });

  group('brokenApis compares with the newest release', () {
    final unreleased = _with('slot:GoogleTopic.extra', _slot('GoogleTopic'));

    test('an API no release has can still change', () {
      expect(_broken(_topic, base: unreleased), isEmpty);
    });

    test('a break an earlier pull request made is not this one', () {
      final head = _without(_topic, '.labels');
      expect(_broken(head, base: head), isEmpty);
    });

    test('an earlier argument change does not hide a variant removal', () {
      final base = _with(
        'slot:GoogleTopic.source',
        _slot('GoogleTopic', sig: 'sealed|||||', required: true),
      );
      expect(_lines(_broken(_without(base, '/disk_id'), base: base)), [
        'GoogleTopic.source.diskId: variant removed',
      ]);
    });

    test('a package without a published release has no user', () {
      expect(_broken(_without(_topic, '.labels'), published: {}), isEmpty);
    });

    test(
      'a published package its release tag lacks compares with the base',
      () {
        expect(_lines(_broken(_without(_topic, '.labels'), release: {})), [
          'GoogleTopic.labels: argument removed',
        ]);
      },
    );
  });

  group('unrecorded', () {
    final broken = _broken(_without(_topic, '.labels'));
    void records(String what, String section, {bool recorded = true}) => test(
      what,
      () => expect(
        unrecorded(broken, section),
        recorded ? isEmpty : hasLength(1),
      ),
    );

    records('a paragraph', 'Removed `GoogleTopic.labels`.');
    records(
      'a wrapped paragraph',
      'The argument `labels`\nof `GoogleTopic` is gone.',
    );
    records(
      'a list item with its nested items',
      '- `GoogleTopic`:\n  - loses `labels`\n',
    );
    records(
      'a table row',
      '| Type | Argument |\n|---|---|\n| `GoogleTopic` | `labels` |',
    );
    records('a Before / After row', '''
| Before | After |
|---|---|
| `GoogleTopic(name: ..., labels: ...)` | `GoogleTopic(name: ...)` |
''');

    records('no entry', '', recorded: false);
    records('prose outside code', 'GoogleTopic loses labels.', recorded: false);
    records('the type alone', 'Changed `GoogleTopic`.', recorded: false);
    records(
      'the type and the argument in separate blocks',
      '- `GoogleTopic` changed.\n- `labels` is gone.\n',
      recorded: false,
    );
    records(
      'a longer name',
      'Removed `GoogleTopicIamMember.labels`.',
      recorded: false,
    );
    records('an argument a Before / After row leaves unchanged', '''
| Before | After |
|---|---|
| `GoogleTopic(labels: ..., old: ...)` | `GoogleTopic(labels: ..., new: ...)` |
''', recorded: false);

    records('an argument a nested call leaves unchanged', '''
| Before | After |
|---|---|
| `Foo(topic: GoogleTopic(labels: ..., old: 1))` | `Foo(topic: .literal(GoogleTopic(labels: ..., new: 1)))` |
''', recorded: false);
    records('an argument a nested call drops', '''
| Before | After |
|---|---|
| `Foo(topics: [GoogleTopic(name: ..., labels: ...)])` | `Foo(topics: [GoogleTopic(name: ...)])` |
''');
    records('an argument one of two equal calls drops', '''
| Before | After |
|---|---|
| `Foo(topics: [GoogleTopic(labels: ...), GoogleTopic(labels: ...)])` | `Foo(topics: [GoogleTopic(labels: ...), GoogleTopic()])` |
''');
    records('an argument that moves to another type', '''
| Before | After |
|---|---|
| `GoogleTopic(labels: {'a': 'b'})` | `GoogleOther(labels: {'a': 'b'})` |
''');

    test('a variant by its name or its class', () {
      final variant = _broken(_without(_topic, '/disk_id'));
      for (final name in ['.diskId', 'TopicSourceDiskId']) {
        expect(
          unrecorded(variant, '`GoogleTopic` `source` loses `$name`.'),
          isEmpty,
        );
      }
      expect(unrecorded(variant, '`GoogleTopic.source` changed.'), isNotEmpty);
    });
  });

  group('unreleasedSection', () {
    String top(String heading, List<String> published) => unreleasedSection(
      '# Migrating\n\n## $heading\n\nnew\n\n## 0.1.x → 0.2.0\n\nold\n',
      published,
    );

    test('is the Unreleased section', () {
      expect(
        top('Unreleased', ['0.3.0']),
        allOf(contains('new'), isNot(contains('old'))),
      );
    });

    test('is the section a release PR renamed, until pub.dev has it', () {
      expect(top('0.2.x → 0.3.0', ['0.1.0', '0.2.4']), contains('new'));
      expect(top('0.2.x → 0.3.0', ['0.2.4', '0.3.0']), isEmpty);
      expect(top('0.2.x → 0.3.0', ['0.2.4', '0.3.1']), isEmpty);
    });
  });
}
