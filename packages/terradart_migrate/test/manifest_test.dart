import 'package:terradart_migrate/terradart_migrate.dart';
import 'package:test/test.dart';

void main() {
  test('one manifest per provider package, in lookup precedence', () {
    expect(allMigrateManifests.map((m) => m.package), [
      'terradart_google',
      'terradart_google_beta',
      'terradart_appwrite',
      'terradart_cloudflare',
      'terradart_aws',
      'terradart_azure',
      'terradart_supabase',
      'terradart_time',
    ]);
    expect(manifestForPackage('terradart_time'), timeMigrateManifest);
    expect(
      manifestForPackage('terradart_cloudflare'),
      cloudflareMigrateManifest,
    );
    expect(manifestForPackage('terradart_aws'), awsMigrateManifest);
    expect(manifestForPackage('terradart_azure'), azureMigrateManifest);
    expect(manifestForPackage('terradart_supabase'), supabaseMigrateManifest);
    expect(manifestForPackage('terradart_nope'), isNull);
  });

  for (final manifest in allMigrateManifests) {
    group(manifest.package, () {
      test('is non-empty and sorted by type, resource before data source', () {
        expect(manifest.entries, isNotEmpty);
        for (var i = 1; i < manifest.entries.length; i++) {
          final a = manifest.entries[i - 1];
          final b = manifest.entries[i];
          final byType = a.tfType.compareTo(b.tfType);
          expect(
            byType,
            lessThanOrEqualTo(0),
            reason: '${a.tfType} > ${b.tfType}',
          );
          if (byType == 0) {
            expect(a.kind, CatalogKind.resource, reason: a.tfType);
            expect(b.kind, CatalogKind.dataSource, reason: b.tfType);
          }
        }
      });

      test('every type carries the registry prefix', () {
        final prefix = switch (manifest.package) {
          'terradart_google' || 'terradart_google_beta' => 'google_',
          'terradart_appwrite' => 'appwrite_',
          'terradart_cloudflare' => 'cloudflare_',
          'terradart_aws' => 'aws_',
          'terradart_azure' => 'azurerm_',
          'terradart_supabase' => 'supabase_',
          'terradart_time' => 'time_',
          _ => throw StateError(manifest.package),
        };
        for (final e in manifest.entries) {
          expect(e.tfType, startsWith(prefix));
        }
      });

      test('every helper, enum and sealed variant reference resolves', () {
        final referenced = [
          manifest,
          if (manifest.package == 'terradart_google_beta')
            manifestForPackage('terradart_google')!,
        ];
        final resourceClasses = {
          for (final m in referenced)
            for (final e in m.entries)
              if (e.kind == CatalogKind.resource) e.className,
        };
        void checkSlots(List<MigrateSlot> slots, String where) {
          for (final s in slots) {
            switch (s.kind) {
              case MigrateSlotKind.helper:
                expect(
                  manifest.helpers,
                  contains(s.helper),
                  reason: '$where.${s.dartName}',
                );
              case MigrateSlotKind.enumValue:
                expect(
                  manifest.enums,
                  contains(s.dartType),
                  reason: '$where.${s.dartName}',
                );
              case MigrateSlotKind.sealed:
                expect(s.variants, isNotEmpty, reason: '$where.${s.dartName}');
                for (final v in s.variants!.values) {
                  expect(
                    manifest.helpers,
                    contains(v),
                    reason: '$where.${s.dartName} → $v',
                  );
                }
              case MigrateSlotKind.reference:
                expect(
                  resourceClasses,
                  contains(s.dartType),
                  reason: '$where.${s.dartName}',
                );
                expect(s.attribute, isNotEmpty, reason: '$where.${s.dartName}');
              case MigrateSlotKind.principal:
                expect(
                  s.dartType,
                  manifest.package == 'terradart_appwrite'
                      ? 'AppwritePermission'
                      : 'IamPrincipal',
                  reason: '$where.${s.dartName}',
                );
              case MigrateSlotKind.manual:
                expect(s.reason, isNotEmpty, reason: '$where.${s.dartName}');
              case MigrateSlotKind.scalar || MigrateSlotKind.passthrough:
                expect(s.dartType, isNotEmpty, reason: '$where.${s.dartName}');
            }
          }
        }

        for (final e in manifest.entries) {
          checkSlots(e.slots, e.className);
        }
        for (final h in manifest.helpers.entries) {
          expect(h.key, h.value.className);
          checkSlots(h.value.slots, h.key);
        }
        for (final e in manifest.enums.entries) {
          expect(e.key, e.value.name);
          expect(e.value.members, isNotEmpty, reason: e.key);
        }
      });

      test('no (type, kind) appears twice', () {
        final seen = <(String, CatalogKind)>{};
        for (final e in manifest.entries) {
          expect(seen.add((e.tfType, e.kind)), isTrue, reason: e.tfType);
        }
      });
    });
  }

  test('entryFor / findMigrateEntry resolve a curated type', () {
    final topic = googleMigrateManifest.entryFor(
      'google_pubsub_topic',
      CatalogKind.resource,
    );
    expect(topic, isNotNull);
    expect(topic!.className, 'GooglePubsubTopic');
    expect(topic.barrel, 'pubsub');
    expect(topic.slots.map((s) => s.tfName), contains('name'));
    expect(topic.getters.map((g) => g.dartName), contains('id'));

    final zone = findMigrateEntry('cloudflare_zone', CatalogKind.resource);
    expect(zone, isNotNull);
    expect(zone!.manifest.package, 'terradart_cloudflare');
    expect(zone.entry.className, 'CloudflareZone');

    final fn = findMigrateEntry('aws_lambda_function', CatalogKind.resource);
    expect(fn, isNotNull);
    expect(fn!.manifest.package, 'terradart_aws');
    expect(fn.entry.className, 'AwsLambdaFunction');
    expect(fn.entry.barrel, 'lambda');

    final group = findMigrateEntry(
      'azurerm_resource_group',
      CatalogKind.resource,
    );
    expect(group, isNotNull);
    expect(group!.manifest.package, 'terradart_azure');
    expect(group.entry.className, 'AzurermResourceGroup');
    expect(
      googleMigrateManifest.entryFor(
        'google_pubsub_topic',
        CatalogKind.dataSource,
      ),
      isNotNull,
    );
  });

  test('a beta-only type resolves to terradart_google_beta', () {
    final api = findMigrateEntry(
      'google_api_gateway_api',
      CatalogKind.resource,
    );
    expect(api, isNotNull);
    expect(api!.manifest.package, 'terradart_google_beta');
    expect(
      googleMigrateManifest.entryFor(
        'google_api_gateway_api',
        CatalogKind.resource,
      ),
      isNull,
    );
  });
}
