// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../dx/aws_dx_gateway.dart' show AwsDxGateway;
import '../ec2/aws_vpn_gateway.dart' show AwsVpnGateway;

/// Sensitive field paths for `aws_dx_private_virtual_interface`.
const Set<String> _awsDxPrivateVirtualInterfaceSensitive = <String>{};

/// Dx Private Virtual Interface Address enum for `address_family`.
extension type const DxPrivateVirtualInterfaceAddressFamily._(TfArg<String> _)
    implements TfArg<String> {
  DxPrivateVirtualInterfaceAddressFamily.variable(String name)
    : this._(TfArg.variable(name));
  DxPrivateVirtualInterfaceAddressFamily.expression(String template)
    : this._(TfArg.expression(template));
  const DxPrivateVirtualInterfaceAddressFamily.arg(TfArg<String> arg)
    : this._(arg);

  static const ipv4 = DxPrivateVirtualInterfaceAddressFamily._(
    TfArgLiteral('ipv4'),
  );
  static const ipv6 = DxPrivateVirtualInterfaceAddressFamily._(
    TfArgLiteral('ipv6'),
  );

  static const List<DxPrivateVirtualInterfaceAddressFamily> values = [
    ipv4,
    ipv6,
  ];
}

/// Exactly one of `bgp_asn`, `bgp_asn_long` on `aws_dx_private_virtual_interface`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.bgpAsn(...)`.
sealed class DxPrivateVirtualInterfaceBgpAsn {
  const DxPrivateVirtualInterfaceBgpAsn();

  /// Sets `bgp_asn`.
  const factory DxPrivateVirtualInterfaceBgpAsn.bgpAsn(TfArg<num> bgpAsn) =
      DxPrivateVirtualInterfaceBgpAsnChoice;

