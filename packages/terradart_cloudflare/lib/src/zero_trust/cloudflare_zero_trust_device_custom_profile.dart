// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;
import '../zero_trust/cloudflare_zero_trust_tunnel_cloudflared_virtual_network.dart'
    show CloudflareZeroTrustTunnelCloudflaredVirtualNetwork;

/// Sensitive field paths for `cloudflare_zero_trust_device_custom_profile`.
const Set<String> _cloudflareZeroTrustDeviceCustomProfileSensitive = <String>{};

/// Zero Trust Device Custom Profile enum for `profile_type`.
extension type const ZeroTrustDeviceCustomProfileType._(TfArg<String> _)
    implements TfArg<String> {
  ZeroTrustDeviceCustomProfileType.variable(String name)
    : this._(TfArg.variable(name));
  ZeroTrustDeviceCustomProfileType.expression(String template)
    : this._(TfArg.expression(template));
  const ZeroTrustDeviceCustomProfileType.arg(TfArg<String> arg) : this._(arg);

  static const warp = ZeroTrustDeviceCustomProfileType._(TfArgLiteral('warp'));
  static const browserExtension = ZeroTrustDeviceCustomProfileType._(
    TfArgLiteral('browser_extension'),
  );

  static const List<ZeroTrustDeviceCustomProfileType> values = [
    warp,
    browserExtension,
  ];
}

/// At most one of `exclude`, `include` on `cloudflare_zero_trust_device_custom_profile`: the provider rejects
/// more than one, so each variant sets one of them and a
/// null choice sets none.
///
/// Pick one with a dot shorthand: `.exclude(...)`.
sealed class ZeroTrustDeviceCustomProfileSplitTunnel {
  const ZeroTrustDeviceCustomProfileSplitTunnel();

  /// Sets `exclude`.
  const factory ZeroTrustDeviceCustomProfileSplitTunnel.exclude(
    List<ZeroTrustDeviceCustomProfileExclude> exclude,
  ) = ZeroTrustDeviceCustomProfileSplitTunnelExclude;

  /// Sets `include`.
  const factory ZeroTrustDeviceCustomProfileSplitTunnel.include(
    List<ZeroTrustDeviceCustomProfileInclude> include,
  ) = ZeroTrustDeviceCustomProfileSplitTunnelInclude;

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

/// The [ZeroTrustDeviceCustomProfileSplitTunnel.exclude] choice: sets `exclude`.
final class ZeroTrustDeviceCustomProfileSplitTunnelExclude
    extends ZeroTrustDeviceCustomProfileSplitTunnel {
  const ZeroTrustDeviceCustomProfileSplitTunnelExclude(this.exclude);

  final List<ZeroTrustDeviceCustomProfileExclude> exclude;

  @internal
  @override
  String get blockKey => 'exclude';

  @internal
  @override
  Map<String, Object?> encode() => {
    'exclude': [for (final e in exclude) e.encode()],
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'exclude': TfArg.literal([for (final e in exclude) e.encode()]),
  };
}

/// The [ZeroTrustDeviceCustomProfileSplitTunnel.include] choice: sets `include`.
final class ZeroTrustDeviceCustomProfileSplitTunnelInclude
    extends ZeroTrustDeviceCustomProfileSplitTunnel {
  const ZeroTrustDeviceCustomProfileSplitTunnelInclude(this.include);

  final List<ZeroTrustDeviceCustomProfileInclude> include;

  @internal
  @override
  String get blockKey => 'include';

  @internal
  @override
  Map<String, Object?> encode() => {
    'include': [for (final e in include) e.encode()],
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'include': TfArg.literal([for (final e in include) e.encode()]),
  };
}

/// Typed helper for the `browser_extension_config` block of
/// `cloudflare_zero_trust_device_custom_profile` (derived from provider schema).
@immutable
final class ZeroTrustDeviceCustomProfileBrowserExtensionConfig {
  const ZeroTrustDeviceCustomProfileBrowserExtensionConfig({
    required this.proxyControl,
    required this.proxyEnabled,
  });

  final ZeroTrustDeviceCustomProfileProxyControl proxyControl;

  final TfArg<bool> proxyEnabled;

