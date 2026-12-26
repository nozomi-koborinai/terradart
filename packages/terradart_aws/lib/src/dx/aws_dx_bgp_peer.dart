// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../dx/aws_dx_private_virtual_interface.dart'
    show AwsDxPrivateVirtualInterface;

/// Sensitive field paths for `aws_dx_bgp_peer`.
const Set<String> _awsDxBgpPeerSensitive = <String>{};

/// Dx Bgp Peer Address enum for `address_family`.
extension type const DxBgpPeerAddressFamily._(TfArg<String> _)
    implements TfArg<String> {
  DxBgpPeerAddressFamily.variable(String name) : this._(TfArg.variable(name));
  DxBgpPeerAddressFamily.expression(String template)
    : this._(TfArg.expression(template));
  const DxBgpPeerAddressFamily.arg(TfArg<String> arg) : this._(arg);

  static const ipv4 = DxBgpPeerAddressFamily._(TfArgLiteral('ipv4'));
  static const ipv6 = DxBgpPeerAddressFamily._(TfArgLiteral('ipv6'));

  static const List<DxBgpPeerAddressFamily> values = [ipv4, ipv6];
}

/// Exactly one of `bgp_asn`, `bgp_asn_long` on `aws_dx_bgp_peer`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.bgpAsn(...)`.
sealed class DxBgpPeerBgpAsn {
  const DxBgpPeerBgpAsn();

  /// Sets `bgp_asn`.
  const factory DxBgpPeerBgpAsn.bgpAsn(TfArg<num> bgpAsn) =
      DxBgpPeerBgpAsnChoice;

  /// Sets `bgp_asn_long`.
  const factory DxBgpPeerBgpAsn.bgpAsnLong(TfArg<String> bgpAsnLong) =
      DxBgpPeerBgpAsnLong;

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

/// The [DxBgpPeerBgpAsn.bgpAsn] choice: sets `bgp_asn`.
final class DxBgpPeerBgpAsnChoice extends DxBgpPeerBgpAsn {
  const DxBgpPeerBgpAsnChoice(this.bgpAsn);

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

/// The [DxBgpPeerBgpAsn.bgpAsnLong] choice: sets `bgp_asn_long`.
final class DxBgpPeerBgpAsnLong extends DxBgpPeerBgpAsn {
  const DxBgpPeerBgpAsnLong(this.bgpAsnLong);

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

/// Factory wrapper for `aws_dx_bgp_peer`.
final class AwsDxBgpPeer extends Resource {
  AwsDxBgpPeer(
    super.localName, {
    required DxBgpPeerAddressFamily addressFamily,
    TfArg<String>? amazonAddress,
    required DxBgpPeerBgpAsn bgpAsn,
    TfArg<String>? bgpAuthKey,
    TfArg<String>? customerAddress,
    TfArg<String>? region,
    required RefTo<AwsDxPrivateVirtualInterface> virtualInterfaceId,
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
           'customer_address': ?customerAddress,
           'region': ?region,
           'virtual_interface_id': virtualInterfaceId.encodeAs('id'),
         },
       );

  static const String tfType = 'aws_dx_bgp_peer';

  @override
  Set<String> get sensitiveFields => _awsDxBgpPeerSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsDxBgpPeer>`.
  RefTo<AwsDxBgpPeer> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `aws_device` attribute.
  TfRef<String> get awsDevice => TfRef.attribute<String>(this, 'aws_device');

  /// Reference to `bgp_peer_id` attribute.
  TfRef<String> get bgpPeerId => TfRef.attribute<String>(this, 'bgp_peer_id');

  /// Reference to `bgp_status` attribute.
  TfRef<String> get bgpStatus => TfRef.attribute<String>(this, 'bgp_status');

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

  /// Reference to `customer_address` attribute.
  TfRef<String> get customerAddress =>
      TfRef.attribute<String>(this, 'customer_address');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `virtual_interface_id` attribute.
  TfRef<String> get virtualInterfaceId =>
      TfRef.attribute<String>(this, 'virtual_interface_id');
}
