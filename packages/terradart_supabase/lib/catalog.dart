/// Static catalog of all curated terradart_supabase factories.
///
/// Consumed by terradart_migrate (and any tool that matches Terraform types
/// against the curated set). The [terradartSupabaseCatalog] list is generated
/// by `terradart wrap`.
library;

export 'package:terradart_core/catalog.dart';
export 'src/_catalog.g.dart' show terradartSupabaseCatalog;
