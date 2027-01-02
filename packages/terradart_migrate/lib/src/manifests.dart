import 'manifest/appwrite.g.dart';
import 'manifest/aws.g.dart';
import 'manifest/azure.g.dart';
import 'manifest/cloudflare.g.dart';
import 'manifest/google.g.dart';
import 'manifest/google_beta.g.dart';
import 'manifest/supabase.g.dart';
import 'manifest/time.dart';
import 'migrate_manifest.dart';

export 'manifest/appwrite.g.dart';
export 'manifest/aws.g.dart';
export 'manifest/azure.g.dart';
export 'manifest/cloudflare.g.dart';
export 'manifest/google.g.dart';
export 'manifest/google_beta.g.dart';
export 'manifest/supabase.g.dart';
export 'manifest/time.dart';

/// Every manifest, in lookup precedence: a `google_*` type is looked up in
/// `terradart_google` before `terradart_google_beta`; the hand-written
/// `terradart_time` manifest comes last. Each generated manifest decodes
/// its content on first use.
final List<MigrateManifest> allMigrateManifests = List.unmodifiable([
  googleMigrateManifest,
  googleBetaMigrateManifest,
  appwriteMigrateManifest,
  cloudflareMigrateManifest,
  awsMigrateManifest,
  azureMigrateManifest,
  supabaseMigrateManifest,
  timeMigrateManifest,
]);

/// The generated manifest of [package] (`terradart_cloudflare`), or `null`.
MigrateManifest? manifestForPackage(String package) {
  for (final m in allMigrateManifests) {
    if (m.package == package) return m;
  }
  return null;
}

/// The first manifest, in [allMigrateManifests] order, that curates [tfType]
/// as [kind] — together with its entry.
({MigrateManifest manifest, MigrateEntry entry})? findMigrateEntry(
  String tfType,
  CatalogKind kind,
) {
  for (final m in allMigrateManifests) {
    final e = m.entryFor(tfType, kind);
    if (e != null) return (manifest: m, entry: e);
  }
  return null;
}
