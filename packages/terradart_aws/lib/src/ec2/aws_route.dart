// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../ec2/aws_ec2_carrier_gateway.dart' show AwsEc2CarrierGateway;
import '../ec2/aws_ec2_managed_prefix_list.dart' show AwsEc2ManagedPrefixList;
import '../ec2/aws_ec2_transit_gateway.dart' show AwsEc2TransitGateway;
import '../ec2/aws_egress_only_internet_gateway.dart'
    show AwsEgressOnlyInternetGateway;
import '../ec2/aws_nat_gateway.dart' show AwsNatGateway;
import '../ec2/aws_vpc_endpoint.dart' show AwsVpcEndpoint;
import '../ec2/aws_vpc_peering_connection.dart' show AwsVpcPeeringConnection;
import '../odb/aws_odb_network.dart' show AwsOdbNetwork;

/// Sensitive field paths for `aws_route`.
const Set<String> _awsRouteSensitive = <String>{};

/// Exactly one of `carrier_gateway_id`, `core_network_arn`, `egress_only_gateway_id`, `gateway_id`, `local_gateway_id`, `nat_gateway_id`, `network_interface_id`, `odb_network_arn`, `transit_gateway_id`, `vpc_endpoint_id`, `vpc_peering_connection_id` on `aws_route`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.carrierGatewayId(...)`.
sealed class RouteTarget {
  const RouteTarget();

  /// Sets `carrier_gateway_id`.
  const factory RouteTarget.carrierGatewayId(
    RefTo<AwsEc2CarrierGateway> carrierGatewayId,
  ) = RouteTargetCarrierGatewayId;

  /// Sets `core_network_arn`.
  const factory RouteTarget.coreNetworkArn(TfArg<String> coreNetworkArn) =
      RouteTargetCoreNetworkArn;

  /// Sets `egress_only_gateway_id`.
  const factory RouteTarget.egressOnlyGatewayId(
    RefTo<AwsEgressOnlyInternetGateway> egressOnlyGatewayId,
  ) = RouteTargetEgressOnlyGatewayId;

  /// Sets `gateway_id`.
  const factory RouteTarget.gatewayId(TfArg<String> gatewayId) =
      RouteTargetGatewayId;

  /// Sets `local_gateway_id`.
  const factory RouteTarget.localGatewayId(TfArg<String> localGatewayId) =
      RouteTargetLocalGatewayId;

  /// Sets `nat_gateway_id`.
  const factory RouteTarget.natGatewayId(RefTo<AwsNatGateway> natGatewayId) =
      RouteTargetNatGatewayId;

  /// Sets `network_interface_id`.
  const factory RouteTarget.networkInterfaceId(
    TfArg<String> networkInterfaceId,
  ) = RouteTargetNetworkInterfaceId;

  /// Sets `odb_network_arn`.
  const factory RouteTarget.odbNetworkArn(RefTo<AwsOdbNetwork> odbNetworkArn) =
      RouteTargetOdbNetworkArn;

  /// Sets `transit_gateway_id`.
  const factory RouteTarget.transitGatewayId(
    RefTo<AwsEc2TransitGateway> transitGatewayId,
  ) = RouteTargetTransitGatewayId;

  /// Sets `vpc_endpoint_id`.
  const factory RouteTarget.vpcEndpointId(RefTo<AwsVpcEndpoint> vpcEndpointId) =
      RouteTargetVpcEndpointId;

  /// Sets `vpc_peering_connection_id`.
  const factory RouteTarget.vpcPeeringConnectionId(
    RefTo<AwsVpcPeeringConnection> vpcPeeringConnectionId,
  ) = RouteTargetVpcPeeringConnectionId;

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

/// The [RouteTarget.carrierGatewayId] choice: sets `carrier_gateway_id`.
final class RouteTargetCarrierGatewayId extends RouteTarget {
  const RouteTargetCarrierGatewayId(this.carrierGatewayId);

  final RefTo<AwsEc2CarrierGateway> carrierGatewayId;

  @internal
  @override
  String get blockKey => 'carrier_gateway_id';

  @internal
  @override
  Map<String, Object?> encode() => {
    'carrier_gateway_id': carrierGatewayId.encodeAs('id').toTfJson(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'carrier_gateway_id': carrierGatewayId.encodeAs('id'),
  };
}

/// The [RouteTarget.coreNetworkArn] choice: sets `core_network_arn`.
final class RouteTargetCoreNetworkArn extends RouteTarget {
  const RouteTargetCoreNetworkArn(this.coreNetworkArn);

  final TfArg<String> coreNetworkArn;

  @internal
  @override
  String get blockKey => 'core_network_arn';