  @internal
  Map<String, Object?> encode() => {
    'proxy_control': proxyControl.toTfJson(),
    'proxy_enabled': proxyEnabled.toTfJson(),
  };
}

/// `proxy_control` — derived from the provider schema description.
extension type const ZeroTrustDeviceCustomProfileProxyControl._(TfArg<String> _)
    implements TfArg<String> {
  ZeroTrustDeviceCustomProfileProxyControl.variable(String name)
    : this._(TfArg.variable(name));
  ZeroTrustDeviceCustomProfileProxyControl.expression(String template)
    : this._(TfArg.expression(template));
  const ZeroTrustDeviceCustomProfileProxyControl.arg(TfArg<String> arg)
    : this._(arg);

  static const unlocked = ZeroTrustDeviceCustomProfileProxyControl._(
    TfArgLiteral('unlocked'),
  );
  static const locked = ZeroTrustDeviceCustomProfileProxyControl._(
    TfArgLiteral('locked'),
  );

  static const List<ZeroTrustDeviceCustomProfileProxyControl> values = [
    unlocked,
    locked,
  ];
}

/// Typed helper for the `dns_search_suffixes` block of
/// `cloudflare_zero_trust_device_custom_profile` (derived from provider schema).
@immutable
final class ZeroTrustDeviceCustomProfileDnsSearchSuffixes {
  const ZeroTrustDeviceCustomProfileDnsSearchSuffixes({
    this.description,
    required this.suffix,
  });

  final TfArg<String>? description;

  final TfArg<String> suffix;

  @internal
  Map<String, Object?> encode() => {
    'description': ?description?.toTfJson(),
    'suffix': suffix.toTfJson(),
  };
}

/// Typed helper for the `exclude` block of
/// `cloudflare_zero_trust_device_custom_profile` (derived from provider schema).
@immutable
final class ZeroTrustDeviceCustomProfileExclude {
  const ZeroTrustDeviceCustomProfileExclude({
    this.address,
    this.description,
    this.host,
  });

  final TfArg<String>? address;

  final TfArg<String>? description;

  final TfArg<String>? host;

  @internal
  Map<String, Object?> encode() => {
    'address': ?address?.toTfJson(),
    'description': ?description?.toTfJson(),
    'host': ?host?.toTfJson(),
  };
}

/// Typed helper for the `global_acceleration` block of
/// `cloudflare_zero_trust_device_custom_profile` (derived from provider schema).
@immutable
final class ZeroTrustDeviceCustomProfileGlobalAcceleration {
  const ZeroTrustDeviceCustomProfileGlobalAcceleration({
    this.allowManualOverride,
    required this.apiEndpoints,
    this.autoswitch,
    required this.enabled,
    required this.masqueEndpoints,
    required this.wireguardEndpoints,
  });

  final TfArg<bool>? allowManualOverride;

  final TfArg<List<String>> apiEndpoints;

  final TfArg<bool>? autoswitch;

  final TfArg<bool> enabled;

  final TfArg<List<String>> masqueEndpoints;

  final TfArg<List<String>> wireguardEndpoints;

  @internal
  Map<String, Object?> encode() => {
    'allow_manual_override': ?allowManualOverride?.toTfJson(),
    'api_endpoints': apiEndpoints.toTfJson(),
    'autoswitch': ?autoswitch?.toTfJson(),
    'enabled': enabled.toTfJson(),
    'masque_endpoints': masqueEndpoints.toTfJson(),
    'wireguard_endpoints': wireguardEndpoints.toTfJson(),
  };
}

/// Typed helper for the `include` block of
/// `cloudflare_zero_trust_device_custom_profile` (derived from provider schema).
@immutable
final class ZeroTrustDeviceCustomProfileInclude {
  const ZeroTrustDeviceCustomProfileInclude({
    this.address,
    this.description,
    this.host,
  });

  final TfArg<String>? address;

  final TfArg<String>? description;

  final TfArg<String>? host;

  @internal
  Map<String, Object?> encode() => {
    'address': ?address?.toTfJson(),
    'description': ?description?.toTfJson(),
    'host': ?host?.toTfJson(),
  };
}

/// Typed helper for the `service_mode_v2` block of
/// `cloudflare_zero_trust_device_custom_profile` (derived from provider schema).
@immutable
final class ZeroTrustDeviceCustomProfileServiceModeV2 {
  const ZeroTrustDeviceCustomProfileServiceModeV2({this.mode, this.port});

