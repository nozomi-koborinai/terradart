// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../project/supabase_project.dart' show SupabaseProject;

/// Sensitive field paths for `supabase_apikeys`.
const Set<String> _supabaseApikeysSensitive = <String>{
  'anon_key',
  'publishable_key',
  'secret_keys.api_key',
  'service_role_key',
};

/// Factory wrapper for `supabase_apikeys`.
///
/// Reads the API keys of a project: the legacy `anon` and `service_role` keys,
/// a publishable key and the secret keys. Use it to hand the keys to other
/// systems, such as an application's environment variables, without managing
/// the keys in Terraform. See [API
/// keys](https://supabase.com/docs/guides/api/api-keys).
final class DataSupabaseApikeys extends Data {
  DataSupabaseApikeys(
    super.localName, {
    required RefTo<SupabaseProject> projectRef,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {'project_ref': projectRef.encodeAs('id')},
       );

  static const String tfType = 'supabase_apikeys';

  @override
  Set<String> get sensitiveFields => _supabaseApikeysSensitive;

  /// Reference to `anon_key` attribute.
  TfRef<String> get anonKey => TfRef.attribute<String>(this, 'anon_key');

  /// Reference to `publishable_key` attribute.
  TfRef<String> get publishableKey =>
      TfRef.attribute<String>(this, 'publishable_key');

  /// Reference to `service_role_key` attribute.
  TfRef<String> get serviceRoleKey =>
      TfRef.attribute<String>(this, 'service_role_key');

  /// Reference to `project_ref` attribute.
  TfRef<String> get projectRef => TfRef.attribute<String>(this, 'project_ref');
}