  @internal
  @override
  Map<String, Object?> encode() => {
    'core_network_arn': coreNetworkArn.toTfJson(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'core_network_arn': coreNetworkArn,
  };
}

/// The [RouteTarget.egressOnlyGatewayId] choice: sets `egress_only_gateway_id`.
final class RouteTargetEgressOnlyGatewayId extends RouteTarget {
  const RouteTargetEgressOnlyGatewayId(this.egressOnlyGatewayId);

  final RefTo<AwsEgressOnlyInternetGateway> egressOnlyGatewayId;

  @internal
  @override
  String get blockKey => 'egress_only_gateway_id';

  @internal
  @override
  Map<String, Object?> encode() => {
    'egress_only_gateway_id': egressOnlyGatewayId.encodeAs('id').toTfJson(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'egress_only_gateway_id': egressOnlyGatewayId.encodeAs('id'),
  };
}

/// The [RouteTarget.gatewayId] choice: sets `gateway_id`.
final class RouteTargetGatewayId extends RouteTarget {
  const RouteTargetGatewayId(this.gatewayId);

  final TfArg<String> gatewayId;

  @internal
  @override
  String get blockKey => 'gateway_id';

  @internal
  @override
  Map<String, Object?> encode() => {'gateway_id': gatewayId.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'gateway_id': gatewayId};
}

/// The [RouteTarget.localGatewayId] choice: sets `local_gateway_id`.
final class RouteTargetLocalGatewayId extends RouteTarget {
  const RouteTargetLocalGatewayId(this.localGatewayId);

  final TfArg<String> localGatewayId;

  @internal
  @override
  String get blockKey => 'local_gateway_id';

  @internal
  @override
  Map<String, Object?> encode() => {
    'local_gateway_id': localGatewayId.toTfJson(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'local_gateway_id': localGatewayId,
  };
}

/// The [RouteTarget.natGatewayId] choice: sets `nat_gateway_id`.
final class RouteTargetNatGatewayId extends RouteTarget {
  const RouteTargetNatGatewayId(this.natGatewayId);

  final RefTo<AwsNatGateway> natGatewayId;

  @internal
  @override
  String get blockKey => 'nat_gateway_id';

  @internal
  @override
  Map<String, Object?> encode() => {
    'nat_gateway_id': natGatewayId.encodeAs('id').toTfJson(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'nat_gateway_id': natGatewayId.encodeAs('id'),
  };
}

/// The [RouteTarget.networkInterfaceId] choice: sets `network_interface_id`.
final class RouteTargetNetworkInterfaceId extends RouteTarget {
  const RouteTargetNetworkInterfaceId(this.networkInterfaceId);

  final TfArg<String> networkInterfaceId;

  @internal
  @override
  String get blockKey => 'network_interface_id';

  @internal
  @override
  Map<String, Object?> encode() => {
    'network_interface_id': networkInterfaceId.toTfJson(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'network_interface_id': networkInterfaceId,
  };
}

/// The [RouteTarget.odbNetworkArn] choice: sets `odb_network_arn`.
final class RouteTargetOdbNetworkArn extends RouteTarget {
  const RouteTargetOdbNetworkArn(this.odbNetworkArn);

  final RefTo<AwsOdbNetwork> odbNetworkArn;

  @internal
  @override
  String get blockKey => 'odb_network_arn';

  @internal
  @override
  Map<String, Object?> encode() => {
    'odb_network_arn': odbNetworkArn.encodeAs('arn').toTfJson(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'odb_network_arn': odbNetworkArn.encodeAs('arn'),
  };
}

/// The [RouteTarget.transitGatewayId] choice: sets `transit_gateway_id`.
final class RouteTargetTransitGatewayId extends RouteTarget {
  const RouteTargetTransitGatewayId(this.transitGatewayId);

  final RefTo<AwsEc2TransitGateway> transitGatewayId;

  @internal
  @override
  String get blockKey => 'transit_gateway_id';

  @internal
  @override
  Map<String, Object?> encode() => {
    'transit_gateway_id': transitGatewayId.encodeAs('id').toTfJson(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'transit_gateway_id': transitGatewayId.encodeAs('id'),
  };
}

/// The [RouteTarget.vpcEndpointId] choice: sets `vpc_endpoint_id`.
final class RouteTargetVpcEndpointId extends RouteTarget {
  const RouteTargetVpcEndpointId(this.vpcEndpointId);

  final RefTo<AwsVpcEndpoint> vpcEndpointId;

  @internal
  @override
  String get blockKey => 'vpc_endpoint_id';

  @internal
  @override
  Map<String, Object?> encode() => {
    'vpc_endpoint_id': vpcEndpointId.encodeAs('id').toTfJson(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'vpc_endpoint_id': vpcEndpointId.encodeAs('id'),
  };
}

/// The [RouteTarget.vpcPeeringConnectionId] choice: sets `vpc_peering_connection_id`.
final class RouteTargetVpcPeeringConnectionId extends RouteTarget {
  const RouteTargetVpcPeeringConnectionId(this.vpcPeeringConnectionId);

