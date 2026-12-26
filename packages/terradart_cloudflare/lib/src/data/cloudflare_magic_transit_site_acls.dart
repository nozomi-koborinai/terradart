// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;
import '../magic/cloudflare_magic_transit_site.dart'
    show CloudflareMagicTransitSite;

/// Sensitive field paths for `cloudflare_magic_transit_site_acls`.
const Set<String> _cloudflareMagicTransitSiteAclsSensitive = <String>{};

/// Factory wrapper for `cloudflare_magic_transit_site_acls`.
///
/// Accepted Permissions
///
/// - `Magic Transit Read` - `Magic Transit Write` - `Magic WAN Read` - `Magic
/// WAN Write`
final class DataCloudflareMagicTransitSiteAcls extends Data {
  DataCloudflareMagicTransitSiteAcls(
    super.localName, {
    RefTo<CloudflareAccount>? accountId,
    TfArg<num>? maxItems,
    required RefTo<CloudflareMagicTransitSite> siteId,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'account_id': ?accountId?.encodeAs('id'),
           'max_items': ?maxItems,
           'site_id': siteId.encodeAs('id'),
         },
       );

  static const String tfType = 'cloudflare_magic_transit_site_acls';

  @override
  Set<String> get sensitiveFields => _cloudflareMagicTransitSiteAclsSensitive;

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `max_items` attribute.
  TfRef<num> get maxItems => TfRef.attribute<num>(this, 'max_items');

  /// Reference to `site_id` attribute.
  TfRef<String> get siteId => TfRef.attribute<String>(this, 'site_id');
}
