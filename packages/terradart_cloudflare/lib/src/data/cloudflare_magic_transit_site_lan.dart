// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;
import '../magic/cloudflare_magic_transit_site.dart'
    show CloudflareMagicTransitSite;
import '../magic/cloudflare_magic_transit_site_lan.dart';

/// Sensitive field paths for `cloudflare_magic_transit_site_lan`.
const Set<String> _cloudflareMagicTransitSiteLanSensitive = <String>{};

/// Factory wrapper for `cloudflare_magic_transit_site_lan`.
///
/// Accepted Permissions
///
/// - `Magic Transit Read` - `Magic Transit Write` - `Magic WAN Read` - `Magic
/// WAN Write`
final class DataCloudflareMagicTransitSiteLan extends Data {
  DataCloudflareMagicTransitSiteLan(
    super.localName, {
    required RefTo<CloudflareAccount> accountId,
    required TfArg<String> lanId,
    required RefTo<CloudflareMagicTransitSite> siteId,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'account_id': accountId.encodeAs('id'),
           'lan_id': lanId,
           'site_id': siteId.encodeAs('id'),
         },
       );

  static const String tfType = 'cloudflare_magic_transit_site_lan';

  @override
  Set<String> get sensitiveFields => _cloudflareMagicTransitSiteLanSensitive;

  /// A reference to the `cloudflare_magic_transit_site_lan` this data source reads, for
  /// arguments typed `RefTo<CloudflareMagicTransitSiteLan>`.
  RefTo<CloudflareMagicTransitSiteLan> get ref =>
      refAs<CloudflareMagicTransitSiteLan>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `bond_id` attribute.
  TfRef<num> get bondId => TfRef.attribute<num>(this, 'bond_id');

  /// Reference to `ha_link` attribute.
  TfRef<bool> get haLink => TfRef.attribute<bool>(this, 'ha_link');

  /// Reference to `is_breakout` attribute.
  TfRef<bool> get isBreakout => TfRef.attribute<bool>(this, 'is_breakout');

  /// Reference to `is_prioritized` attribute.
  TfRef<bool> get isPrioritized =>
      TfRef.attribute<bool>(this, 'is_prioritized');

  /// Reference to `physport` attribute.
  TfRef<num> get physport => TfRef.attribute<num>(this, 'physport');

  /// Reference to `vlan_tag` attribute.
  TfRef<num> get vlanTag => TfRef.attribute<num>(this, 'vlan_tag');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `lan_id` attribute.
  TfRef<String> get lanId => TfRef.attribute<String>(this, 'lan_id');

  /// Reference to `site_id` attribute.
  TfRef<String> get siteId => TfRef.attribute<String>(this, 'site_id');
}
