// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../ec2/aws_vpc.dart' show AwsVpc;
import '../ec2/aws_vpc_route_server.dart' show AwsVpcRouteServer;

/// Sensitive field paths for `aws_vpc_route_server_vpc_association`.
const Set<String> _awsVpcRouteServerVpcAssociationSensitive = <String>{};

/// Factory wrapper for `aws_vpc_route_server_vpc_association`.
final class AwsVpcRouteServerVpcAssociation extends Resource {
  AwsVpcRouteServerVpcAssociation(
    super.localName, {
    TfArg<String>? region,
    required RefTo<AwsVpcRouteServer> routeServerId,
    required RefTo<AwsVpc> vpcId,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'region': ?region,
           'route_server_id': routeServerId.encodeAs('route_server_id'),
           'vpc_id': vpcId.encodeAs('id'),
         },
       );

  static const String tfType = 'aws_vpc_route_server_vpc_association';

  @override
  Set<String> get sensitiveFields => _awsVpcRouteServerVpcAssociationSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsVpcRouteServerVpcAssociation>`.
  RefTo<AwsVpcRouteServerVpcAssociation> get ref => RefTo.of(this);

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `route_server_id` attribute.
  TfRef<String> get routeServerId =>
      TfRef.attribute<String>(this, 'route_server_id');

  /// Reference to `vpc_id` attribute.
  TfRef<String> get vpcId => TfRef.attribute<String>(this, 'vpc_id');
}
