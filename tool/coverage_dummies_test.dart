import 'dart:io';

import 'package:terradart_migrate/terradart_migrate.dart';
import 'package:test/test.dart';

import 'coverage_dummies.dart';
import 'generate_appwrite_leftover_example.dart';
import 'generate_aws_leftover_example.dart';
import 'generate_azure_leftover_example.dart';
import 'generate_cloudflare_leftover_example.dart';
import 'generate_data_source_leftover_example.dart';
import 'generate_google_leftover_example.dart';
import 'generate_supabase_leftover_example.dart';
import 'provider_diagnostics.dart' show AttrPath, TfAddress;

const _manifest = MigrateManifest(
  package: 'terradart_example',
  entries: [
    MigrateEntry(
      tfType: 'example_queue',
      className: 'ExampleQueue',
      barrel: 'example',
      kind: CatalogKind.resource,
      slots: [
        MigrateSlot(
          tfName: 'directory_id',
          dartName: 'directoryId',
          kind: MigrateSlotKind.scalar,
          required: true,
        ),
      ],
      getters: [],
    ),
  ],
  helpers: {},
  enums: {},
);

CoverageDummies _parse(String source, {Set<String> bindings = const {}}) =>
    CoverageDummies.parse(
      source,
      path: 'example.yaml',
      manifest: _manifest,
      bindings: bindings,
    );

