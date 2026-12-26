// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../ec2/aws_internet_gateway.dart' show AwsInternetGateway;
import '../ec2/aws_subnet.dart' show AwsSubnet;

/// Sensitive field paths for `aws_route_table_association`.
const Set<String> _awsRouteTableAssociationSensitive = <String>{};

/// Exactly one of `gateway_id`, `subnet_id` on `aws_route_table_association`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.gatewayId(...)`.
sealed class RouteTableAssociationTarget {
  const RouteTableAssociationTarget();

  /// Sets `gateway_id`.
  const factory RouteTableAssociationTarget.gatewayId(
    RefTo<AwsInternetGateway> gatewayId,
  ) = RouteTableAssociationTargetGatewayId;

  /// Sets `subnet_id`.
  const factory RouteTableAssociationTarget.subnetId(
    RefTo<AwsSubnet> subnetId,
  ) = RouteTableAssociationTargetSubnetId;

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

/// The [RouteTableAssociationTarget.gatewayId] choice: sets `gateway_id`.
final class RouteTableAssociationTargetGatewayId
    extends RouteTableAssociationTarget {
  const RouteTableAssociationTargetGatewayId(this.gatewayId);

  final RefTo<AwsInternetGateway> gatewayId;

  @internal
  @override
  String get blockKey => 'gateway_id';

  @internal
  @override
  Map<String, Object?> encode() => {
    'gateway_id': gatewayId.encodeAs('id').toTfJson(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'gateway_id': gatewayId.encodeAs('id'),
  };
}

/// The [RouteTableAssociationTarget.subnetId] choice: sets `subnet_id`.
final class RouteTableAssociationTargetSubnetId
    extends RouteTableAssociationTarget {
  const RouteTableAssociationTargetSubnetId(this.subnetId);

  final RefTo<AwsSubnet> subnetId;

  @internal
  @override
  String get blockKey => 'subnet_id';

  @internal
  @override
  Map<String, Object?> encode() => {
    'subnet_id': subnetId.encodeAs('id').toTfJson(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'subnet_id': subnetId.encodeAs('id'),
  };
}

/// Factory wrapper for `aws_route_table_association`.
final class AwsRouteTableAssociation extends Resource {
  AwsRouteTableAssociation(
    super.localName, {
    required RouteTableAssociationTarget target,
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
           'region': ?region,
           'route_table_id': routeTableId,
         },
       );

  static const String tfType = 'aws_route_table_association';

  @override
  Set<String> get sensitiveFields => _awsRouteTableAssociationSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsRouteTableAssociation>`.
  RefTo<AwsRouteTableAssociation> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `gateway_id` attribute.
  TfRef<String> get gatewayId => TfRef.attribute<String>(this, 'gateway_id');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `route_table_id` attribute.
  TfRef<String> get routeTableId =>
      TfRef.attribute<String>(this, 'route_table_id');

  /// Reference to `subnet_id` attribute.
  TfRef<String> get subnetId => TfRef.attribute<String>(this, 'subnet_id');
}
