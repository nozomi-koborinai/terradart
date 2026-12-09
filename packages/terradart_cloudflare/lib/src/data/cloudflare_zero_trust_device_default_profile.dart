// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
// ignore_for_file: prefer_relative_imports
import 'package:terradart_core/terradart_core.dart';
import '../zero_trust/cloudflare_zero_trust_device_default_profile.dart';
import '../account/cloudflare_account.dart' show CloudflareAccount;

/// Sensitive field paths for `cloudflare_zero_trust_device_default_profile`.
const Set<String> _cloudflareZeroTrustDeviceDefaultProfileSensitive =
    <String>{};

/// Factory wrapper for `cloudflare_zero_trust_device_default_profile`.
final class DataCloudflareZeroTrustDeviceDefaultProfile extends Data {
  static const String tfType = 'cloudflare_zero_trust_device_default_profile';

  DataCloudflareZeroTrustDeviceDefaultProfile(
    super.localName, {
    RefTo<CloudflareAccount>? accountId,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {'account_id': ?accountId?.encodeAs('id')},
       );

  @override
  Set<String> get sensitiveFields =>
      _cloudflareZeroTrustDeviceDefaultProfileSensitive;

  /// A reference to the `cloudflare_zero_trust_device_default_profile` this data source reads, for
  /// arguments typed `RefTo<CloudflareZeroTrustDeviceDefaultProfile>`.
  RefTo<CloudflareZeroTrustDeviceDefaultProfile> get ref =>
      RefTo.read(this); // ignore: invalid_use_of_internal_member

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `allow_mode_switch` attribute.
  TfRef<bool> get allowModeSwitch =>
      TfRef.attribute<bool>(this, 'allow_mode_switch');

  /// Reference to `allow_updates` attribute.
  TfRef<bool> get allowUpdates => TfRef.attribute<bool>(this, 'allow_updates');

  /// Reference to `allowed_to_leave` attribute.
  TfRef<bool> get allowedToLeave =>
      TfRef.attribute<bool>(this, 'allowed_to_leave');

  /// Reference to `auto_connect` attribute.
  TfRef<num> get autoConnect => TfRef.attribute<num>(this, 'auto_connect');

  /// Reference to `captive_portal` attribute.
  TfRef<num> get captivePortal => TfRef.attribute<num>(this, 'captive_portal');

  /// Reference to `default` attribute.
  TfRef<bool> get defaultAttr => TfRef.attribute<bool>(this, 'default');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `disable_auto_fallback` attribute.
  TfRef<bool> get disableAutoFallback =>
      TfRef.attribute<bool>(this, 'disable_auto_fallback');

  /// Reference to `enable_device_credential_authentication` attribute.
  TfRef<bool> get enableDeviceCredentialAuthentication =>
      TfRef.attribute<bool>(this, 'enable_device_credential_authentication');

  /// Reference to `enable_netbt` attribute.
  TfRef<bool> get enableNetbt => TfRef.attribute<bool>(this, 'enable_netbt');

  /// Reference to `enabled` attribute.
  TfRef<bool> get enabled => TfRef.attribute<bool>(this, 'enabled');

  /// Reference to `exclude_office_ips` attribute.
  TfRef<bool> get excludeOfficeIps =>
      TfRef.attribute<bool>(this, 'exclude_office_ips');

  /// Reference to `gateway_unique_id` attribute.
  TfRef<String> get gatewayUniqueId =>
      TfRef.attribute<String>(this, 'gateway_unique_id');

  /// Reference to `lan_allow_minutes` attribute.
  TfRef<num> get lanAllowMinutes =>
      TfRef.attribute<num>(this, 'lan_allow_minutes');

  /// Reference to `lan_allow_subnet_size` attribute.
  TfRef<num> get lanAllowSubnetSize =>
      TfRef.attribute<num>(this, 'lan_allow_subnet_size');

  /// Reference to `policy_id` attribute.
  TfRef<String> get policyId => TfRef.attribute<String>(this, 'policy_id');

  /// Reference to `profile_type` attribute.
  TfRef<String> get profileType =>
      TfRef.attribute<String>(this, 'profile_type');

  /// Reference to `register_interface_ip_with_dns` attribute.
  TfRef<bool> get registerInterfaceIpWithDns =>
      TfRef.attribute<bool>(this, 'register_interface_ip_with_dns');

  /// Reference to `sccm_vpn_boundary_support` attribute.
  TfRef<bool> get sccmVpnBoundarySupport =>
      TfRef.attribute<bool>(this, 'sccm_vpn_boundary_support');

  /// Reference to `support_url` attribute.
  TfRef<String> get supportUrl => TfRef.attribute<String>(this, 'support_url');

  /// Reference to `switch_locked` attribute.
  TfRef<bool> get switchLocked => TfRef.attribute<bool>(this, 'switch_locked');

  /// Reference to `tunnel_protocol` attribute.
  TfRef<String> get tunnelProtocol =>
      TfRef.attribute<String>(this, 'tunnel_protocol');

  /// Reference to `uninstall_protection` attribute.
  TfRef<bool> get uninstallProtection =>
      TfRef.attribute<bool>(this, 'uninstall_protection');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');
}
