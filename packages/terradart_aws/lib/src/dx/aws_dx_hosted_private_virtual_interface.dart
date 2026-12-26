// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

/// Sensitive field paths for `aws_dx_hosted_private_virtual_interface`.
const Set<String> _awsDxHostedPrivateVirtualInterfaceSensitive = <String>{};

/// Dx Hosted Private Virtual Interface Address enum for `address_family`.
extension type const DxHostedPrivateVirtualInterfaceAddressFamily._(
  TfArg<String> _
)
    implements TfArg<String> {
  DxHostedPrivateVirtualInterfaceAddressFamily.variable(String name)
    : this._(TfArg.variable(name));
  DxHostedPrivateVirtualInterfaceAddressFamily.expression(String template)
    : this._(TfArg.expression(template));
  const DxHostedPrivateVirtualInterfaceAddressFamily.arg(TfArg<String> arg)
    : this._(arg);

  static const ipv4 = DxHostedPrivateVirtualInterfaceAddressFamily._(
    TfArgLiteral('ipv4'),
  );
  static const ipv6 = DxHostedPrivateVirtualInterfaceAddressFamily._(
    TfArgLiteral('ipv6'),
  );

  static const List<DxHostedPrivateVirtualInterfaceAddressFamily> values = [
    ipv4,
    ipv6,
  ];
}

/// Exactly one of `bgp_asn`, `bgp_asn_long` on `aws_dx_hosted_private_virtual_interface`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.bgpAsn(...)`.
sealed class DxHostedPrivateVirtualInterfaceBgpAsn {
  const DxHostedPrivateVirtualInterfaceBgpAsn();

  /// Sets `bgp_asn`.
  const factory DxHostedPrivateVirtualInterfaceBgpAsn.bgpAsn(
    TfArg<num> bgpAsn,
  ) = DxHostedPrivateVirtualInterfaceBgpAsnChoice;

  /// Sets `bgp_asn_long`.
  const factory DxHostedPrivateVirtualInterfaceBgpAsn.bgpAsnLong(
    TfArg<String> bgpAsnLong,
  ) = DxHostedPrivateVirtualInterfaceBgpAsnLong;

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

/// The [DxHostedPrivateVirtualInterfaceBgpAsn.bgpAsn] choice: sets `bgp_asn`.
final class DxHostedPrivateVirtualInterfaceBgpAsnChoice
    extends DxHostedPrivateVirtualInterfaceBgpAsn {
  const DxHostedPrivateVirtualInterfaceBgpAsnChoice(this.bgpAsn);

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

/// The [DxHostedPrivateVirtualInterfaceBgpAsn.bgpAsnLong] choice: sets `bgp_asn_long`.
final class DxHostedPrivateVirtualInterfaceBgpAsnLong
    extends DxHostedPrivateVirtualInterfaceBgpAsn {
  const DxHostedPrivateVirtualInterfaceBgpAsnLong(this.bgpAsnLong);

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

/// Factory wrapper for `aws_dx_hosted_private_virtual_interface`.
final class AwsDxHostedPrivateVirtualInterface extends Resource {
  AwsDxHostedPrivateVirtualInterface(
    super.localName, {
    required DxHostedPrivateVirtualInterfaceAddressFamily addressFamily,
    TfArg<String>? amazonAddress,
    required DxHostedPrivateVirtualInterfaceBgpAsn bgpAsn,
    TfArg<String>? bgpAuthKey,
    required TfArg<String> connectionId,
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
           'connection_id': connectionId,
           'customer_address': ?customerAddress,
           'mtu': ?mtu,
           'name': name,
           'owner_account_id': ownerAccountId,
           'rate_limit': ?rateLimit,
           'region': ?region,
           'vlan': vlan,
         },
       );

  static const String tfType = 'aws_dx_hosted_private_virtual_interface';

  @override
  Set<String> get sensitiveFields =>
      _awsDxHostedPrivateVirtualInterfaceSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsDxHostedPrivateVirtualInterface>`.
  RefTo<AwsDxHostedPrivateVirtualInterface> get ref => RefTo.of(this);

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
