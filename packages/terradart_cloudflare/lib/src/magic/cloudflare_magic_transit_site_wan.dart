// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;
import '../magic/cloudflare_magic_transit_site.dart'
    show CloudflareMagicTransitSite;

/// Sensitive field paths for `cloudflare_magic_transit_site_wan`.
const Set<String> _cloudflareMagicTransitSiteWanSensitive = <String>{};

/// Magic Transit Site Wan Health Check enum for `health_check_rate`.
extension type const MagicTransitSiteWanHealthCheckRate._(TfArg<String> _)
    implements TfArg<String> {
  MagicTransitSiteWanHealthCheckRate.variable(String name)
    : this._(TfArg.variable(name));
  MagicTransitSiteWanHealthCheckRate.expression(String template)
    : this._(TfArg.expression(template));
  const MagicTransitSiteWanHealthCheckRate.arg(TfArg<String> arg) : this._(arg);

  static const low = MagicTransitSiteWanHealthCheckRate._(TfArgLiteral('low'));
  static const mid = MagicTransitSiteWanHealthCheckRate._(TfArgLiteral('mid'));
  static const high = MagicTransitSiteWanHealthCheckRate._(
    TfArgLiteral('high'),
  );

  static const List<MagicTransitSiteWanHealthCheckRate> values = [
    low,
    mid,
    high,
  ];
}

/// Typed helper for the `static_addressing` block of
/// `cloudflare_magic_transit_site_wan` (derived from provider schema).
@immutable
final class MagicTransitSiteWanStaticAddressing {
  const MagicTransitSiteWanStaticAddressing({
    required this.address,
    required this.gatewayAddress,
    this.secondaryAddress,
    this.secondaryGatewayAddress,
  });

  final TfArg<String> address;

  final TfArg<String> gatewayAddress;

  final TfArg<String>? secondaryAddress;

  final TfArg<String>? secondaryGatewayAddress;

  @internal
  Map<String, Object?> encode() => {
    'address': address.toTfJson(),
    'gateway_address': gatewayAddress.toTfJson(),
    'secondary_address': ?secondaryAddress?.toTfJson(),
    'secondary_gateway_address': ?secondaryGatewayAddress?.toTfJson(),
  };
}

/// Factory wrapper for `cloudflare_magic_transit_site_wan`.
///
/// Accepted Permissions
///
/// - `Magic Transit Read` - `Magic Transit Write` - `Magic WAN Read` - `Magic
/// WAN Write`
final class CloudflareMagicTransitSiteWan extends Resource {
  CloudflareMagicTransitSiteWan(
    super.localName, {
    required RefTo<CloudflareAccount> accountId,
    MagicTransitSiteWanHealthCheckRate? healthCheckRate,
    TfArg<bool>? loadBalanceInnerFlows,
    TfArg<String>? name,
    required TfArg<num> physport,
    TfArg<num>? priority,
    TfArg<num>? provisionedDownloadKbps,
    TfArg<num>? provisionedUploadKbps,
    required RefTo<CloudflareMagicTransitSite> siteId,
    TfArg<num>? vlanTag,
    MagicTransitSiteWanStaticAddressing? staticAddressing,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'account_id': accountId.encodeAs('id'),
           'health_check_rate': ?healthCheckRate,
           'load_balance_inner_flows': ?loadBalanceInnerFlows,
           'name': ?name,
           'physport': physport,
           'priority': ?priority,
           'provisioned_download_kbps': ?provisionedDownloadKbps,
           'provisioned_upload_kbps': ?provisionedUploadKbps,
           'site_id': siteId.encodeAs('id'),
           'vlan_tag': ?vlanTag,
           if (staticAddressing != null)
             'static_addressing': TfArg.literal(staticAddressing.encode()),
         },
       );

  static const String tfType = 'cloudflare_magic_transit_site_wan';

  @override
  Set<String> get sensitiveFields => _cloudflareMagicTransitSiteWanSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<CloudflareMagicTransitSiteWan>`.
  RefTo<CloudflareMagicTransitSiteWan> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `health_check_rate` attribute.
  TfRef<String> get healthCheckRate =>
      TfRef.attribute<String>(this, 'health_check_rate');

  /// Reference to `load_balance_inner_flows` attribute.
  TfRef<bool> get loadBalanceInnerFlows =>
      TfRef.attribute<bool>(this, 'load_balance_inner_flows');

  /// Reference to `physport` attribute.
  TfRef<num> get physport => TfRef.attribute<num>(this, 'physport');

  /// Reference to `priority` attribute.
  TfRef<num> get priority => TfRef.attribute<num>(this, 'priority');

  /// Reference to `provisioned_download_kbps` attribute.
  TfRef<num> get provisionedDownloadKbps =>
      TfRef.attribute<num>(this, 'provisioned_download_kbps');

  /// Reference to `provisioned_upload_kbps` attribute.
  TfRef<num> get provisionedUploadKbps =>
      TfRef.attribute<num>(this, 'provisioned_upload_kbps');

  /// Reference to `site_id` attribute.
  TfRef<String> get siteId => TfRef.attribute<String>(this, 'site_id');

  /// Reference to `vlan_tag` attribute.
  TfRef<num> get vlanTag => TfRef.attribute<num>(this, 'vlan_tag');
}
