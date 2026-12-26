import 'dart:io';

import 'package:terradart_migrate/terradart_migrate.dart';
import 'package:test/test.dart';
import 'package:yaml/yaml.dart';

import 'bump_references.dart';

MigrateSlot _slot(String name, {String? references}) => MigrateSlot(
  tfName: name,
  dartName: name,
  kind: references == null ? MigrateSlotKind.scalar : MigrateSlotKind.reference,
  required: false,
  dartType: references ?? 'String',
  attribute: references == null ? null : 'id',
);

MigrateEntry _entry(String type, String className, List<MigrateSlot> slots) =>
    MigrateEntry(
      tfType: type,
      className: className,
      barrel: 'x',
      kind: CatalogKind.resource,
      slots: slots,
      getters: const [],
    );

void main() {
  group('ReferenceNet', () {
    final net = ReferenceNet([
      MigrateManifest(
        package: 'terradart_a',
        entries: [
          _entry('a_vault', 'AVault', [_slot('account_id')]),
          _entry('a_job', 'AJob', [
            _slot('source', references: 'AVault'),
            _slot('account_id'),
          ]),
          _entry('a_copy', 'ACopy', [_slot('account_id')]),
        ],
        helpers: const {},
        enums: const {},
      ),
    ]);

    test('flags a factory name, a leaf typed elsewhere and an ID suffix', () {
      expect(net.why('a_new', 'vault_ref'), 'named after `a_vault`');
      expect(
        net.why('a_new', 'rule.source'),
        'references `a_vault` on 1 other type',
      );
      expect(net.why('a_new', 'peer_arn'), 'ends in `_arn`');
    });

    test('passes a plain value, its own ID and a string seen everywhere', () {
      expect(net.why('a_new', 'description'), isNull);
      expect(net.why('a_vault', 'vault_id'), isNull);
      expect(net.why('a_new_thing', 'thing_id'), isNull);
      expect(net.why('a_new', 'account_id'), isNull);
    });
  });

  test('diffReferences reports only what the bump changed', () {
    const before = ReferenceState(
      typed: {'a_job.vault': 'AVault'},
      strings: {'a_job.name', 'a_job.old_id'},
      paramOrder: {
        'a_job': {'name', 'vault'},
      },
      awaitingReview: {'a_job.old_id': 'awaiting-review: old'},
      dropped: {'a_job.old_arn'},
    );
    const after = ReferenceState(
      typed: {
        'a_job.vault': 'AVault',
        'a_job.source': 'AVault',
        'a_new.source': 'AVault',
      },
      strings: {'a_job.name', 'a_job.old_id', 'a_new.vault_id', 'a_new.uri_id'},
      paramOrder: {
        'a_job': {'name', 'vault', 'source'},
        'a_new': {'source'},
      },
      awaitingReview: {
        'a_job.old_id': 'awaiting-review: old',
        'a_new.vault_id': 'awaiting-review: is it a a_vault?',
      },
      dropped: {'a_job.old_arn', 'a_job.peer_arn'},
    );
    final diff = diffReferences(
      ReferenceState.fromJson(before.toJson()),
      after,
      (type, path) => 'guess',
    );
    expect(diff, {
      'typed': {'a_job.source': 'AVault', 'a_new.source': 'AVault'},
      'paramOrder': ['a_job.source'],
      'awaitingReview': {'a_new.vault_id': 'awaiting-review: is it a a_vault?'},
      'maybe': {
        'a_new.uri_id': 'guess',
        'a_job.peer_arn':
            'guess; not in the constructor, see tool/dropped_input_debt.yaml',
      },
    });
  });

  test('schema-bump.yml hands the reference check to the drift report', () {
    final workflow =
        loadYaml(File('.github/workflows/schema-bump.yml').readAsStringSync())
            as YamlMap;
    final steps =
        ((workflow['jobs'] as YamlMap)['bump'] as YamlMap)['steps'] as YamlList;
    final runs = [for (final step in steps) '${(step as YamlMap)['run']}'];
    int at(String command) => runs.indexWhere((run) => run.contains(command));
    final order = [
      at('bump_references.dart dump'),
      at('wrap_lanes.dart --lane "\$LANE" --gate regen'),
      at('bump_references.dart diff'),
      at('api_diff.json references.json'),
      at('generate_drift_report.dart'),
    ];
    expect(order, isNot(contains(-1)));
    expect(order, [...order]..sort());
  });
}
