// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../dx/aws_dx_connection.dart' show AwsDxConnection;

/// Sensitive field paths for `aws_dx_hosted_transit_virtual_interface`.
const Set<String> _awsDxHostedTransitVirtualInterfaceSensitive = <String>{};

/// Dx Hosted Transit Virtual Interface Address enum for `address_family`.
extension type const DxHostedTransitVirtualInterfaceAddressFamily._(
  TfArg<String> _
)
    implements TfArg<String> {
  DxHostedTransitVirtualInterfaceAddressFamily.variable(String name)
    : this._(TfArg.variable(name));
  DxHostedTransitVirtualInterfaceAddressFamily.expression(String template)
    : this._(TfArg.expression(template));
  const DxHostedTransitVirtualInterfaceAddressFamily.arg(TfArg<String> arg)
    : this._(arg);

  static const ipv4 = DxHostedTransitVirtualInterfaceAddressFamily._(
    TfArgLiteral('ipv4'),
  );
  static const ipv6 = DxHostedTransitVirtualInterfaceAddressFamily._(
    TfArgLiteral('ipv6'),
  );

  static const List<DxHostedTransitVirtualInterfaceAddressFamily> values = [
    ipv4,
    ipv6,
  ];
}

/// Exactly one of `bgp_asn`, `bgp_asn_long` on `aws_dx_hosted_transit_virtual_interface`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.bgpAsn(...)`.
sealed class DxHostedTransitVirtualInterfaceBgpAsn {
  const DxHostedTransitVirtualInterfaceBgpAsn();

  /// Sets `bgp_asn`.
  const factory DxHostedTransitVirtualInterfaceBgpAsn.bgpAsn(
    TfArg<num> bgpAsn,
  ) = DxHostedTransitVirtualInterfaceBgpAsnChoice;

  /// Sets `bgp_asn_long`.
  const factory DxHostedTransitVirtualInterfaceBgpAsn.bgpAsnLong(
    TfArg<String> bgpAsnLong,
  ) = DxHostedTransitVirtualInterfaceBgpAsnLong;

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

/// The [DxHostedTransitVirtualInterfaceBgpAsn.bgpAsn] choice: sets `bgp_asn`.
final class DxHostedTransitVirtualInterfaceBgpAsnChoice
    extends DxHostedTransitVirtualInterfaceBgpAsn {
  const DxHostedTransitVirtualInterfaceBgpAsnChoice(this.bgpAsn);

  final TfArg<num> bgpAsn;

  @internal
  @override
  String get blockKey => 'bgp_asn';

  @internal
  @override
  Map<String, Object?> encode() => {'bgp_asn': bgpAsn.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'bgp_asn': bgpAsn};
}

/// The [DxHostedTransitVirtualInterfaceBgpAsn.bgpAsnLong] choice: sets `bgp_asn_long`.
final class DxHostedTransitVirtualInterfaceBgpAsnLong
    extends DxHostedTransitVirtualInterfaceBgpAsn {
  const DxHostedTransitVirtualInterfaceBgpAsnLong(this.bgpAsnLong);

  final TfArg<String> bgpAsnLong;

  @internal
  @override
  String get blockKey => 'bgp_asn_long';

  @internal
  @override
  Map<String, Object?> encode() => {'bgp_asn_long': bgpAsnLong.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'bgp_asn_long': bgpAsnLong};
}

/// Factory wrapper for `aws_dx_hosted_transit_virtual_interface`.
final class AwsDxHostedTransitVirtualInterface extends Resource {
  AwsDxHostedTransitVirtualInterface(
    super.localName, {
    required DxHostedTransitVirtualInterfaceAddressFamily addressFamily,
    TfArg<String>? amazonAddress,
    required DxHostedTransitVirtualInterfaceBgpAsn bgpAsn,
    TfArg<String>? bgpAuthKey,
    required RefTo<AwsDxConnection> connectionId,
    TfArg<String>? customerAddress,
    TfArg<num>? mtu,
    required TfArg<String> name,
    required TfArg<String> ownerAccountId,
    TfArg<String>? rateLimit,
    TfArg<String>? region,
    required TfArg<num> vlan,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'address_family': addressFamily,
           'amazon_address': ?amazonAddress,
           ...bgpAsn.argMap,
           'bgp_auth_key': ?bgpAuthKey,
           'connection_id': connectionId.encodeAs('id'),
           'customer_address': ?customerAddress,
           'mtu': ?mtu,
           'name': name,
           'owner_account_id': ownerAccountId,
           'rate_limit': ?rateLimit,
           'region': ?region,
           'vlan': vlan,
         },
       );

  static const String tfType = 'aws_dx_hosted_transit_virtual_interface';

  @override
  Set<String> get sensitiveFields =>
      _awsDxHostedTransitVirtualInterfaceSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsDxHostedTransitVirtualInterface>`.
  RefTo<AwsDxHostedTransitVirtualInterface> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `amazon_side_asn` attribute.
  TfRef<String> get amazonSideAsn =>
      TfRef.attribute<String>(this, 'amazon_side_asn');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `aws_device` attribute.
  TfRef<String> get awsDevice => TfRef.attribute<String>(this, 'aws_device');

  /// Reference to `jumbo_frame_capable` attribute.
  TfRef<bool> get jumboFrameCapable =>
      TfRef.attribute<bool>(this, 'jumbo_frame_capable');

  /// Reference to `prefix_pool_allocated_count_ipv4` attribute.
  TfRef<num> get prefixPoolAllocatedCountIpv4 =>
      TfRef.attribute<num>(this, 'prefix_pool_allocated_count_ipv4');

  /// Reference to `prefix_pool_allocated_count_ipv6` attribute.
  TfRef<num> get prefixPoolAllocatedCountIpv6 =>
      TfRef.attribute<num>(this, 'prefix_pool_allocated_count_ipv6');

  /// Reference to `address_family` attribute.
  TfRef<String> get addressFamily =>
      TfRef.attribute<String>(this, 'address_family');

  /// Reference to `amazon_address` attribute.
  TfRef<String> get amazonAddress =>
      TfRef.attribute<String>(this, 'amazon_address');

  /// Reference to `bgp_asn` attribute.
  TfRef<num> get bgpAsn => TfRef.attribute<num>(this, 'bgp_asn');

  /// Reference to `bgp_asn_long` attribute.
  TfRef<String> get bgpAsnLong => TfRef.attribute<String>(this, 'bgp_asn_long');

  /// Reference to `bgp_auth_key` attribute.
  TfRef<String> get bgpAuthKey => TfRef.attribute<String>(this, 'bgp_auth_key');

  /// Reference to `connection_id` attribute.
  TfRef<String> get connectionId =>
      TfRef.attribute<String>(this, 'connection_id');

  /// Reference to `customer_address` attribute.
  TfRef<String> get customerAddress =>
      TfRef.attribute<String>(this, 'customer_address');

  /// Reference to `mtu` attribute.
  TfRef<num> get mtu => TfRef.attribute<num>(this, 'mtu');

  /// Reference to `owner_account_id` attribute.
  TfRef<String> get ownerAccountId =>
      TfRef.attribute<String>(this, 'owner_account_id');

  /// Reference to `rate_limit` attribute.
  TfRef<String> get rateLimit => TfRef.attribute<String>(this, 'rate_limit');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `vlan` attribute.
  TfRef<num> get vlan => TfRef.attribute<num>(this, 'vlan');
}
