// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;
import '../zero_trust/cloudflare_zero_trust_organization.dart';
import '../zone/cloudflare_zone.dart' show CloudflareZone;

/// Sensitive field paths for `cloudflare_zero_trust_organization`.
const Set<String> _cloudflareZeroTrustOrganizationSensitive = <String>{};

/// Exactly one of `account_id`, `zone_id` on `data.cloudflare_zero_trust_organization`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.accountId(...)`.
sealed class DataZeroTrustOrganizationScope {
  const DataZeroTrustOrganizationScope();

  /// Sets `account_id`.
  const factory DataZeroTrustOrganizationScope.accountId(
    RefTo<CloudflareAccount> accountId,
  ) = DataZeroTrustOrganizationScopeAccountId;

  /// Sets `zone_id`.
  const factory DataZeroTrustOrganizationScope.zoneId(
    RefTo<CloudflareZone> zoneId,
  ) = DataZeroTrustOrganizationScopeZoneId;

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

/// The [DataZeroTrustOrganizationScope.accountId] choice: sets `account_id`.
final class DataZeroTrustOrganizationScopeAccountId
    extends DataZeroTrustOrganizationScope {
  const DataZeroTrustOrganizationScopeAccountId(this.accountId);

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

/// The [DataZeroTrustOrganizationScope.zoneId] choice: sets `zone_id`.
final class DataZeroTrustOrganizationScopeZoneId
    extends DataZeroTrustOrganizationScope {
  const DataZeroTrustOrganizationScopeZoneId(this.zoneId);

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

/// Factory wrapper for `cloudflare_zero_trust_organization`.
///
/// Accepted Permissions
///
/// - `Access: Organizations Read` - `Access: Organizations Revoke` - `Access:
/// Organizations Write` - `Access: Organizations, Identity Providers, and
/// Groups Read` - `Access: Organizations, Identity Providers, and Groups
/// Revoke` - `Access: Organizations, Identity Providers, and Groups Write` -
/// `Zero Trust Read` - `Zero Trust Write`
final class DataCloudflareZeroTrustOrganization extends Data {
  DataCloudflareZeroTrustOrganization(
    super.localName, {
    required DataZeroTrustOrganizationScope scope,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(terraformType: tfType, argMap: {...scope.argMap});

  static const String tfType = 'cloudflare_zero_trust_organization';

  @override
  Set<String> get sensitiveFields => _cloudflareZeroTrustOrganizationSensitive;

  /// A reference to the `cloudflare_zero_trust_organization` this data source reads, for
  /// arguments typed `RefTo<CloudflareZeroTrustOrganization>`.
  RefTo<CloudflareZeroTrustOrganization> get ref =>
      refAs<CloudflareZeroTrustOrganization>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `allow_authenticate_via_warp` attribute.
  TfRef<bool> get allowAuthenticateViaWarp =>
      TfRef.attribute<bool>(this, 'allow_authenticate_via_warp');

  /// Reference to `auth_domain` attribute.
  TfRef<String> get authDomain => TfRef.attribute<String>(this, 'auth_domain');

  /// Reference to `auto_redirect_to_identity` attribute.
  TfRef<bool> get autoRedirectToIdentity =>
      TfRef.attribute<bool>(this, 'auto_redirect_to_identity');

  /// Reference to `deny_unmatched_requests` attribute.
  TfRef<bool> get denyUnmatchedRequests =>
      TfRef.attribute<bool>(this, 'deny_unmatched_requests');

  /// Reference to `deny_unmatched_requests_exempted_zone_names` attribute.
  TfRef<List<String>> get denyUnmatchedRequestsExemptedZoneNames =>
      TfRef.attribute<List<String>>(
        this,
        'deny_unmatched_requests_exempted_zone_names',
      );

  /// Reference to `disable_end_user_app_creation` attribute.
  TfRef<bool> get disableEndUserAppCreation =>
      TfRef.attribute<bool>(this, 'disable_end_user_app_creation');

  /// Reference to `is_ui_read_only` attribute.
  TfRef<bool> get isUiReadOnly =>
      TfRef.attribute<bool>(this, 'is_ui_read_only');

  /// Reference to `mfa_required_for_all_apps` attribute.
  TfRef<bool> get mfaRequiredForAllApps =>
      TfRef.attribute<bool>(this, 'mfa_required_for_all_apps');

  /// Reference to `session_duration` attribute.
  TfRef<String> get sessionDuration =>
      TfRef.attribute<String>(this, 'session_duration');

  /// Reference to `strict_service_token_auth` attribute.
  TfRef<bool> get strictServiceTokenAuth =>
      TfRef.attribute<bool>(this, 'strict_service_token_auth');

  /// Reference to `trusted_accounts` attribute.
  TfRef<List<String>> get trustedAccounts =>
      TfRef.attribute<List<String>>(this, 'trusted_accounts');

  /// Reference to `ui_read_only_toggle_reason` attribute.
  TfRef<String> get uiReadOnlyToggleReason =>
      TfRef.attribute<String>(this, 'ui_read_only_toggle_reason');

  /// Reference to `user_seat_expiration_inactive_time` attribute.
  TfRef<String> get userSeatExpirationInactiveTime =>
      TfRef.attribute<String>(this, 'user_seat_expiration_inactive_time');

  /// Reference to `warp_auth_non_browser_401` attribute.
  TfRef<bool> get warpAuthNonBrowser401 =>
      TfRef.attribute<bool>(this, 'warp_auth_non_browser_401');

  /// Reference to `warp_auth_session_duration` attribute.
  TfRef<String> get warpAuthSessionDuration =>
      TfRef.attribute<String>(this, 'warp_auth_session_duration');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `zone_id` attribute.
  TfRef<String> get zoneId => TfRef.attribute<String>(this, 'zone_id');
}
