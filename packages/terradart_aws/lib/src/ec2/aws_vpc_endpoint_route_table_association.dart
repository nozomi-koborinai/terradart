// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../ec2/aws_vpc_endpoint.dart' show AwsVpcEndpoint;

/// Sensitive field paths for `aws_vpc_endpoint_route_table_association`.
const Set<String> _awsVpcEndpointRouteTableAssociationSensitive = <String>{};

/// Factory wrapper for `aws_vpc_endpoint_route_table_association`.
final class AwsVpcEndpointRouteTableAssociation extends Resource {
  AwsVpcEndpointRouteTableAssociation(
    super.localName, {
    TfArg<String>? region,
    required TfArg<String> routeTableId,
    required RefTo<AwsVpcEndpoint> vpcEndpointId,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'region': ?region,
           'route_table_id': routeTableId,
           'vpc_endpoint_id': vpcEndpointId.encodeAs('id'),
         },
       );

  static const String tfType = 'aws_vpc_endpoint_route_table_association';

  @override
  Set<String> get sensitiveFields =>
      _awsVpcEndpointRouteTableAssociationSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsVpcEndpointRouteTableAssociation>`.
  RefTo<AwsVpcEndpointRouteTableAssociation> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `route_table_id` attribute.
  TfRef<String> get routeTableId =>
      TfRef.attribute<String>(this, 'route_table_id');

  /// Reference to `vpc_endpoint_id` attribute.
  TfRef<String> get vpcEndpointId =>
      TfRef.attribute<String>(this, 'vpc_endpoint_id');
}