  /// Sets `bgp_asn_long`.
  const factory DxPrivateVirtualInterfaceBgpAsn.bgpAsnLong(
    TfArg<String> bgpAsnLong,
  ) = DxPrivateVirtualInterfaceBgpAsnLong;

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

/// The [DxPrivateVirtualInterfaceBgpAsn.bgpAsn] choice: sets `bgp_asn`.
final class DxPrivateVirtualInterfaceBgpAsnChoice
    extends DxPrivateVirtualInterfaceBgpAsn {
  const DxPrivateVirtualInterfaceBgpAsnChoice(this.bgpAsn);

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

/// The [DxPrivateVirtualInterfaceBgpAsn.bgpAsnLong] choice: sets `bgp_asn_long`.
final class DxPrivateVirtualInterfaceBgpAsnLong
    extends DxPrivateVirtualInterfaceBgpAsn {
  const DxPrivateVirtualInterfaceBgpAsnLong(this.bgpAsnLong);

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

/// Exactly one of `dx_gateway_id`, `vpn_gateway_id` on `aws_dx_private_virtual_interface`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.dxGatewayId(...)`.
sealed class DxPrivateVirtualInterfaceGatewayId {
  const DxPrivateVirtualInterfaceGatewayId();

  /// Sets `dx_gateway_id`.
  const factory DxPrivateVirtualInterfaceGatewayId.dxGatewayId(
    RefTo<AwsDxGateway> dxGatewayId,
  ) = DxPrivateVirtualInterfaceDxGatewayId;

  /// Sets `vpn_gateway_id`.
  const factory DxPrivateVirtualInterfaceGatewayId.vpnGatewayId(
    RefTo<AwsVpnGateway> vpnGatewayId,
  ) = DxPrivateVirtualInterfaceVpnGatewayId;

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

/// The [DxPrivateVirtualInterfaceGatewayId.dxGatewayId] choice: sets `dx_gateway_id`.
final class DxPrivateVirtualInterfaceDxGatewayId
    extends DxPrivateVirtualInterfaceGatewayId {
  const DxPrivateVirtualInterfaceDxGatewayId(this.dxGatewayId);

  final RefTo<AwsDxGateway> dxGatewayId;

  @internal
  @override
  String get blockKey => 'dx_gateway_id';

  @internal
  @override
  Map<String, Object?> encode() => {
    'dx_gateway_id': dxGatewayId.encodeAs('id').toTfJson(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'dx_gateway_id': dxGatewayId.encodeAs('id'),
  };
}

/// The [DxPrivateVirtualInterfaceGatewayId.vpnGatewayId] choice: sets `vpn_gateway_id`.
final class DxPrivateVirtualInterfaceVpnGatewayId
    extends DxPrivateVirtualInterfaceGatewayId {
  const DxPrivateVirtualInterfaceVpnGatewayId(this.vpnGatewayId);

  final RefTo<AwsVpnGateway> vpnGatewayId;

  @internal
  @override
  String get blockKey => 'vpn_gateway_id';

  @internal
  @override
  Map<String, Object?> encode() => {
    'vpn_gateway_id': vpnGatewayId.encodeAs('id').toTfJson(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'vpn_gateway_id': vpnGatewayId.encodeAs('id'),
  };
}

/// Factory wrapper for `aws_dx_private_virtual_interface`.
final class AwsDxPrivateVirtualInterface extends Resource {
  AwsDxPrivateVirtualInterface(
    super.localName, {
    required DxPrivateVirtualInterfaceAddressFamily addressFamily,
    TfArg<String>? amazonAddress,
    required DxPrivateVirtualInterfaceBgpAsn bgpAsn,
    TfArg<String>? bgpAuthKey,
    required TfArg<String> connectionId,
    TfArg<String>? customerAddress,
    required DxPrivateVirtualInterfaceGatewayId gatewayId,
    TfArg<num>? mtu,
    required TfArg<String> name,
    TfArg<num>? prefixPoolAllocatedCountIpv4,
    TfArg<num>? prefixPoolAllocatedCountIpv6,
    TfArg<String>? rateLimit,
    TfArg<String>? region,
    TfArg<bool>? sitelinkEnabled,
    TfArg<Map<String, String>>? tags,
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
           'connection_id': connectionId,
           'customer_address': ?customerAddress,
           ...gatewayId.argMap,
           'mtu': ?mtu,
           'name': name,
           'prefix_pool_allocated_count_ipv4': ?prefixPoolAllocatedCountIpv4,
           'prefix_pool_allocated_count_ipv6': ?prefixPoolAllocatedCountIpv6,
           'rate_limit': ?rateLimit,
           'region': ?region,
           'sitelink_enabled': ?sitelinkEnabled,
           'tags': ?tags,
           'vlan': vlan,
         },
       );

  static const String tfType = 'aws_dx_private_virtual_interface';

  @override
  Set<String> get sensitiveFields => _awsDxPrivateVirtualInterfaceSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsDxPrivateVirtualInterface>`.
  RefTo<AwsDxPrivateVirtualInterface> get ref => RefTo.of(this);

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

  /// Reference to `dx_gateway_id` attribute.
  TfRef<String> get dxGatewayId =>
      TfRef.attribute<String>(this, 'dx_gateway_id');

  /// Reference to `mtu` attribute.
  TfRef<num> get mtu => TfRef.attribute<num>(this, 'mtu');

  /// Reference to `prefix_pool_allocated_count_ipv4` attribute.
  TfRef<num> get prefixPoolAllocatedCountIpv4 =>
      TfRef.attribute<num>(this, 'prefix_pool_allocated_count_ipv4');

  /// Reference to `prefix_pool_allocated_count_ipv6` attribute.
  TfRef<num> get prefixPoolAllocatedCountIpv6 =>
      TfRef.attribute<num>(this, 'prefix_pool_allocated_count_ipv6');

  /// Reference to `rate_limit` attribute.
  TfRef<String> get rateLimit => TfRef.attribute<String>(this, 'rate_limit');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `sitelink_enabled` attribute.
  TfRef<bool> get sitelinkEnabled =>
      TfRef.attribute<bool>(this, 'sitelink_enabled');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');

  /// Reference to `vlan` attribute.
  TfRef<num> get vlan => TfRef.attribute<num>(this, 'vlan');

  /// Reference to `vpn_gateway_id` attribute.
  TfRef<String> get vpnGatewayId =>
      TfRef.attribute<String>(this, 'vpn_gateway_id');
}