  final RefTo<AwsVpcPeeringConnection> vpcPeeringConnectionId;

  @internal
  @override
  String get blockKey => 'vpc_peering_connection_id';

  @internal
  @override
  Map<String, Object?> encode() => {
    'vpc_peering_connection_id': vpcPeeringConnectionId
        .encodeAs('id')
        .toTfJson(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'vpc_peering_connection_id': vpcPeeringConnectionId.encodeAs('id'),
  };
}

/// Exactly one of `destination_cidr_block`, `destination_ipv6_cidr_block`, `destination_prefix_list_id` on `aws_route`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.destinationCidrBlock(...)`.
sealed class RouteDestination {
  const RouteDestination();

  /// Sets `destination_cidr_block`.
  const factory RouteDestination.destinationCidrBlock(
    TfArg<String> destinationCidrBlock,
  ) = RouteDestinationCidrBlock;

  /// Sets `destination_ipv6_cidr_block`.
  const factory RouteDestination.destinationIpv6CidrBlock(
    TfArg<String> destinationIpv6CidrBlock,
  ) = RouteDestinationIpv6CidrBlock;

  /// Sets `destination_prefix_list_id`.
  const factory RouteDestination.destinationPrefixListId(
    RefTo<AwsEc2ManagedPrefixList> destinationPrefixListId,
  ) = RouteDestinationPrefixListId;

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

/// The [RouteDestination.destinationCidrBlock] choice: sets `destination_cidr_block`.
final class RouteDestinationCidrBlock extends RouteDestination {
  const RouteDestinationCidrBlock(this.destinationCidrBlock);

  final TfArg<String> destinationCidrBlock;

  @internal
  @override
  String get blockKey => 'destination_cidr_block';

  @internal
  @override
  Map<String, Object?> encode() => {
    'destination_cidr_block': destinationCidrBlock.toTfJson(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'destination_cidr_block': destinationCidrBlock,
  };
}

/// The [RouteDestination.destinationIpv6CidrBlock] choice: sets `destination_ipv6_cidr_block`.
final class RouteDestinationIpv6CidrBlock extends RouteDestination {
  const RouteDestinationIpv6CidrBlock(this.destinationIpv6CidrBlock);

  final TfArg<String> destinationIpv6CidrBlock;

  @internal
  @override
  String get blockKey => 'destination_ipv6_cidr_block';

  @internal
  @override
  Map<String, Object?> encode() => {
    'destination_ipv6_cidr_block': destinationIpv6CidrBlock.toTfJson(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'destination_ipv6_cidr_block': destinationIpv6CidrBlock,
  };
}

/// The [RouteDestination.destinationPrefixListId] choice: sets `destination_prefix_list_id`.
final class RouteDestinationPrefixListId extends RouteDestination {
  const RouteDestinationPrefixListId(this.destinationPrefixListId);

  final RefTo<AwsEc2ManagedPrefixList> destinationPrefixListId;

  @internal
  @override
  String get blockKey => 'destination_prefix_list_id';

  @internal
  @override
  Map<String, Object?> encode() => {
    'destination_prefix_list_id': destinationPrefixListId
        .encodeAs('id')
        .toTfJson(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'destination_prefix_list_id': destinationPrefixListId.encodeAs('id'),
  };
}

/// Factory wrapper for `aws_route`.
final class AwsRoute extends Resource {
  AwsRoute(
    super.localName, {
    required RouteTarget target,
    required RouteDestination destination,
    TfArg<String>? region,
    required TfArg<String> routeTableId,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           ...target.argMap,
           ...destination.argMap,
           'region': ?region,
           'route_table_id': routeTableId,
         },
       );

  static const String tfType = 'aws_route';

  @override
  Set<String> get sensitiveFields => _awsRouteSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsRoute>`.
  RefTo<AwsRoute> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `igw_firewall` attribute.
  TfRef<List<Map<String, Object?>>> get igwFirewall =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'igw_firewall');

  /// Reference to `instance_id` attribute.
  TfRef<String> get instanceId => TfRef.attribute<String>(this, 'instance_id');

  /// Reference to `instance_owner_id` attribute.
  TfRef<String> get instanceOwnerId =>
      TfRef.attribute<String>(this, 'instance_owner_id');

  /// Reference to `origin` attribute.
  TfRef<String> get origin => TfRef.attribute<String>(this, 'origin');

  /// Reference to `state` attribute.
  TfRef<String> get state => TfRef.attribute<String>(this, 'state');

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

  /// Reference to `vpc_endpoint_id` attribute.
  TfRef<String> get vpcEndpointId =>
      TfRef.attribute<String>(this, 'vpc_endpoint_id');

  /// Reference to `vpc_peering_connection_id` attribute.
  TfRef<String> get vpcPeeringConnectionId =>
      TfRef.attribute<String>(this, 'vpc_peering_connection_id');
}
