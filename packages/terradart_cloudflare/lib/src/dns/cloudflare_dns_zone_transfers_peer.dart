// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;
import '../dns/cloudflare_dns_zone_transfers_tsig.dart'
    show CloudflareDnsZoneTransfersTsig;

/// Sensitive field paths for `cloudflare_dns_zone_transfers_peer`.
const Set<String> _cloudflareDnsZoneTransfersPeerSensitive = <String>{};

/// Factory wrapper for `cloudflare_dns_zone_transfers_peer`.
///
/// Accepted Permissions
///
/// - `Account Settings Read` - `Account Settings Write`
final class CloudflareDnsZoneTransfersPeer extends Resource {
  CloudflareDnsZoneTransfersPeer(
    super.localName, {
    required RefTo<CloudflareAccount> accountId,
    TfArg<String>? ip,
    TfArg<bool>? ixfrEnable,
    required TfArg<String> name,
    TfArg<num>? port,
    RefTo<CloudflareDnsZoneTransfersTsig>? tsigId,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'account_id': accountId.encodeAs('id'),
           'ip': ?ip,
           'ixfr_enable': ?ixfrEnable,
           'name': name,
           'port': ?port,
           'tsig_id': ?tsigId?.encodeAs('id'),
         },
       );

  static const String tfType = 'cloudflare_dns_zone_transfers_peer';

  @override
  Set<String> get sensitiveFields => _cloudflareDnsZoneTransfersPeerSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<CloudflareDnsZoneTransfersPeer>`.
  RefTo<CloudflareDnsZoneTransfersPeer> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `ip` attribute.
  TfRef<String> get ip => TfRef.attribute<String>(this, 'ip');

  /// Reference to `ixfr_enable` attribute.
  TfRef<bool> get ixfrEnable => TfRef.attribute<bool>(this, 'ixfr_enable');

  /// Reference to `port` attribute.
  TfRef<num> get port => TfRef.attribute<num>(this, 'port');

  /// Reference to `tsig_id` attribute.
  TfRef<String> get tsigId => TfRef.attribute<String>(this, 'tsig_id');
}
