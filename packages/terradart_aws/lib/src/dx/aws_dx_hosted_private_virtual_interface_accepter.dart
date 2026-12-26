// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../dx/aws_dx_gateway.dart' show AwsDxGateway;
import '../dx/aws_dx_hosted_private_virtual_interface.dart'
    show AwsDxHostedPrivateVirtualInterface;
import '../ec2/aws_vpn_gateway.dart' show AwsVpnGateway;

/// Sensitive field paths for `aws_dx_hosted_private_virtual_interface_accepter`.
const Set<String> _awsDxHostedPrivateVirtualInterfaceAccepterSensitive =
    <String>{};

/// Exactly one of `dx_gateway_id`, `vpn_gateway_id` on `aws_dx_hosted_private_virtual_interface_accepter`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.dxGatewayId(...)`.
sealed class DxHostedPrivateVirtualInterfaceAccepterGatewayId {
  const DxHostedPrivateVirtualInterfaceAccepterGatewayId();

  /// Sets `dx_gateway_id`.
  const factory DxHostedPrivateVirtualInterfaceAccepterGatewayId.dxGatewayId(
    RefTo<AwsDxGateway> dxGatewayId,
  ) = DxHostedPrivateVirtualInterfaceAccepterDxGatewayId;

  /// Sets `vpn_gateway_id`.
  const factory DxHostedPrivateVirtualInterfaceAccepterGatewayId.vpnGatewayId(
    RefTo<AwsVpnGateway> vpnGatewayId,
  ) = DxHostedPrivateVirtualInterfaceAccepterVpnGatewayId;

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

/// The [DxHostedPrivateVirtualInterfaceAccepterGatewayId.dxGatewayId] choice: sets `dx_gateway_id`.
final class DxHostedPrivateVirtualInterfaceAccepterDxGatewayId
    extends DxHostedPrivateVirtualInterfaceAccepterGatewayId {
  const DxHostedPrivateVirtualInterfaceAccepterDxGatewayId(this.dxGatewayId);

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

/// The [DxHostedPrivateVirtualInterfaceAccepterGatewayId.vpnGatewayId] choice: sets `vpn_gateway_id`.
final class DxHostedPrivateVirtualInterfaceAccepterVpnGatewayId
    extends DxHostedPrivateVirtualInterfaceAccepterGatewayId {
  const DxHostedPrivateVirtualInterfaceAccepterVpnGatewayId(this.vpnGatewayId);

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

/// Factory wrapper for `aws_dx_hosted_private_virtual_interface_accepter`.
final class AwsDxHostedPrivateVirtualInterfaceAccepter extends Resource {
  AwsDxHostedPrivateVirtualInterfaceAccepter(
    super.localName, {
    required DxHostedPrivateVirtualInterfaceAccepterGatewayId gatewayId,
    TfArg<num>? prefixPoolAllocatedCountIpv4,
    TfArg<num>? prefixPoolAllocatedCountIpv6,
    TfArg<String>? region,
    TfArg<Map<String, String>>? tags,
    required RefTo<AwsDxHostedPrivateVirtualInterface> virtualInterfaceId,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           ...gatewayId.argMap,
           'prefix_pool_allocated_count_ipv4': ?prefixPoolAllocatedCountIpv4,
           'prefix_pool_allocated_count_ipv6': ?prefixPoolAllocatedCountIpv6,
           'region': ?region,
           'tags': ?tags,
           'virtual_interface_id': virtualInterfaceId.encodeAs('id'),
         },
       );

  static const String tfType =
      'aws_dx_hosted_private_virtual_interface_accepter';

  @override
  Set<String> get sensitiveFields =>
      _awsDxHostedPrivateVirtualInterfaceAccepterSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsDxHostedPrivateVirtualInterfaceAccepter>`.
  RefTo<AwsDxHostedPrivateVirtualInterfaceAccepter> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `dx_gateway_id` attribute.
  TfRef<String> get dxGatewayId =>
      TfRef.attribute<String>(this, 'dx_gateway_id');

  /// Reference to `prefix_pool_allocated_count_ipv4` attribute.
  TfRef<num> get prefixPoolAllocatedCountIpv4 =>
      TfRef.attribute<num>(this, 'prefix_pool_allocated_count_ipv4');

  /// Reference to `prefix_pool_allocated_count_ipv6` attribute.
  TfRef<num> get prefixPoolAllocatedCountIpv6 =>
      TfRef.attribute<num>(this, 'prefix_pool_allocated_count_ipv6');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');

  /// Reference to `virtual_interface_id` attribute.
  TfRef<String> get virtualInterfaceId =>
      TfRef.attribute<String>(this, 'virtual_interface_id');

  /// Reference to `vpn_gateway_id` attribute.
  TfRef<String> get vpnGatewayId =>
      TfRef.attribute<String>(this, 'vpn_gateway_id');
}
