// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;
import '../zone/cloudflare_zone.dart' show CloudflareZone;

/// Sensitive field paths for `cloudflare_zero_trust_access_service_token`.
const Set<String> _cloudflareZeroTrustAccessServiceTokenSensitive = <String>{
  'client_secret',
};

/// Exactly one of `account_id`, `zone_id` on `cloudflare_zero_trust_access_service_token`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.accountId(...)`.
sealed class ZeroTrustAccessServiceTokenScope {
  const ZeroTrustAccessServiceTokenScope();

  /// Sets `account_id`.
  const factory ZeroTrustAccessServiceTokenScope.accountId(
    RefTo<CloudflareAccount> accountId,
  ) = ZeroTrustAccessServiceTokenScopeAccountId;

  /// Sets `zone_id`.
  const factory ZeroTrustAccessServiceTokenScope.zoneId(
    RefTo<CloudflareZone> zoneId,
  ) = ZeroTrustAccessServiceTokenScopeZoneId;

  /// The Terraform argument this choice sets.
  @internal
  String get blockKey;

  @internal
  Map<String, Object?> encode();

  /// The resource arguments behind [encode], as the caller's
  /// [TfArg]s.
  @internal
  Map<String, TfArg<Object?>> get argMap;
}

/// The [ZeroTrustAccessServiceTokenScope.accountId] choice: sets `account_id`.
final class ZeroTrustAccessServiceTokenScopeAccountId
    extends ZeroTrustAccessServiceTokenScope {
  const ZeroTrustAccessServiceTokenScopeAccountId(this.accountId);

  final RefTo<CloudflareAccount> accountId;

  @internal
  @override
  String get blockKey => 'account_id';

  @internal
  @override
  Map<String, Object?> encode() => {
    'account_id': accountId.encodeAs('id').toTfJson(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'account_id': accountId.encodeAs('id'),
  };
}

/// The [ZeroTrustAccessServiceTokenScope.zoneId] choice: sets `zone_id`.
final class ZeroTrustAccessServiceTokenScopeZoneId
    extends ZeroTrustAccessServiceTokenScope {
  const ZeroTrustAccessServiceTokenScopeZoneId(this.zoneId);

  final RefTo<CloudflareZone> zoneId;

  @internal
  @override
  String get blockKey => 'zone_id';

  @internal
  @override
  Map<String, Object?> encode() => {
    'zone_id': zoneId.encodeAs('id').toTfJson(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'zone_id': zoneId.encodeAs('id')};
}

/// Factory wrapper for `cloudflare_zero_trust_access_service_token`.
///
/// Accepted Permissions
///
/// - `Access: Service Tokens Read` - `Access: Service Tokens Write` -
/// `Individual Access Service Token Admin` - `Individual Access Service Token
/// Read` - `Zero Trust Read` - `Zero Trust Write`
final class CloudflareZeroTrustAccessServiceToken extends Resource {
  CloudflareZeroTrustAccessServiceToken(
    super.localName, {
    required ZeroTrustAccessServiceTokenScope scope,
    TfArg<num>? clientSecretVersion,
    TfArg<String>? duration,
    TfArg<bool>? enabled,
    required TfArg<String> name,
    TfArg<String>? previousClientSecretExpiresAt,
    TfArg<Map<String, String>>? tags,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           ...scope.argMap,
           'client_secret_version': ?clientSecretVersion,
           'duration': ?duration,
           'enabled': ?enabled,
           'name': name,
           'previous_client_secret_expires_at': ?previousClientSecretExpiresAt,
           'tags': ?tags,
         },
       );

  static const String tfType = 'cloudflare_zero_trust_access_service_token';

  @override
  Set<String> get sensitiveFields =>
      _cloudflareZeroTrustAccessServiceTokenSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<CloudflareZeroTrustAccessServiceToken>`.
  RefTo<CloudflareZeroTrustAccessServiceToken> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `client_id` attribute.
  TfRef<String> get clientId => TfRef.attribute<String>(this, 'client_id');

  /// Reference to `client_secret` attribute.
  TfRef<String> get clientSecret =>
      TfRef.attribute<String>(this, 'client_secret');

  /// Reference to `expires_at` attribute.
  TfRef<String> get expiresAt => TfRef.attribute<String>(this, 'expires_at');

  /// Reference to `leak_report_url` attribute.
  TfRef<String> get leakReportUrl =>
      TfRef.attribute<String>(this, 'leak_report_url');

  /// Reference to `leak_reported_at` attribute.
  TfRef<String> get leakReportedAt =>
      TfRef.attribute<String>(this, 'leak_reported_at');

  /// Reference to `leak_reporter` attribute.
  TfRef<String> get leakReporter =>
      TfRef.attribute<String>(this, 'leak_reporter');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `client_secret_version` attribute.
  TfRef<num> get clientSecretVersion =>
      TfRef.attribute<num>(this, 'client_secret_version');

  /// Reference to `duration` attribute.
  TfRef<String> get duration => TfRef.attribute<String>(this, 'duration');

  /// Reference to `enabled` attribute.
  TfRef<bool> get enabled => TfRef.attribute<bool>(this, 'enabled');

  /// Reference to `previous_client_secret_expires_at` attribute.
  TfRef<String> get previousClientSecretExpiresAt =>
      TfRef.attribute<String>(this, 'previous_client_secret_expires_at');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');

  /// Reference to `zone_id` attribute.
  TfRef<String> get zoneId => TfRef.attribute<String>(this, 'zone_id');
}
