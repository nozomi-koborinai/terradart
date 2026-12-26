// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;
import '../zero_trust/cloudflare_zero_trust_access_application.dart';
import '../zone/cloudflare_zone.dart' show CloudflareZone;

/// Sensitive field paths for `cloudflare_zero_trust_access_application`.
const Set<String> _cloudflareZeroTrustAccessApplicationSensitive = <String>{
  'saas_app.client_secret',
  'scim_config.authentication.client_secret',
  'scim_config.authentication.token',
};

/// Exactly one of `account_id`, `zone_id` on `data.cloudflare_zero_trust_access_application`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.accountId(...)`.
sealed class DataZeroTrustAccessApplicationScope {
  const DataZeroTrustAccessApplicationScope();

  /// Sets `account_id`.
  const factory DataZeroTrustAccessApplicationScope.accountId(
    RefTo<CloudflareAccount> accountId,
  ) = DataZeroTrustAccessApplicationScopeAccountId;

  /// Sets `zone_id`.
  const factory DataZeroTrustAccessApplicationScope.zoneId(
    RefTo<CloudflareZone> zoneId,
  ) = DataZeroTrustAccessApplicationScopeZoneId;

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

/// The [DataZeroTrustAccessApplicationScope.accountId] choice: sets `account_id`.
final class DataZeroTrustAccessApplicationScopeAccountId
    extends DataZeroTrustAccessApplicationScope {
  const DataZeroTrustAccessApplicationScopeAccountId(this.accountId);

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

/// The [DataZeroTrustAccessApplicationScope.zoneId] choice: sets `zone_id`.
final class DataZeroTrustAccessApplicationScopeZoneId
    extends DataZeroTrustAccessApplicationScope {
  const DataZeroTrustAccessApplicationScopeZoneId(this.zoneId);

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

/// Exactly one of `app_id`, `filter` on `data.cloudflare_zero_trust_access_application`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.appId(...)`.
sealed class DataZeroTrustAccessApplicationLookup {
  const DataZeroTrustAccessApplicationLookup();

  /// Sets `app_id`.
  const factory DataZeroTrustAccessApplicationLookup.appId(
    TfArg<String> appId,
  ) = DataZeroTrustAccessApplicationLookupAppId;

  /// Sets `filter`.
  const factory DataZeroTrustAccessApplicationLookup.filter(
    DataZeroTrustAccessApplicationFilter filter,
  ) = DataZeroTrustAccessApplicationLookupFilter;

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

/// The [DataZeroTrustAccessApplicationLookup.appId] choice: sets `app_id`.
final class DataZeroTrustAccessApplicationLookupAppId
    extends DataZeroTrustAccessApplicationLookup {
  const DataZeroTrustAccessApplicationLookupAppId(this.appId);

  final TfArg<String> appId;

  @internal
  @override
  String get blockKey => 'app_id';

  @internal
  @override
  Map<String, Object?> encode() => {'app_id': appId.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'app_id': appId};
}

/// The [DataZeroTrustAccessApplicationLookup.filter] choice: sets `filter`.
final class DataZeroTrustAccessApplicationLookupFilter
    extends DataZeroTrustAccessApplicationLookup {
  const DataZeroTrustAccessApplicationLookupFilter(this.filter);

  final DataZeroTrustAccessApplicationFilter filter;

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
/// `cloudflare_zero_trust_access_application` (derived from provider schema).
@immutable
final class DataZeroTrustAccessApplicationFilter {
  const DataZeroTrustAccessApplicationFilter({
    this.aud,
    this.domain,
    this.exact,
    this.name,
    this.search,
  });

  final TfArg<String>? aud;

  final TfArg<String>? domain;

  final TfArg<bool>? exact;

  final TfArg<String>? name;

  final TfArg<String>? search;

  @internal
  Map<String, Object?> encode() => {
    'aud': ?aud?.toTfJson(),
    'domain': ?domain?.toTfJson(),
    'exact': ?exact?.toTfJson(),
    'name': ?name?.toTfJson(),
    'search': ?search?.toTfJson(),
  };
}

/// Factory wrapper for `cloudflare_zero_trust_access_application`.
final class DataCloudflareZeroTrustAccessApplication extends Data {
  DataCloudflareZeroTrustAccessApplication(
    super.localName, {
    required DataZeroTrustAccessApplicationScope scope,
    required DataZeroTrustAccessApplicationLookup lookup,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {...scope.argMap, ...lookup.argMap},
       );

  static const String tfType = 'cloudflare_zero_trust_access_application';

  @override
  Set<String> get sensitiveFields =>
      _cloudflareZeroTrustAccessApplicationSensitive;

  /// A reference to the `cloudflare_zero_trust_access_application` this data source reads, for
  /// arguments typed `RefTo<CloudflareZeroTrustAccessApplication>`.
  RefTo<CloudflareZeroTrustAccessApplication> get ref =>
      refAs<CloudflareZeroTrustAccessApplication>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `allow_authenticate_via_warp` attribute.
  TfRef<bool> get allowAuthenticateViaWarp =>
      TfRef.attribute<bool>(this, 'allow_authenticate_via_warp');

  /// Reference to `allow_iframe` attribute.
  TfRef<bool> get allowIframe => TfRef.attribute<bool>(this, 'allow_iframe');

  /// Reference to `allowed_idps` attribute.
  TfRef<List<String>> get allowedIdps =>
      TfRef.attribute<List<String>>(this, 'allowed_idps');

  /// Reference to `app_launcher_logo_url` attribute.
  TfRef<String> get appLauncherLogoUrl =>
      TfRef.attribute<String>(this, 'app_launcher_logo_url');

  /// Reference to `app_launcher_visible` attribute.
  TfRef<bool> get appLauncherVisible =>
      TfRef.attribute<bool>(this, 'app_launcher_visible');

  /// Reference to `aud` attribute.
  TfRef<String> get aud => TfRef.attribute<String>(this, 'aud');

  /// Reference to `auto_redirect_to_identity` attribute.
  TfRef<bool> get autoRedirectToIdentity =>
      TfRef.attribute<bool>(this, 'auto_redirect_to_identity');

  /// Reference to `bg_color` attribute.
  TfRef<String> get bgColor => TfRef.attribute<String>(this, 'bg_color');

  /// Reference to `custom_deny_message` attribute.
  TfRef<String> get customDenyMessage =>
      TfRef.attribute<String>(this, 'custom_deny_message');

  /// Reference to `custom_deny_url` attribute.
  TfRef<String> get customDenyUrl =>
      TfRef.attribute<String>(this, 'custom_deny_url');

  /// Reference to `custom_non_identity_deny_url` attribute.
  TfRef<String> get customNonIdentityDenyUrl =>
      TfRef.attribute<String>(this, 'custom_non_identity_deny_url');

  /// Reference to `custom_pages` attribute.
  TfRef<List<String>> get customPages =>
      TfRef.attribute<List<String>>(this, 'custom_pages');

  /// Reference to `domain` attribute.
  TfRef<String> get domain => TfRef.attribute<String>(this, 'domain');

  /// Reference to `enable_binding_cookie` attribute.
  TfRef<bool> get enableBindingCookie =>
      TfRef.attribute<bool>(this, 'enable_binding_cookie');

  /// Reference to `header_bg_color` attribute.
  TfRef<String> get headerBgColor =>
      TfRef.attribute<String>(this, 'header_bg_color');

  /// Reference to `http_only_cookie_attribute` attribute.
  TfRef<bool> get httpOnlyCookieAttribute =>
      TfRef.attribute<bool>(this, 'http_only_cookie_attribute');

  /// Reference to `logo_url` attribute.
  TfRef<String> get logoUrl => TfRef.attribute<String>(this, 'logo_url');

  /// Reference to `options_preflight_bypass` attribute.
  TfRef<bool> get optionsPreflightBypass =>
      TfRef.attribute<bool>(this, 'options_preflight_bypass');

  /// Reference to `path_cookie_attribute` attribute.
  TfRef<bool> get pathCookieAttribute =>
      TfRef.attribute<bool>(this, 'path_cookie_attribute');

  /// Reference to `read_service_tokens_from_header` attribute.
  TfRef<String> get readServiceTokensFromHeader =>
      TfRef.attribute<String>(this, 'read_service_tokens_from_header');

  /// Reference to `same_site_cookie_attribute` attribute.
  TfRef<String> get sameSiteCookieAttribute =>
      TfRef.attribute<String>(this, 'same_site_cookie_attribute');

  /// Reference to `self_hosted_domains` attribute.
  TfRef<List<String>> get selfHostedDomains =>
      TfRef.attribute<List<String>>(this, 'self_hosted_domains');

  /// Reference to `service_auth_401_redirect` attribute.
  TfRef<bool> get serviceAuth401Redirect =>
      TfRef.attribute<bool>(this, 'service_auth_401_redirect');

  /// Reference to `session_duration` attribute.
  TfRef<String> get sessionDuration =>
      TfRef.attribute<String>(this, 'session_duration');

  /// Reference to `skip_app_launcher_login_page` attribute.
  TfRef<bool> get skipAppLauncherLoginPage =>
      TfRef.attribute<bool>(this, 'skip_app_launcher_login_page');

  /// Reference to `skip_interstitial` attribute.
  TfRef<bool> get skipInterstitial =>
      TfRef.attribute<bool>(this, 'skip_interstitial');

  /// Reference to `tags` attribute.
  TfRef<List<String>> get tags => TfRef.attribute<List<String>>(this, 'tags');

  /// Reference to `type` attribute.
  TfRef<String> get type => TfRef.attribute<String>(this, 'type');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `app_id` attribute.
  TfRef<String> get appId => TfRef.attribute<String>(this, 'app_id');

  /// Reference to `zone_id` attribute.
  TfRef<String> get zoneId => TfRef.attribute<String>(this, 'zone_id');
}
