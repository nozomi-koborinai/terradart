// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;
import '../magic/cloudflare_magic_transit_site.dart'
    show CloudflareMagicTransitSite;
import '../magic/cloudflare_magic_transit_site_lan.dart'
    show CloudflareMagicTransitSiteLan;

/// Sensitive field paths for `cloudflare_magic_transit_site_acl`.
const Set<String> _cloudflareMagicTransitSiteAclSensitive = <String>{};

/// Magic Transit Site Acl enum for `protocols`.
extension type const MagicTransitSiteAclProtocols._(TfArg<String> _)
    implements TfArg<String> {
  MagicTransitSiteAclProtocols.variable(String name)
    : this._(TfArg.variable(name));
  MagicTransitSiteAclProtocols.expression(String template)
    : this._(TfArg.expression(template));
  const MagicTransitSiteAclProtocols.arg(TfArg<String> arg) : this._(arg);
  MagicTransitSiteAclProtocols.allOf(TfArg<List<String>> whole)
    : this._(TfArgAll(whole));

  static const tcp = MagicTransitSiteAclProtocols._(TfArgLiteral('tcp'));
  static const udp = MagicTransitSiteAclProtocols._(TfArgLiteral('udp'));
  static const icmp = MagicTransitSiteAclProtocols._(TfArgLiteral('icmp'));

  static const List<MagicTransitSiteAclProtocols> values = [tcp, udp, icmp];
}

/// Typed helper for the `lan_1` block of
/// `cloudflare_magic_transit_site_acl` (derived from provider schema).
@immutable
final class MagicTransitSiteAclLan1 {
  const MagicTransitSiteAclLan1({
    required this.lanId,
    this.lanName,
    this.portRanges,
    this.ports,
    this.subnets,
  });

  final RefTo<CloudflareMagicTransitSiteLan> lanId;

  final RefTo<CloudflareMagicTransitSiteLan>? lanName;

  final TfArg<List<String>>? portRanges;

  final TfArg<List<num>>? ports;

  final TfArg<List<String>>? subnets;

  @internal
  Map<String, Object?> encode() => {
    'lan_id': lanId.encodeAs('id').toTfJson(),
    'lan_name': ?lanName?.encodeAs('name').toTfJson(),
    'port_ranges': ?portRanges?.toTfJson(),
    'ports': ?ports?.toTfJson(),
    'subnets': ?subnets?.toTfJson(),
  };
}

/// Typed helper for the `lan_2` block of
/// `cloudflare_magic_transit_site_acl` (derived from provider schema).
@immutable
final class MagicTransitSiteAclLan2 {
  const MagicTransitSiteAclLan2({
    required this.lanId,
    this.lanName,
    this.portRanges,
    this.ports,
    this.subnets,
  });

  final RefTo<CloudflareMagicTransitSiteLan> lanId;

  final RefTo<CloudflareMagicTransitSiteLan>? lanName;

  final TfArg<List<String>>? portRanges;

  final TfArg<List<num>>? ports;

  final TfArg<List<String>>? subnets;

  @internal
  Map<String, Object?> encode() => {
    'lan_id': lanId.encodeAs('id').toTfJson(),
    'lan_name': ?lanName?.encodeAs('name').toTfJson(),
    'port_ranges': ?portRanges?.toTfJson(),
    'ports': ?ports?.toTfJson(),
    'subnets': ?subnets?.toTfJson(),
  };
}

/// Factory wrapper for `cloudflare_magic_transit_site_acl`.
///
/// Accepted Permissions
///
/// - `Magic Transit Read` - `Magic Transit Write` - `Magic WAN Read` - `Magic
/// WAN Write`
final class CloudflareMagicTransitSiteAcl extends Resource {
  CloudflareMagicTransitSiteAcl(
    super.localName, {
    required RefTo<CloudflareAccount> accountId,
    TfArg<String>? description,
    TfArg<bool>? forwardLocally,
    required TfArg<String> name,
    List<MagicTransitSiteAclProtocols>? protocols,
    required RefTo<CloudflareMagicTransitSite> siteId,
    TfArg<bool>? unidirectional,
    required MagicTransitSiteAclLan1 lan1,
    required MagicTransitSiteAclLan2 lan2,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'account_id': accountId.encodeAs('id'),
           'description': ?description,
           'forward_locally': ?forwardLocally,
           'name': name,
           'protocols': ?protocols?.encode(),
           'site_id': siteId.encodeAs('id'),
           'unidirectional': ?unidirectional,
           'lan_1': TfArg.literal(lan1.encode()),
           'lan_2': TfArg.literal(lan2.encode()),
         },
       );

  static const String tfType = 'cloudflare_magic_transit_site_acl';

  @override
  Set<String> get sensitiveFields => _cloudflareMagicTransitSiteAclSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<CloudflareMagicTransitSiteAcl>`.
  RefTo<CloudflareMagicTransitSiteAcl> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `forward_locally` attribute.
  TfRef<bool> get forwardLocally =>
      TfRef.attribute<bool>(this, 'forward_locally');

  /// Reference to `protocols` attribute.
  TfRef<List<String>> get protocols =>
      TfRef.attribute<List<String>>(this, 'protocols');

  /// Reference to `site_id` attribute.
  TfRef<String> get siteId => TfRef.attribute<String>(this, 'site_id');

  /// Reference to `unidirectional` attribute.
  TfRef<bool> get unidirectional =>
      TfRef.attribute<bool>(this, 'unidirectional');
}
