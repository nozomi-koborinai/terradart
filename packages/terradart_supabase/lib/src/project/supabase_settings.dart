// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../project/supabase_project.dart' show SupabaseProject;

/// Sensitive field paths for `supabase_settings`.
const Set<String> _supabaseSettingsSensitive = <String>{};

/// Factory wrapper for `supabase_settings`.
///
/// Settings resource.
///
/// -> **Plan requirements:** Some settings are only available on certain plans
/// or incur additional cost, and the API may reject them on a plan that doesn't
/// include them. See [Supabase pricing](https://supabase.com/pricing) for what
/// each plan includes.
final class SupabaseSettings extends Resource {
  SupabaseSettings(
    super.localName, {
    TfArg<String>? api,
    TfArg<String>? auth,
    TfArg<String>? database,
    TfArg<String>? network,
    TfArg<String>? pooler,
    required RefTo<SupabaseProject> projectRef,
    TfArg<bool>? sslEnforcement,
    TfArg<String>? storage,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'api': ?api,
           'auth': ?auth,
           'database': ?database,
           'network': ?network,
           'pooler': ?pooler,
           'project_ref': projectRef.encodeAs('id'),
           'ssl_enforcement': ?sslEnforcement,
           'storage': ?storage,
         },
       );

  static const String tfType = 'supabase_settings';

  @override
  Set<String> get sensitiveFields => _supabaseSettingsSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<SupabaseSettings>`.
  RefTo<SupabaseSettings> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `api` attribute.
  TfRef<String> get api => TfRef.attribute<String>(this, 'api');

  /// Reference to `auth` attribute.
  TfRef<String> get auth => TfRef.attribute<String>(this, 'auth');

  /// Reference to `database` attribute.
  TfRef<String> get database => TfRef.attribute<String>(this, 'database');

  /// Reference to `network` attribute.
  TfRef<String> get network => TfRef.attribute<String>(this, 'network');

  /// Reference to `pooler` attribute.
  TfRef<String> get pooler => TfRef.attribute<String>(this, 'pooler');

  /// Reference to `project_ref` attribute.
  TfRef<String> get projectRef => TfRef.attribute<String>(this, 'project_ref');

  /// Reference to `ssl_enforcement` attribute.
  TfRef<bool> get sslEnforcement =>
      TfRef.attribute<bool>(this, 'ssl_enforcement');

  /// Reference to `storage` attribute.
  TfRef<String> get storage => TfRef.attribute<String>(this, 'storage');
}
