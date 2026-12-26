// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;
import '../zero_trust/cloudflare_zero_trust_access_identity_provider.dart';
import '../zone/cloudflare_zone.dart' show CloudflareZone;

/// Sensitive field paths for `cloudflare_zero_trust_access_identity_provider`.
const Set<String> _cloudflareZeroTrustAccessIdentityProviderSensitive =
    <String>{'config.client_secret', 'scim_config.secret'};

/// Exactly one of `account_id`, `zone_id` on `data.cloudflare_zero_trust_access_identity_provider`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.accountId(...)`.
sealed class DataZeroTrustAccessIdentityProviderScope {
  const DataZeroTrustAccessIdentityProviderScope();

  /// Sets `account_id`.
  const factory DataZeroTrustAccessIdentityProviderScope.accountId(
    RefTo<CloudflareAccount> accountId,
  ) = DataZeroTrustAccessIdentityProviderScopeAccountId;

  /// Sets `zone_id`.
  const factory DataZeroTrustAccessIdentityProviderScope.zoneId(
    RefTo<CloudflareZone> zoneId,
  ) = DataZeroTrustAccessIdentityProviderScopeZoneId;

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

/// The [DataZeroTrustAccessIdentityProviderScope.accountId] choice: sets `account_id`.
final class DataZeroTrustAccessIdentityProviderScopeAccountId
    extends DataZeroTrustAccessIdentityProviderScope {
  const DataZeroTrustAccessIdentityProviderScopeAccountId(this.accountId);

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

/// The [DataZeroTrustAccessIdentityProviderScope.zoneId] choice: sets `zone_id`.
final class DataZeroTrustAccessIdentityProviderScopeZoneId
    extends DataZeroTrustAccessIdentityProviderScope {
  const DataZeroTrustAccessIdentityProviderScopeZoneId(this.zoneId);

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

/// Exactly one of `identity_provider_id`, `filter` on `data.cloudflare_zero_trust_access_identity_provider`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.identityProviderId(...)`.
sealed class DataZeroTrustAccessIdentityProviderLookup {
  const DataZeroTrustAccessIdentityProviderLookup();

  /// Sets `identity_provider_id`.
  const factory DataZeroTrustAccessIdentityProviderLookup.identityProviderId(
    TfArg<String> identityProviderId,
  ) = DataZeroTrustAccessIdentityProviderLookupIdentityProviderId;

  /// Sets `filter`.
  const factory DataZeroTrustAccessIdentityProviderLookup.filter(
    DataZeroTrustAccessIdentityProviderFilter filter,
  ) = DataZeroTrustAccessIdentityProviderLookupFilter;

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

/// The [DataZeroTrustAccessIdentityProviderLookup.identityProviderId] choice: sets `identity_provider_id`.
final class DataZeroTrustAccessIdentityProviderLookupIdentityProviderId
    extends DataZeroTrustAccessIdentityProviderLookup {
  const DataZeroTrustAccessIdentityProviderLookupIdentityProviderId(
    this.identityProviderId,
  );

  final TfArg<String> identityProviderId;

  @internal
  @override
  String get blockKey => 'identity_provider_id';

  @internal
  @override
  Map<String, Object?> encode() => {
    'identity_provider_id': identityProviderId.toTfJson(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'identity_provider_id': identityProviderId,
  };
}

/// The [DataZeroTrustAccessIdentityProviderLookup.filter] choice: sets `filter`.
final class DataZeroTrustAccessIdentityProviderLookupFilter
    extends DataZeroTrustAccessIdentityProviderLookup {
  const DataZeroTrustAccessIdentityProviderLookupFilter(this.filter);

  final DataZeroTrustAccessIdentityProviderFilter filter;

  @internal
  @override
  String get blockKey => 'filter';

  @internal
  @override
  Map<String, Object?> encode() => {'filter': filter.encode()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'filter': TfArg.literal(filter.encode()),
  };
}

/// Typed helper for the `filter` block of
/// `cloudflare_zero_trust_access_identity_provider` (derived from provider schema).
@immutable
final class DataZeroTrustAccessIdentityProviderFilter {
  const DataZeroTrustAccessIdentityProviderFilter({this.scimEnabled});

  final TfArg<String>? scimEnabled;

  @internal
  Map<String, Object?> encode() => {'scim_enabled': ?scimEnabled?.toTfJson()};
}

/// Factory wrapper for `cloudflare_zero_trust_access_identity_provider`.
///
/// Accepted Permissions
///
/// - `Access: Identity Providers Read` - `Access: Identity Providers Write` -
/// `Access: Organizations, Identity Providers, and Groups Read` - `Access:
/// Organizations, Identity Providers, and Groups Write` - `Individual Access
/// Identity Provider Admin` - `Individual Access Identity Provider Read` -
/// `Zero Trust Read` - `Zero Trust Write`
final class DataCloudflareZeroTrustAccessIdentityProvider extends Data {
  DataCloudflareZeroTrustAccessIdentityProvider(
    super.localName, {
    required DataZeroTrustAccessIdentityProviderScope scope,
    required DataZeroTrustAccessIdentityProviderLookup lookup,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {...scope.argMap, ...lookup.argMap},
       );

  static const String tfType = 'cloudflare_zero_trust_access_identity_provider';

  @override
  Set<String> get sensitiveFields =>
      _cloudflareZeroTrustAccessIdentityProviderSensitive;

  /// A reference to the `cloudflare_zero_trust_access_identity_provider` this data source reads, for
  /// arguments typed `RefTo<CloudflareZeroTrustAccessIdentityProvider>`.
  RefTo<CloudflareZeroTrustAccessIdentityProvider> get ref =>
      refAs<CloudflareZeroTrustAccessIdentityProvider>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `read_only` attribute.
  TfRef<bool> get readOnly => TfRef.attribute<bool>(this, 'read_only');

  /// Reference to `saml_certificate_set_id` attribute.
  TfRef<String> get samlCertificateSetId =>
      TfRef.attribute<String>(this, 'saml_certificate_set_id');

  /// Reference to `type` attribute.
  TfRef<String> get type => TfRef.attribute<String>(this, 'type');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `identity_provider_id` attribute.
  TfRef<String> get identityProviderId =>
      TfRef.attribute<String>(this, 'identity_provider_id');

  /// Reference to `zone_id` attribute.
  TfRef<String> get zoneId => TfRef.attribute<String>(this, 'zone_id');
}