  final TfArg<String>? mode;

  final TfArg<num>? port;

  @internal
  Map<String, Object?> encode() => {
    'mode': ?mode?.toTfJson(),
    'port': ?port?.toTfJson(),
  };
}

/// Typed helper for the `virtual_networks` block of
/// `cloudflare_zero_trust_device_custom_profile` (derived from provider schema).
@immutable
final class ZeroTrustDeviceCustomProfileVirtualNetworks {
  const ZeroTrustDeviceCustomProfileVirtualNetworks({
    required this.allowed,
    required this.defaultCase,
  });

  final TfArg<List<RefTo<CloudflareZeroTrustTunnelCloudflaredVirtualNetwork>>>
  allowed;

  final RefTo<CloudflareZeroTrustTunnelCloudflaredVirtualNetwork> defaultCase;

  @internal
  Map<String, Object?> encode() => {
    'allowed': allowed.encodeAs('id').toTfJson(),
    'default': defaultCase.encodeAs('id').toTfJson(),
  };
}

/// Factory wrapper for `cloudflare_zero_trust_device_custom_profile`.
///
/// Accepted Permissions
///
/// - `Zero Trust Write`
final class CloudflareZeroTrustDeviceCustomProfile extends Resource {
  CloudflareZeroTrustDeviceCustomProfile(
    super.localName, {
    required RefTo<CloudflareAccount> accountId,
    TfArg<bool>? allowModeSwitch,
    TfArg<bool>? allowUpdates,
    TfArg<bool>? allowedToLeave,
    TfArg<List<Map<String, String>>>? alwaysExclude,
    TfArg<List<Map<String, String>>>? alwaysInclude,
    TfArg<num>? autoConnect,
    TfArg<num>? captivePortal,
    TfArg<String>? description,
    TfArg<bool>? disableAutoFallback,
    TfArg<bool>? enableDeviceCredentialAuthentication,
    TfArg<bool>? enableNetbt,
    TfArg<bool>? enabled,
    TfArg<bool>? excludeOfficeIps,
    TfArg<num>? lanAllowMinutes,
    TfArg<num>? lanAllowSubnetSize,
    TfArg<String>? match,
    required TfArg<String> name,
    TfArg<num>? precedence,
    ZeroTrustDeviceCustomProfileType? profileType,
    TfArg<bool>? registerInterfaceIpWithDns,
    TfArg<bool>? sccmVpnBoundarySupport,
    TfArg<Map<String, String>>? speedTestSettings,
    TfArg<String>? supportUrl,
    TfArg<bool>? switchLocked,
    TfArg<String>? tunnelProtocol,
    TfArg<bool>? uninstallProtection,
    ZeroTrustDeviceCustomProfileBrowserExtensionConfig? browserExtensionConfig,
    List<ZeroTrustDeviceCustomProfileDnsSearchSuffixes>? dnsSearchSuffixes,
    ZeroTrustDeviceCustomProfileSplitTunnel? splitTunnel,
    ZeroTrustDeviceCustomProfileGlobalAcceleration? globalAcceleration,
    ZeroTrustDeviceCustomProfileServiceModeV2? serviceModeV2,
    ZeroTrustDeviceCustomProfileVirtualNetworks? virtualNetworks,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'account_id': accountId.encodeAs('id'),
           'allow_mode_switch': ?allowModeSwitch,
           'allow_updates': ?allowUpdates,
           'allowed_to_leave': ?allowedToLeave,
           'always_exclude': ?alwaysExclude,
           'always_include': ?alwaysInclude,
           'auto_connect': ?autoConnect,
           'captive_portal': ?captivePortal,
           'description': ?description,
           'disable_auto_fallback': ?disableAutoFallback,
           'enable_device_credential_authentication':
               ?enableDeviceCredentialAuthentication,
           'enable_netbt': ?enableNetbt,
           'enabled': ?enabled,
           'exclude_office_ips': ?excludeOfficeIps,
           'lan_allow_minutes': ?lanAllowMinutes,
           'lan_allow_subnet_size': ?lanAllowSubnetSize,
           'match': ?match,
           'name': name,
           'precedence': ?precedence,
           'profile_type': ?profileType,
           'register_interface_ip_with_dns': ?registerInterfaceIpWithDns,
           'sccm_vpn_boundary_support': ?sccmVpnBoundarySupport,
           'speed_test_settings': ?speedTestSettings,
           'support_url': ?supportUrl,
           'switch_locked': ?switchLocked,
           'tunnel_protocol': ?tunnelProtocol,
           'uninstall_protection': ?uninstallProtection,
           if (browserExtensionConfig != null)
             'browser_extension_config': TfArg.literal(
               browserExtensionConfig.encode(),
             ),
           if (dnsSearchSuffixes != null)
             'dns_search_suffixes': TfArg.literal([
               for (final e in dnsSearchSuffixes) e.encode(),
             ]),
           ...?splitTunnel?.argMap,
           if (globalAcceleration != null)
             'global_acceleration': TfArg.literal(globalAcceleration.encode()),
           if (serviceModeV2 != null)
             'service_mode_v2': TfArg.literal(serviceModeV2.encode()),
           if (virtualNetworks != null)
             'virtual_networks': TfArg.literal(virtualNetworks.encode()),
         },
       );