void main() {
  final lanes = {
    'google': (googleMigrateManifest, googleDataSourceStack.bindings),
    'google_leftover': (googleMigrateManifest, googleLeftoverStack.bindings),
    'appwrite': (appwriteMigrateManifest, appwriteLeftoverStack.bindings),
    'aws': (awsMigrateManifest, awsLeftoverStack.bindings),
    'azure': (azureMigrateManifest, azureLeftoverStack.bindings),
    'cloudflare': (cloudflareMigrateManifest, cloudflareLeftoverStack.bindings),
    'supabase': (supabaseMigrateManifest, supabaseLeftoverStack.bindings),
  };

  for (final MapEntry(key: lane, value: (manifest, bindings))
      in lanes.entries) {
    group('the checked-in $lane ledger', () {
      test('loads with no key for a slot its owner no longer has', () {
        final dummies = CoverageDummies.load(
          lane,
          manifest: manifest,
          bindings: bindings,
        );
        expect(dummies.stale, isEmpty);
      });

      test('is already in the form save() writes', () {
        final tmp = Directory.systemTemp.createTempSync('coverage_dummies_');
        addTearDown(() => tmp.deleteSync(recursive: true));
        final source = File(
          'tool/coverage_dummies/$lane.yaml',
        ).readAsStringSync();
        final path = '${tmp.path}/$lane.yaml';
        CoverageDummies.parse(
          source,
          path: path,
          manifest: manifest,
          bindings: bindings,
        ).save();
        expect(File(path).readAsStringSync(), source);
      });
    });
  }

  test('an exact key wins over a bare key, and a bare key over a glob', () {
    final dummies = _parse('''
'*Id': 'from-glob'
directoryId: 'from-bare'
ExampleQueue.directoryId: 'from-exact'
''');
    expect(
      dummies.valueFor('ExampleQueue', 'directoryId')?.dart,
      "'from-exact'",
    );
    expect(
      dummies.valueFor('ExampleTopic', 'directoryId')?.dart,
      "'from-bare'",
    );
    expect(dummies.valueFor('ExampleTopic', 'queueId')?.dart, "'from-glob'");
    expect(dummies.valueFor('ExampleTopic', 'name'), isNull);
  });

  test('the first matching glob in file order wins', () {
    final dummies = _parse('''
'*DirectoryService*.directoryId': 'd-1234567890'
'*Id': '00000000000000000000000000000001'
''');
    expect(
      dummies.valueFor('AwsDirectoryServiceTrust', 'directoryId')?.dart,
      "'d-1234567890'",
    );
    expect(
      dummies.valueFor('AwsWorkspacesDirectory', 'directoryId')?.dart,
      "'00000000000000000000000000000001'",
    );
  });

  test('ownsValue is true only for an Owner.param entry', () {
    final dummies = _parse('''
'*Arn': 'arn:aws:iam::123456789012:role/leftover'
ExampleQueue.directoryId: 'd-1234567890'
''');
    expect(dummies.ownsValue('ExampleQueue', 'directoryId'), isTrue);
    expect(dummies.ownsValue('ExampleQueue', 'recipeArn'), isFalse);
  });

  test('a value is written as the Dart the stack declares', () {
    final dummies = _parse(
      r'''
network: 'projects/${projectId}/global/networks/terradart'
project: '${projectId}'
keyName: '${saId}_key'
quote: "it's $5"
asnList: [64512]
include: ['WebsiteInteract']
CloudflareSnippet.files:
  dart: '[{''name'': ''main.js''},]'
''',
      bindings: {'projectId', 'saId'},
    );
    String? dart(String param, [String owner = 'X']) =>
        dummies.valueFor(owner, param)?.dart;
    expect(dart('network'), r"'projects/$projectId/global/networks/terradart'");
    expect(dart('project'), 'projectId');
    expect(dart('keyName'), r"'${saId}_key'");
    expect(dart('quote'), r"'it\'s \$5'");
    expect(dart('asnList'), '[64512]');
    expect(dart('include'), "['WebsiteInteract']");
    expect(dart('files', 'CloudflareSnippet'), "[{'name': 'main.js'},]");
  });

  test('a value reading a name the stack does not declare fails to load', () {
    expect(
      () => _parse(r"project: '${projectNumber}'", bindings: {'projectId'}),
      throwsA(
        isA<FormatException>().having(
          (e) => e.message,
          'message',
          contains('example.yaml: project: \${projectNumber}'),
        ),
      ),
    );
  });

  test('a key for a slot the owner does not have is stale', () {
    final dummies = _parse('''
ExampleQueue.directoryId: 'd-1234567890'
ExampleQueue.queueName: 'renamed-away'
ExampleQueueScope.zoneId: 'unjudged'
''');
    expect(dummies.stale.map((k) => k.value), ['ExampleQueue.queueName']);
  });

  test('an include of a parameter that is required now is stale', () {
    const manifest = MigrateManifest(
      package: 'terradart_example',
      enums: {},
      helpers: {},
      entries: [
        MigrateEntry(
          tfType: 'example_route',
          className: 'ExampleRoute',
          barrel: 'example',
          kind: CatalogKind.resource,
          getters: [],
          slots: [
            MigrateSlot(
              tfName: 'config',
              dartName: 'config',
              kind: MigrateSlotKind.scalar,
              required: true,
            ),
            MigrateSlot(
              tfName: 'filter',
              dartName: 'filter',
              kind: MigrateSlotKind.scalar,
              required: false,
            ),
          ],
        ),
      ],
    );
    final dummies = CoverageDummies.parse(
      'ExampleRoute.config:\n  include: true\n'
      'ExampleRoute.filter:\n  include: true\n',
      path: 'ledger.yaml',
      manifest: manifest,
      bindings: const {},
    );
    expect(dummies.stale.map((k) => k.value), ['ExampleRoute.config']);
  });

  group('keyAt', () {
    const manifest = MigrateManifest(
      package: 'terradart_example',
      entries: [
        MigrateEntry(
          tfType: 'example_route',
          className: 'ExampleRoute',
          barrel: 'example',
          kind: CatalogKind.resource,
          slots: [
            MigrateSlot(
              tfName: '',
              dartName: 'cidr',
              kind: MigrateSlotKind.sealed,
              required: true,
              merged: true,
              variants: {'cidr_ip': 'ExampleRouteCidrIp'},
            ),
            MigrateSlot(
              tfName: 'action',
              dartName: 'action',
              kind: MigrateSlotKind.sealed,
              required: false,
              wrapped: false,
              variants: {
                'fixed_response': 'ExampleRouteActionFixed',
                'forward': 'ExampleRouteActionForward',
              },
            ),
            MigrateSlot(
              tfName: 'config',
              dartName: 'config',
              kind: MigrateSlotKind.helper,
              required: false,
              repeated: true,
              helper: 'ExampleRouteConfig',
            ),
            MigrateSlot(
              tfName: 'labels',
              dartName: 'labels',
              kind: MigrateSlotKind.scalar,
              required: false,
              dartType: 'Map<String, String>',
            ),
            MigrateSlot(
              tfName: 'subnet_ids',
              dartName: 'subnetIds',
              kind: MigrateSlotKind.scalar,
              required: false,
              dartType: 'List<String>',
            ),
          ],
          getters: [],
        ),
      ],
      helpers: {
        'ExampleRouteActionFixed': MigrateHelper(
          className: 'ExampleRouteActionFixed',
          shorthand: 'fixedResponse',
          slots: [
            MigrateSlot(
              tfName: 'fixed_response',
              dartName: 'fixedResponse',
              kind: MigrateSlotKind.helper,
              required: true,
              positional: true,
              helper: 'ExampleRouteFixed',
            ),
          ],
        ),
        'ExampleRouteActionForward': MigrateHelper(
          className: 'ExampleRouteActionForward',
          shorthand: 'forward',
          slots: [
            MigrateSlot(
              tfName: 'forward',
              dartName: 'forward',
              kind: MigrateSlotKind.helper,
              required: true,
              positional: true,
              helper: 'ExampleRouteForward',
            ),
          ],
        ),
        'ExampleRouteFixed': MigrateHelper(
          className: 'ExampleRouteFixed',
          slots: [],
        ),
        'ExampleRouteForward': MigrateHelper(
          className: 'ExampleRouteForward',
          slots: [
            MigrateSlot(
              tfName: 'target',
              dartName: 'target',
              kind: MigrateSlotKind.helper,
              required: false,
              repeated: true,
              helper: 'ExampleRouteTarget',
            ),
          ],
        ),
        'ExampleRouteTarget': MigrateHelper(
          className: 'ExampleRouteTarget',
          slots: [],
        ),
        'ExampleRouteCidrIp': MigrateHelper(
          className: 'ExampleRouteCidrIp',
          slots: [
            MigrateSlot(
              tfName: 'cidr_ip',
              dartName: 'cidrIp',
              kind: MigrateSlotKind.scalar,
              required: true,
              dartType: 'String',
            ),
          ],
        ),
        'ExampleRouteConfig': MigrateHelper(
          className: 'ExampleRouteConfig',
          slots: [
            MigrateSlot(
              tfName: 'mode',
              dartName: 'mode',
              kind: MigrateSlotKind.scalar,
              required: true,
              dartType: 'String',
            ),
          ],
        ),
      },
      enums: {},
    );
    final dummies = CoverageDummies.parse(
      "ExampleRouteConfig.mode: 'STANDARD'\n",
      path: 'example.yaml',
      manifest: manifest,
      bindings: const {},
    );
    final route = TfAddress.parse('example_route.route')!;
    String? keyAt(List<Object> path) =>
        dummies.keyAt(route, AttrPath(path))?.value;

    test('names the class holding the slot the path ends at', () {
      expect(keyAt(['config', 0, 'mode']), 'ExampleRouteConfig.mode');
      expect(keyAt(['cidr_ip']), 'ExampleRouteCidrIp.cidrIp');
      expect(keyAt(['subnet_ids', 1]), 'ExampleRoute.subnetIds');
    });

    test('is null where no ledger value was written', () {
      expect(keyAt(['labels', 'k']), isNull);
      expect(
        dummies.keyAt(
          TfAddress.parse('data.example_route.route')!,
          const AttrPath(['config', 0, 'mode']),
        ),
        isNull,
      );
    });

    test('a value learned for a list slot is saved as a list', () {
      final learned = dummies.revised({
        dummies.keyAt(route, const AttrPath(['subnet_ids', 0]))!: LearnedDummy(
          Candidate(LiteralDummy('subnet-1'), 'sibling X.subnetIds'),
          'evidence',
        ),
      });
      expect(
        learned.valueFor('ExampleRoute', 'subnetIds')?.dart,
        "['subnet-1']",
      );
    });

    test('slotKeyAt resolves helper and sealed block slots', () {
      expect(
        dummies.slotKeyAt(route, const AttrPath(['config']))?.value,
        'ExampleRoute.config',
      );
      expect(
        dummies.slotKeyAt(route, const AttrPath(['config', 0]))?.value,
        'ExampleRoute.config',
      );
      expect(
        dummies.slotKeyAt(route, const AttrPath(['config', 0, 'mode']))?.value,
        'ExampleRouteConfig.mode',
      );
      expect(
        dummies.slotKeyAt(route, const AttrPath(['cidr_ip']))?.value,
        'ExampleRoute.cidr',
      );
      expect(
        dummies.slotKeyAt(route, const AttrPath(['cidr_ip', 0]))?.value,
        'ExampleRoute.cidr',
      );
      expect(dummies.slotTargetAt(route, const AttrPath(['cidr_ip', 0])), (
        key: dummies.slotKeyAt(route, const AttrPath(['cidr_ip']))!,
        variant: 'cidrIp',
      ));
      expect(dummies.slotTargetAt(route, const AttrPath(['action'])), (
        key: dummies.slotKeyAt(route, const AttrPath(['action']))!,
        variant: null,
      ));
      expect(
        dummies.slotTargetAt(route, const AttrPath(['action', 0, 'forward'])),
        (
          key: dummies.slotKeyAt(route, const AttrPath(['action']))!,
          variant: 'forward',
        ),
      );
      expect(
        dummies.slotTargetAt(
          route,
          const AttrPath(['action', 0, 'forward', 0]),
        ),
        (
          key: dummies.slotKeyAt(route, const AttrPath(['action']))!,
          variant: 'forward',
        ),
      );
      expect(
        dummies
            .slotTargetAt(
              route,
              const AttrPath(['action', 0, 'forward', 0, 'target']),
            )
            ?.key
            .value,
        'ExampleRouteForward.target',
      );
    });

    test('include: true round-trips through save and includedParams', () {
      final tmp = Directory.systemTemp.createTempSync('include_dummy_');
      addTearDown(() => tmp.deleteSync(recursive: true));
      final path = '${tmp.path}/ledger.yaml';
      final parsed = CoverageDummies.parse(
        "subnetIds: ['fallback']\n",
        path: path,
        manifest: manifest,
        bindings: const {},
      );
      final key = parsed.slotKeyAt(route, const AttrPath(['config']))!;
      final updated = parsed.revised(
        const {},
        included: {
          key: const LearnedInclude(
            'example_route.route: Block config must have a configuration value',
          ),
        },
      );
      expect(updated.includedParams('ExampleRoute'), ['config']);
      expect(updated.includesParam(key), isTrue);
      expect(updated.ownsValue('ExampleRoute', 'config'), isFalse);
      expect(updated.valueFor('ExampleRoute', 'config'), isNull);

      updated.save();
      final reloaded = CoverageDummies.parse(
        File(path).readAsStringSync(),
        path: path,
        manifest: manifest,
        bindings: const {},
      );
      expect(reloaded.includedParams('ExampleRoute'), ['config']);
      expect(reloaded.stale, isEmpty);
    });

    test('include: true rejects non-exact keys and false values', () {
      expect(() => _parse('config:\n  include: true\n'), throwsFormatException);
      expect(
        () => _parse('ExampleQueue.directoryId:\n  include: false\n'),
        throwsFormatException,
      );
      expect(
        () => _parse("ExampleQueue.directoryId:\n  value: 'x'\n  variant: a\n"),
        throwsFormatException,
      );
    });

    test(
      'include: true with variant round-trips through save and includedVariant',
      () {
        final tmp = Directory.systemTemp.createTempSync('include_variant_');
        addTearDown(() => tmp.deleteSync(recursive: true));
        final path = '${tmp.path}/ledger.yaml';
        final parsed = CoverageDummies.parse(
          "subnetIds: ['fallback']\n",
          path: path,
          manifest: manifest,
          bindings: const {},
        );
        final target = parsed.slotTargetAt(
          route,
          const AttrPath(['cidr_ip', 0]),
        )!;
        final updated = parsed.revised(
          const {},
          included: {
            target.key: LearnedInclude(
              'example_route.route: Block cidr_ip must have a configuration value',
              variant: target.variant,
            ),
          },
        );
        expect(updated.includedVariant('ExampleRoute', 'cidr'), 'cidrIp');
        updated.save();
        final reloaded = CoverageDummies.parse(
          File(path).readAsStringSync(),
          path: path,
          manifest: manifest,
          bindings: const {},
        );
        expect(reloaded.includedVariant('ExampleRoute', 'cidr'), 'cidrIp');
      },
    );
  });
}
