// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../discovery_engine/google_discovery_engine_license_config.dart'
    show GoogleDiscoveryEngineLicenseConfig;

/// Sensitive field paths for `google_discovery_engine_user_store`.
const Set<String> _googleDiscoveryEngineUserStoreSensitive = <String>{};

/// Discovery Engine User Store enum for `location`.
extension type const DiscoveryEngineUserStoreLocation._(TfArg<String> _)
    implements TfArg<String> {
  DiscoveryEngineUserStoreLocation.variable(String name)
    : this._(TfArg.variable(name));
  DiscoveryEngineUserStoreLocation.expression(String template)
    : this._(TfArg.expression(template));
  const DiscoveryEngineUserStoreLocation.arg(TfArg<String> arg) : this._(arg);

  static const global = DiscoveryEngineUserStoreLocation._(
    TfArgLiteral('global'),
  );
  static const us = DiscoveryEngineUserStoreLocation._(TfArgLiteral('us'));
  static const eu = DiscoveryEngineUserStoreLocation._(TfArgLiteral('eu'));

  static const List<DiscoveryEngineUserStoreLocation> values = [global, us, eu];
}

/// Factory wrapper for `google_discovery_engine_user_store`.
///
/// Represents a user store.
///
/// Vertex AI Search / Gemini Enterprise **user store** — project-level
/// store that can auto-register users onto a default [licenseConfig].
///
/// **Cost / apply:** gcp-cost: Vertex AI Search `74B1-77CF-C302` Gemini
/// Enterprise Standard monthly SKU `0532-C2F0-1DF0` **$35/seat·mo** (Plus
/// `4EDF-A125-F89E` **$60/mo**). billing-behavior: [defaultLicenseConfig]
/// + [enableLicenseAutoRegister] assign seat subscriptions (same class as
/// [GoogleDiscoveryEngineLicenseConfig]); MM `exclude_delete: true` so
/// Terraform cannot destroy the store. **Never** wire into apply-smoke.
///
/// [userStoreId] currently accepts only `default_user_store`.
final class GoogleDiscoveryEngineUserStore extends Resource {
  GoogleDiscoveryEngineUserStore(
    super.localName, {
    required DiscoveryEngineUserStoreLocation location,
    TfArg<String>? userStoreId,
    RefTo<GoogleDiscoveryEngineLicenseConfig>? defaultLicenseConfig,
    TfArg<bool>? enableLicenseAutoRegister,
    TfArg<bool>? enableExpiredLicenseAutoUpdate,
    TfArg<String>? project,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'location': location,
           'user_store_id': ?userStoreId,
           'default_license_config': ?defaultLicenseConfig?.encodeAs('id'),
           'enable_license_auto_register': ?enableLicenseAutoRegister,
           'enable_expired_license_auto_update':
               ?enableExpiredLicenseAutoUpdate,
           'project': ?project,
         },
       );

  static const String tfType = 'google_discovery_engine_user_store';

  @override
  Set<String> get sensitiveFields => _googleDiscoveryEngineUserStoreSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleDiscoveryEngineUserStore>`.
  RefTo<GoogleDiscoveryEngineUserStore> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `default_license_config` attribute.
  TfRef<String> get defaultLicenseConfig =>
      TfRef.attribute<String>(this, 'default_license_config');

  /// Reference to `enable_expired_license_auto_update` attribute.
  TfRef<bool> get enableExpiredLicenseAutoUpdate =>
      TfRef.attribute<bool>(this, 'enable_expired_license_auto_update');

  /// Reference to `enable_license_auto_register` attribute.
  TfRef<bool> get enableLicenseAutoRegister =>
      TfRef.attribute<bool>(this, 'enable_license_auto_register');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');

  /// Reference to `user_store_id` attribute.
  TfRef<String> get userStoreId =>
      TfRef.attribute<String>(this, 'user_store_id');
}
