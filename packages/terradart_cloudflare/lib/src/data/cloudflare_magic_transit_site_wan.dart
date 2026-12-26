// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;
import '../magic/cloudflare_magic_transit_site.dart'
    show CloudflareMagicTransitSite;
import '../magic/cloudflare_magic_transit_site_wan.dart';

/// Sensitive field paths for `cloudflare_magic_transit_site_wan`.
const Set<String> _cloudflareMagicTransitSiteWanSensitive = <String>{};

/// Factory wrapper for `cloudflare_magic_transit_site_wan`.
///
/// Accepted Permissions
///
/// - `Magic Transit Read` - `Magic Transit Write` - `Magic WAN Read` - `Magic
/// WAN Write`
final class DataCloudflareMagicTransitSiteWan extends Data {
  DataCloudflareMagicTransitSiteWan(
    super.localName, {
    required RefTo<CloudflareAccount> accountId,
    required RefTo<CloudflareMagicTransitSite> siteId,
    required TfArg<String> wanId,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'account_id': accountId.encodeAs('id'),
           'site_id': siteId.encodeAs('id'),
           'wan_id': wanId,
         },
       );

  static const String tfType = 'cloudflare_magic_transit_site_wan';

  @override
  Set<String> get sensitiveFields => _cloudflareMagicTransitSiteWanSensitive;

  /// A reference to the `cloudflare_magic_transit_site_wan` this data source reads, for
  /// arguments typed `RefTo<CloudflareMagicTransitSiteWan>`.
  RefTo<CloudflareMagicTransitSiteWan> get ref =>
      refAs<CloudflareMagicTransitSiteWan>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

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

  /// Reference to `vlan_tag` attribute.
  TfRef<num> get vlanTag => TfRef.attribute<num>(this, 'vlan_tag');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `site_id` attribute.
  TfRef<String> get siteId => TfRef.attribute<String>(this, 'site_id');

  /// Reference to `wan_id` attribute.
  TfRef<String> get wanId => TfRef.attribute<String>(this, 'wan_id');
}
