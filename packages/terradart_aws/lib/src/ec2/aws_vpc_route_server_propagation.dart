// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../ec2/aws_route_table.dart' show AwsRouteTable;
import '../ec2/aws_vpc_route_server.dart' show AwsVpcRouteServer;

/// Sensitive field paths for `aws_vpc_route_server_propagation`.
const Set<String> _awsVpcRouteServerPropagationSensitive = <String>{};

/// Factory wrapper for `aws_vpc_route_server_propagation`.
final class AwsVpcRouteServerPropagation extends Resource {
  AwsVpcRouteServerPropagation(
    super.localName, {
    TfArg<String>? region,
    required RefTo<AwsVpcRouteServer> routeServerId,
    required RefTo<AwsRouteTable> routeTableId,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'region': ?region,
           'route_server_id': routeServerId.encodeAs('route_server_id'),
           'route_table_id': routeTableId.encodeAs('id'),
         },
       );

  static const String tfType = 'aws_vpc_route_server_propagation';

  @override
  Set<String> get sensitiveFields => _awsVpcRouteServerPropagationSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsVpcRouteServerPropagation>`.
  RefTo<AwsVpcRouteServerPropagation> get ref => RefTo.of(this);

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `route_server_id` attribute.
  TfRef<String> get routeServerId =>
      TfRef.attribute<String>(this, 'route_server_id');

  /// Reference to `route_table_id` attribute.
  TfRef<String> get routeTableId =>
      TfRef.attribute<String>(this, 'route_table_id');
}
