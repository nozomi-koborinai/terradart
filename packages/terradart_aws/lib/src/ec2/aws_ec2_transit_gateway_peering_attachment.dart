// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../ec2/aws_ec2_transit_gateway.dart' show AwsEc2TransitGateway;

/// Sensitive field paths for `aws_ec2_transit_gateway_peering_attachment`.
const Set<String> _awsEc2TransitGatewayPeeringAttachmentSensitive = <String>{};

/// Typed helper for the `options` block of
/// `aws_ec2_transit_gateway_peering_attachment` (derived from provider schema).
@immutable
final class Ec2TransitGatewayPeeringAttachmentOptions {
  const Ec2TransitGatewayPeeringAttachmentOptions({this.dynamicRouting});

  final Ec2TransitGatewayPeeringAttachmentDynamicRouting? dynamicRouting;

  @internal
  Map<String, Object?> encode() => {
    'dynamic_routing': ?dynamicRouting?.toTfJson(),
  };
}

/// `dynamic_routing` — derived from the provider schema description.
extension type const Ec2TransitGatewayPeeringAttachmentDynamicRouting._(
  TfArg<String> _
)
    implements TfArg<String> {
  Ec2TransitGatewayPeeringAttachmentDynamicRouting.variable(String name)
    : this._(TfArg.variable(name));
  Ec2TransitGatewayPeeringAttachmentDynamicRouting.expression(String template)
    : this._(TfArg.expression(template));
  const Ec2TransitGatewayPeeringAttachmentDynamicRouting.arg(TfArg<String> arg)
    : this._(arg);

  static const enable = Ec2TransitGatewayPeeringAttachmentDynamicRouting._(
    TfArgLiteral('enable'),
  );
  static const disable = Ec2TransitGatewayPeeringAttachmentDynamicRouting._(
    TfArgLiteral('disable'),
  );

  static const List<Ec2TransitGatewayPeeringAttachmentDynamicRouting> values = [
    enable,
    disable,
  ];
}

/// Factory wrapper for `aws_ec2_transit_gateway_peering_attachment`.
final class AwsEc2TransitGatewayPeeringAttachment extends Resource {
  AwsEc2TransitGatewayPeeringAttachment(
    super.localName, {
    RefTo<AwsEc2TransitGateway>? peerAccountId,
    required TfArg<String> peerRegion,
    required RefTo<AwsEc2TransitGateway> peerTransitGatewayId,
    TfArg<String>? region,
    TfArg<Map<String, String>>? tags,
    required RefTo<AwsEc2TransitGateway> transitGatewayId,
    Ec2TransitGatewayPeeringAttachmentOptions? options,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'peer_account_id': ?peerAccountId?.encodeAs('owner_id'),
           'peer_region': peerRegion,
           'peer_transit_gateway_id': peerTransitGatewayId.encodeAs('id'),
           'region': ?region,
           'tags': ?tags,
           'transit_gateway_id': transitGatewayId.encodeAs('id'),
           if (options != null) 'options': TfArg.literal(options.encode()),
         },
       );

  static const String tfType = 'aws_ec2_transit_gateway_peering_attachment';

  @override
  Set<String> get sensitiveFields =>
      _awsEc2TransitGatewayPeeringAttachmentSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsEc2TransitGatewayPeeringAttachment>`.
  RefTo<AwsEc2TransitGatewayPeeringAttachment> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `state` attribute.
  TfRef<String> get state => TfRef.attribute<String>(this, 'state');

  /// Reference to `peer_account_id` attribute.
  TfRef<String> get peerAccountId =>
      TfRef.attribute<String>(this, 'peer_account_id');

  /// Reference to `peer_region` attribute.
  TfRef<String> get peerRegion => TfRef.attribute<String>(this, 'peer_region');

  /// Reference to `peer_transit_gateway_id` attribute.
  TfRef<String> get peerTransitGatewayId =>
      TfRef.attribute<String>(this, 'peer_transit_gateway_id');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');

  /// Reference to `transit_gateway_id` attribute.
  TfRef<String> get transitGatewayId =>
      TfRef.attribute<String>(this, 'transit_gateway_id');
}
