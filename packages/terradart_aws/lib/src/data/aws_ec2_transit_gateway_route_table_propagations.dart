// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../ec2/aws_ec2_transit_gateway_route_table.dart'
    show AwsEc2TransitGatewayRouteTable;

/// Sensitive field paths for `aws_ec2_transit_gateway_route_table_propagations`.
const Set<String> _awsEc2TransitGatewayRouteTablePropagationsSensitive =
    <String>{};

/// Typed helper for the `filter` block of
/// `aws_ec2_transit_gateway_route_table_propagations` (derived from provider schema).
@immutable
final class DataEc2TransitGatewayRouteTablePropagationsFilter {
  const DataEc2TransitGatewayRouteTablePropagationsFilter({
    required this.name,
    required this.values,
  });

  final TfArg<String> name;

  final TfArg<List<String>> values;

  @internal
  Map<String, Object?> encode() => {
    'name': name.toTfJson(),
    'values': values.toTfJson(),
  };
}

/// Factory wrapper for `aws_ec2_transit_gateway_route_table_propagations`.
final class DataAwsEc2TransitGatewayRouteTablePropagations extends Data {
  DataAwsEc2TransitGatewayRouteTablePropagations(
    super.localName, {
    TfArg<String>? region,
    required RefTo<AwsEc2TransitGatewayRouteTable> transitGatewayRouteTableId,
    List<DataEc2TransitGatewayRouteTablePropagationsFilter>? filter,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'region': ?region,
           'transit_gateway_route_table_id': transitGatewayRouteTableId
               .encodeAs('id'),
           if (filter != null)
             'filter': TfArg.literal([for (final e in filter) e.encode()]),
         },
       );

  static const String tfType =
      'aws_ec2_transit_gateway_route_table_propagations';

  @override
  Set<String> get sensitiveFields =>
      _awsEc2TransitGatewayRouteTablePropagationsSensitive;

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `ids` attribute.
  TfRef<List<String>> get ids => TfRef.attribute<List<String>>(this, 'ids');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `transit_gateway_route_table_id` attribute.
  TfRef<String> get transitGatewayRouteTableId =>
      TfRef.attribute<String>(this, 'transit_gateway_route_table_id');
}
