import 'dart:convert';

import 'package:terradart_hcl/terradart_hcl.dart';
import 'package:terradart_migrate/terradart_migrate.dart';
import 'package:test/test.dart';

const _manifest = MigrateManifest(
  package: 'terradart_google',
  entries: [
    MigrateEntry(
      tfType: 'google_x_network',
      className: 'GoogleXNetwork',
      barrel: 'x',
      kind: CatalogKind.resource,
      slots: [
        MigrateSlot(
          tfName: 'name',
          dartName: 'name',
          kind: MigrateSlotKind.scalar,
          required: true,
          dartType: 'String',
        ),
      ],
      getters: [
        MigrateGetter(tfName: 'id', dartName: 'id', dartType: 'String'),
        MigrateGetter(
          tfName: 'self_link',
          dartName: 'selfLink',
          dartType: 'String',
        ),
      ],
    ),
    MigrateEntry(
      tfType: 'google_x_network',
      className: 'DataGoogleXNetwork',
      barrel: 'x',
      kind: CatalogKind.dataSource,
      slots: [
        MigrateSlot(
          tfName: 'name',
          dartName: 'name',
          kind: MigrateSlotKind.scalar,
          required: true,
          dartType: 'String',
        ),
      ],
      getters: [
        MigrateGetter(
          tfName: 'self_link',
          dartName: 'selfLink',
          dartType: 'String',
        ),
      ],
    ),
    MigrateEntry(
      tfType: 'google_x_bucket',
      className: 'GoogleXBucket',
      barrel: 'x',
      kind: CatalogKind.resource,
      slots: [
        MigrateSlot(
          tfName: 'name',
          dartName: 'name',
          kind: MigrateSlotKind.scalar,
          required: true,
          dartType: 'String',
        ),
      ],
      getters: [
        MigrateGetter(tfName: 'id', dartName: 'id', dartType: 'String'),
      ],
    ),
    MigrateEntry(
      tfType: 'google_x_vm',
      className: 'GoogleXVm',
      barrel: 'x',
      kind: CatalogKind.resource,
      slots: [
        MigrateSlot(
          tfName: 'network',
          dartName: 'network',
          kind: MigrateSlotKind.reference,
          required: false,
          dartType: 'GoogleXNetwork',
          attribute: 'self_link',
        ),
        MigrateSlot(
          tfName: 'networks',
          dartName: 'networks',
          kind: MigrateSlotKind.reference,
          required: false,
          repeated: true,
          dartType: 'GoogleXNetwork',
          attribute: 'self_link',
        ),
        MigrateSlot(
          tfName: 'zone',
          dartName: 'zone',
          kind: MigrateSlotKind.scalar,
          required: false,
          dartType: 'String',
          defaultsFrom: 'network',
        ),
      ],
      getters: [],
    ),
  ],
  helpers: {},
  enums: {},
);

const _google = {
  'required_providers': {
    'google': {'source': 'hashicorp/google', 'version': '~> 8.0'},
  },
};

MigrationResult _migrate(
  Map<String, Object?> vm, {
  Map<String, Object?> variables = const {},
}) => migrateModule(
  TfModule.fromTfJson(
    jsonEncode({
      'terraform': _google,
      if (variables.isNotEmpty) 'variable': variables,
      'resource': {
        'google_x_network': {
          'main': {'name': 'main'},
        },
        'google_x_bucket': {
          'b': {'name': 'b'},
        },
        'google_x_vm': {'vm': vm},
      },
      'data': {
        'google_x_network': {
          'shared': {'name': 'shared'},
        },
      },
    }),
    fileName: 'main.tf.json',
  ),
  name: 'demo',
  format: false,
  manifests: const [_manifest],
);