  static const String tfType = 'cloudflare_zero_trust_device_custom_profile';

  @override
  Set<String> get sensitiveFields =>
      _cloudflareZeroTrustDeviceCustomProfileSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<CloudflareZeroTrustDeviceCustomProfile>`.
  RefTo<CloudflareZeroTrustDeviceCustomProfile> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `default` attribute.
  TfRef<bool> get defaultAttr => TfRef.attribute<bool>(this, 'default');

  /// Reference to `gateway_unique_id` attribute.
  TfRef<String> get gatewayUniqueId =>
      TfRef.attribute<String>(this, 'gateway_unique_id');

  /// Reference to `policy_id` attribute.
  TfRef<String> get policyId => TfRef.attribute<String>(this, 'policy_id');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `allow_mode_switch` attribute.
  TfRef<bool> get allowModeSwitch =>
      TfRef.attribute<bool>(this, 'allow_mode_switch');

  /// Reference to `allow_updates` attribute.
  TfRef<bool> get allowUpdates => TfRef.attribute<bool>(this, 'allow_updates');

  /// Reference to `allowed_to_leave` attribute.
  TfRef<bool> get allowedToLeave =>
      TfRef.attribute<bool>(this, 'allowed_to_leave');

  /// Reference to `always_exclude` attribute.
  TfRef<List<Map<String, String>>> get alwaysExclude =>
      TfRef.attribute<List<Map<String, String>>>(this, 'always_exclude');

  /// Reference to `always_include` attribute.
  TfRef<List<Map<String, String>>> get alwaysInclude =>
      TfRef.attribute<List<Map<String, String>>>(this, 'always_include');

  /// Reference to `auto_connect` attribute.
  TfRef<num> get autoConnect => TfRef.attribute<num>(this, 'auto_connect');

  /// Reference to `captive_portal` attribute.
  TfRef<num> get captivePortal => TfRef.attribute<num>(this, 'captive_portal');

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

  /// Reference to `lan_allow_minutes` attribute.
  TfRef<num> get lanAllowMinutes =>
      TfRef.attribute<num>(this, 'lan_allow_minutes');

  /// Reference to `lan_allow_subnet_size` attribute.
  TfRef<num> get lanAllowSubnetSize =>
      TfRef.attribute<num>(this, 'lan_allow_subnet_size');

  /// Reference to `match` attribute.
  TfRef<String> get match => TfRef.attribute<String>(this, 'match');

  /// Reference to `precedence` attribute.
  TfRef<num> get precedence => TfRef.attribute<num>(this, 'precedence');

  /// Reference to `profile_type` attribute.
  TfRef<String> get profileType =>
      TfRef.attribute<String>(this, 'profile_type');

  /// Reference to `register_interface_ip_with_dns` attribute.
  TfRef<bool> get registerInterfaceIpWithDns =>
      TfRef.attribute<bool>(this, 'register_interface_ip_with_dns');

  /// Reference to `sccm_vpn_boundary_support` attribute.
  TfRef<bool> get sccmVpnBoundarySupport =>
      TfRef.attribute<bool>(this, 'sccm_vpn_boundary_support');

  /// Reference to `speed_test_settings` attribute.
  TfRef<Map<String, String>> get speedTestSettings =>
      TfRef.attribute<Map<String, String>>(this, 'speed_test_settings');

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
}
