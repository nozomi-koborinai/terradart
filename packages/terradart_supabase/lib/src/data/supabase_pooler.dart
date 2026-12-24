// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../project/supabase_project.dart' show SupabaseProject;

/// Sensitive field paths for `supabase_pooler`.
const Set<String> _supabasePoolerSensitive = <String>{};

/// Factory wrapper for `supabase_pooler`.
///
/// Reads the connection strings of a project's [connection
/// pooler](https://supabase.com/docs/guides/database/connecting-to-postgres#connection-pooler),
/// which sits in front of the project's primary database. It works with a
/// project or a branch: pass the branch's own `project_ref`.
///
/// Only the primary database is included. Poolers of read replicas aren't
/// returned.
final class DataSupabasePooler extends Data {
  DataSupabasePooler(
    super.localName, {
    required RefTo<SupabaseProject> projectRef,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {'project_ref': projectRef.encodeAs('id')},
       );

  static const String tfType = 'supabase_pooler';

  @override
  Set<String> get sensitiveFields => _supabasePoolerSensitive;

  /// Reference to `url` attribute.
  TfRef<Map<String, String>> get url =>
      TfRef.attribute<Map<String, String>>(this, 'url');

  /// Reference to `project_ref` attribute.
  TfRef<String> get projectRef => TfRef.attribute<String>(this, 'project_ref');
}