/// A `google_x_vm` with [argument] beside networks that `count` and
/// `for_each` create.
MigrationResult _unrolled(String argument) => migrateModule(
  TfModule.fromHcl('''
terraform {
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 8.0"
    }
  }
}
variable "extra" { type = list(string) }
variable "on" { type = bool }
variable "size" { type = number }
variable "named" { type = map(string) }
resource "google_x_network" "main" { name = "main" }
resource "google_x_network" "n" {
  count = 2
  name  = "n"
}
resource "google_x_network" "o" {
  count = 1
  name  = "o"
}
resource "google_x_network" "k" {
  for_each = { b = "2", a = "1" }
  name     = each.value
}
resource "google_x_network" "maybe" {
  count = var.size
  name  = "maybe"
}
resource "google_x_network" "keyed" {
  for_each = var.named
  name     = each.value
}
resource "google_x_vm" "vm" {
  $argument
}
'''),
  name: 'demo',
  format: false,
  manifests: const [_manifest],
);

String _stack(MigrationResult r) {
  expect(
    r.report.migratedAddresses,
    contains('google_x_vm.vm'),
    reason: r.report.kept.map((k) => '${k.address}: ${k.reason}').join('\n'),
  );
  return r.files['lib/demo_stack.dart']!;
}

void main() {
  group('a key the reference fills', () {
    test('is left out when the source reads it off the same block', () {
      final r = _migrate({
        'network': r'${google_x_network.main.self_link}',
        'zone': r'${google_x_network.main.zone}',
      });
      expect(_stack(r), contains('network: main.ref'));
      expect(_stack(r), isNot(contains('zone:')));
    });

    test('stays when it is a literal or reads another block', () {
      final literal = _migrate({
        'network': r'${google_x_network.main.self_link}',
        'zone': 'us-central1-a',
      });
      expect(_stack(literal), contains("zone: .literal('us-central1-a')"));
      final other = _migrate({
        'network': r'${google_x_network.main.self_link}',
        'zone': r'${google_x_bucket.b.zone}',
      });
      expect(
        _stack(other),
        contains("zone: TfRef.attribute<String>(b, 'zone')"),
      );
    });

    test('stays when the reference is not a migrated block', () {
      final r = _migrate({
        'network': 'projects/p/global/networks/n',
        'zone': r'${google_x_network.main.zone}',
      });
      expect(
        _stack(r),
        contains("zone: TfRef.attribute<String>(main, 'zone')"),
      );
    });
  });

  group('a reference slot', () {
    test("takes the block's ref when it reads the attribute it emits", () {
      final r = _migrate({'network': r'${google_x_network.main.self_link}'});
      expect(_stack(r), contains('network: main.ref'));
      expect(_stack(r), isNot(contains('pinned')));
    });

    test('pins another attribute of the same block', () {
      final r = _migrate({'network': r'${google_x_network.main.id}'});
      expect(_stack(r), contains("network: main.ref.pinned('id')"));
    });

    test("takes a data source's ref when it reads the same type", () {
      final r = _migrate({
        'network': r'${data.google_x_network.shared.self_link}',
      });
      expect(_stack(r), contains('network: shared.ref'));
    });

    test('keeps a block of another type as an unchecked arg, warning', () {
      final r = _migrate({'network': r'${google_x_bucket.b.id}'});
      expect(_stack(r), contains('network: .arg(b.id)'));
      expect(
        r.report.warnings,
        contains(
          contains('names a GoogleXNetwork but reads google_x_bucket.b'),
        ),
      );
    });

    test('takes a literal, a variable and an expression', () {
      expect(
        _stack(_migrate({'network': 'default'})),
        contains("network: .literal('default')"),
      );
      expect(
        _stack(
          _migrate(
            {'network': r'${var.network}'},
            variables: {
              'network': {'type': 'string'},
            },
          ),
        ),
        contains('network: .arg(network)'),
      );
      expect(
        _stack(
          _migrate({
            'network':
                r'projects/p/global/networks/${google_x_network.main.name}',
          }),
        ),
        contains('network: .expression('),
      );
    });

    test('keeps a non-string value in Terraform', () {
      final r = _migrate({'network': 42});
      expect(
        r.report.kept.singleWhere((k) => k.address == 'google_x_vm.vm').reason,
        contains('expects a reference to a GoogleXNetwork but is a number'),
      );
    });
  });

  group('a value that is known without Terraform', () {
    String argument(String name, String value) => RegExp(
      "'vm', $name: (.*)\\)\\);",
    ).firstMatch(_stack(_unrolled('$name = $value')))!.group(1)!;

    const lists = {
      'google_x_network.n[*].self_link': '.literal([n0.ref, n1.ref])',
      'google_x_network.n.*.self_link': '.literal([n0.ref, n1.ref])',
      '(google_x_network.n[*].id)':
          ".literal([n0.ref.pinned('id'), n1.ref.pinned('id')])",
      '[for n in google_x_network.n : n.self_link]':
          '.literal([n0.ref, n1.ref])',
      'values(google_x_network.k)[*].self_link': '.literal([kA.ref, kB.ref])',
      '[for k, n in google_x_network.k : n.self_link]':
          '.literal([kA.ref, kB.ref])',
      'concat(google_x_network.n[*].self_link, [google_x_network.main.self_link])':
          '.literal([n0.ref, n1.ref, main.ref])',
      '[one(google_x_network.o[*].self_link)]': '.literal([o0.ref])',
      'google_x_network.n[*]["self_link"]': '.literal([n0.ref, n1.ref])',
      'google_x_network.n[*]["id"]':
          ".literal([n0.ref.pinned('id'), n1.ref.pinned('id')])",
      'google_x_network.n[*].labels["a"]':
          ".literal([n0.ref.pinned('labels[\"a\"]'), "
          "n1.ref.pinned('labels[\"a\"]')])",
    };
    lists.forEach((source, dart) {
      test('list $source', () => expect(argument('networks', source), dart));
    });

    const single = {
      '(google_x_network.main.self_link)': 'main.ref',
      'google_x_network.main["self_link"]': 'main.ref',
      'google_x_network.main["id"]': "main.ref.pinned('id')",
      'element(google_x_network.n[*].self_link, 3)': 'n1.ref',
      'element(google_x_network.n, 0).self_link': 'n0.ref',
      'google_x_network.n[*].self_link[1]': null,
      'google_x_network.n.*.self_link[1]': 'n1.ref',
      'one(google_x_network.o[*].self_link)': 'o0.ref',
    };
    single.forEach((source, dart) {
      test('single $source', () {
        expect(argument('network', source), dart ?? startsWith('.expression('));
      });
    });

    test('a for_each key of a block kept in Terraform is not an attribute', () {
      expect(
        argument('network', 'google_x_network.keyed["eu"].self_link'),
        r""".expression(r'${google_x_network.keyed["eu"].self_link}')""",
      );
    });

    for (final source in [
      'google_x_network.maybe[*].self_link',
      'toset(google_x_network.n[*].self_link)',
      '[for n in google_x_network.n : n.self_link if n.name != "x"]',
      r'[for n in google_x_network.n : "x/${n.name}"]',
      'concat(google_x_network.n[*].self_link, var.extra)',
      'concat(google_x_network.n[*].self_link, /* ] */ [])',
      'var.on ? google_x_network.n[*].self_link : []',
    ]) {
      test('$source stays an expression', () {
        expect(argument('networks', source), startsWith('.expression('));
      });
    }
  });

  group('a repeated reference slot', () {
    test('takes a literal list element by element', () {
      final r = _migrate({
        'networks': [
          r'${google_x_network.main.self_link}',
          r'${google_x_network.main.id}',
          'default',
        ],
      });
      expect(
        _stack(r),
        contains(
          "networks: [main.ref, main.ref.pinned('id'), .literal('default')]",
        ),
      );
    });

    test('takes a whole-list variable or expression', () {
      expect(
        _stack(
          _migrate(
            {'networks': r'${var.networks}'},
            variables: {
              'networks': {'type': 'list(string)'},
            },
          ),
        ),
        contains('networks: [.allOf(networks)]'),
      );
      expect(
        _stack(_migrate({'networks': r'${toset([])}'})),
        contains('networks: [.allOf(.expression('),
      );
      expect(
        _stack(_migrate({'networks': r'${google_x_network.main.peers}'})),
        contains(
          "networks: [.allOf(TfRef.attribute<List<String>>(main, 'peers'))]",
        ),
      );
    });
  });
}
