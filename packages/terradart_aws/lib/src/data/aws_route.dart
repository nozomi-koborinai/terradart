// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../ec2/aws_ec2_carrier_gateway.dart' show AwsEc2CarrierGateway;
import '../ec2/aws_ec2_managed_prefix_list.dart' show AwsEc2ManagedPrefixList;
import '../ec2/aws_ec2_transit_gateway.dart' show AwsEc2TransitGateway;
import '../ec2/aws_egress_only_internet_gateway.dart'
    show AwsEgressOnlyInternetGateway;
import '../ec2/aws_nat_gateway.dart' show AwsNatGateway;
import '../ec2/aws_route.dart';
import '../ec2/aws_vpc_peering_connection.dart' show AwsVpcPeeringConnection;
import '../odb/aws_odb_network.dart' show AwsOdbNetwork;

/// Sensitive field paths for `aws_route`.
const Set<String> _awsRouteSensitive = <String>{};

/// Factory wrapper for `aws_route`.
final class DataAwsRoute extends Data {
  DataAwsRoute(
    super.localName, {
    RefTo<AwsEc2CarrierGateway>? carrierGatewayId,
    TfArg<String>? coreNetworkArn,
    TfArg<String>? destinationCidrBlock,
    TfArg<String>? destinationIpv6CidrBlock,
    RefTo<AwsEc2ManagedPrefixList>? destinationPrefixListId,
    RefTo<AwsEgressOnlyInternetGateway>? egressOnlyGatewayId,
    TfArg<String>? gatewayId,
    TfArg<String>? instanceId,
    TfArg<String>? localGatewayId,
    RefTo<AwsNatGateway>? natGatewayId,
    TfArg<String>? networkInterfaceId,
    RefTo<AwsOdbNetwork>? odbNetworkArn,
    TfArg<String>? region,
    required TfArg<String> routeTableId,
    RefTo<AwsEc2TransitGateway>? transitGatewayId,
    RefTo<AwsVpcPeeringConnection>? vpcPeeringConnectionId,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'carrier_gateway_id': ?carrierGatewayId?.encodeAs('id'),
           'core_network_arn': ?coreNetworkArn,
           'destination_cidr_block': ?destinationCidrBlock,
           'destination_ipv6_cidr_block': ?destinationIpv6CidrBlock,
           'destination_prefix_list_id': ?destinationPrefixListId?.encodeAs(
             'id',
           ),
           'egress_only_gateway_id': ?egressOnlyGatewayId?.encodeAs('id'),
           'gateway_id': ?gatewayId,
           'instance_id': ?instanceId,
           'local_gateway_id': ?localGatewayId,
           'nat_gateway_id': ?natGatewayId?.encodeAs('id'),
           'network_interface_id': ?networkInterfaceId,
           'odb_network_arn': ?odbNetworkArn?.encodeAs('arn'),
           'region': ?region,
           'route_table_id': routeTableId,
           'transit_gateway_id': ?transitGatewayId?.encodeAs('id'),
           'vpc_peering_connection_id': ?vpcPeeringConnectionId?.encodeAs('id'),
         },
       );

  static const String tfType = 'aws_route';

  @override
  Set<String> get sensitiveFields => _awsRouteSensitive;

  /// A reference to the `aws_route` this data source reads, for
  /// arguments typed `RefTo<AwsRoute>`.
  RefTo<AwsRoute> get ref => refAs<AwsRoute>();

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `igw_firewall` attribute.
  TfRef<List<Map<String, Object?>>> get igwFirewall =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'igw_firewall');

  /// Reference to `carrier_gateway_id` attribute.
  TfRef<String> get carrierGatewayId =>
      TfRef.attribute<String>(this, 'carrier_gateway_id');

  /// Reference to `core_network_arn` attribute.
  TfRef<String> get coreNetworkArn =>
      TfRef.attribute<String>(this, 'core_network_arn');

  /// Reference to `destination_cidr_block` attribute.
  TfRef<String> get destinationCidrBlock =>
      TfRef.attribute<String>(this, 'destination_cidr_block');

  /// Reference to `destination_ipv6_cidr_block` attribute.
  TfRef<String> get destinationIpv6CidrBlock =>
      TfRef.attribute<String>(this, 'destination_ipv6_cidr_block');

  /// Reference to `destination_prefix_list_id` attribute.
  TfRef<String> get destinationPrefixListId =>
      TfRef.attribute<String>(this, 'destination_prefix_list_id');

  /// Reference to `egress_only_gateway_id` attribute.
  TfRef<String> get egressOnlyGatewayId =>
      TfRef.attribute<String>(this, 'egress_only_gateway_id');

  /// Reference to `gateway_id` attribute.
  TfRef<String> get gatewayId => TfRef.attribute<String>(this, 'gateway_id');

  /// Reference to `instance_id` attribute.
  TfRef<String> get instanceId => TfRef.attribute<String>(this, 'instance_id');

  /// Reference to `local_gateway_id` attribute.
  TfRef<String> get localGatewayId =>
      TfRef.attribute<String>(this, 'local_gateway_id');

  /// Reference to `nat_gateway_id` attribute.
  TfRef<String> get natGatewayId =>
      TfRef.attribute<String>(this, 'nat_gateway_id');

  /// Reference to `network_interface_id` attribute.
  TfRef<String> get networkInterfaceId =>
      TfRef.attribute<String>(this, 'network_interface_id');

  /// Reference to `odb_network_arn` attribute.
  TfRef<String> get odbNetworkArn =>
      TfRef.attribute<String>(this, 'odb_network_arn');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `route_table_id` attribute.
  TfRef<String> get routeTableId =>
      TfRef.attribute<String>(this, 'route_table_id');

  /// Reference to `transit_gateway_id` attribute.
  TfRef<String> get transitGatewayId =>
      TfRef.attribute<String>(this, 'transit_gateway_id');

  /// Reference to `vpc_peering_connection_id` attribute.
  TfRef<String> get vpcPeeringConnectionId =>
      TfRef.attribute<String>(this, 'vpc_peering_connection_id');
}
