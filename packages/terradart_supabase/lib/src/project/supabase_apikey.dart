// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../project/supabase_project.dart' show SupabaseProject;

/// Sensitive field paths for `supabase_apikey`.
const Set<String> _supabaseApikeySensitive = <String>{'api_key'};

/// Apikey enum for `type`.
extension type const ApikeyType._(TfArg<String> _) implements TfArg<String> {
  ApikeyType.variable(String name) : this._(TfArg.variable(name));
  ApikeyType.expression(String template) : this._(TfArg.expression(template));
  const ApikeyType.arg(TfArg<String> arg) : this._(arg);

  static const secret = ApikeyType._(TfArgLiteral('secret'));
  static const publishable = ApikeyType._(TfArgLiteral('publishable'));

  static const List<ApikeyType> values = [secret, publishable];
}

/// Factory wrapper for `supabase_apikey`.
///
/// Creates and manages an API key for a Supabase project. Use a `secret` key in
/// server-side code, where it has elevated privileges and bypasses Row Level
/// Security (RLS), and a `publishable` key in browsers and apps, where RLS
/// applies. See [API keys](https://supabase.com/docs/guides/api/api-keys). This
/// resource manages publishable and secret keys. To turn the legacy `anon` and
/// `service_role` keys on or off, use `legacy_api_keys_enabled` on
/// `supabase_project`.
final class SupabaseApikey extends Resource {
  SupabaseApikey(
    super.localName, {
    TfArg<String>? description,
    required TfArg<String> name,
    required RefTo<SupabaseProject> projectRef,
    ApikeyType? type,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'description': ?description,
           'name': name,
           'project_ref': projectRef.encodeAs('id'),
           'type': ?type,
         },
       );

  static const String tfType = 'supabase_apikey';

  @override
  Set<String> get sensitiveFields => _supabaseApikeySensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<SupabaseApikey>`.
  RefTo<SupabaseApikey> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `api_key` attribute.
  TfRef<String> get apiKey => TfRef.attribute<String>(this, 'api_key');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `project_ref` attribute.
  TfRef<String> get projectRef => TfRef.attribute<String>(this, 'project_ref');

  /// Reference to `type` attribute.
  TfRef<String> get type => TfRef.attribute<String>(this, 'type');
}
