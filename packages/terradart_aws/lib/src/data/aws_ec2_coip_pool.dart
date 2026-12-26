// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../ec2/aws_ec2_local_gateway_route_table.dart'
    show AwsEc2LocalGatewayRouteTable;

/// Sensitive field paths for `aws_ec2_coip_pool`.
const Set<String> _awsEc2CoipPoolSensitive = <String>{};

/// Typed helper for the `filter` block of
/// `aws_ec2_coip_pool` (derived from provider schema).
@immutable
final class DataEc2CoipPoolFilter {
  const DataEc2CoipPoolFilter({required this.name, required this.values});

  final TfArg<String> name;

  final TfArg<List<String>> values;

  @internal
  Map<String, Object?> encode() => {
    'name': name.toTfJson(),
    'values': values.toTfJson(),
  };
}

/// Factory wrapper for `aws_ec2_coip_pool`.
final class DataAwsEc2CoipPool extends Data {
  DataAwsEc2CoipPool(
    super.localName, {
    RefTo<AwsEc2LocalGatewayRouteTable>? localGatewayRouteTableId,
    TfArg<String>? poolId,
    TfArg<String>? region,
    TfArg<Map<String, String>>? tags,
    List<DataEc2CoipPoolFilter>? filter,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'local_gateway_route_table_id': ?localGatewayRouteTableId?.encodeAs(
             'local_gateway_route_table_id',
           ),
           'pool_id': ?poolId,
           'region': ?region,
           'tags': ?tags,
           if (filter != null)
             'filter': TfArg.literal([for (final e in filter) e.encode()]),
         },
       );

  static const String tfType = 'aws_ec2_coip_pool';

  @override
  Set<String> get sensitiveFields => _awsEc2CoipPoolSensitive;

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `pool_cidrs` attribute.
  TfRef<List<String>> get poolCidrs =>
      TfRef.attribute<List<String>>(this, 'pool_cidrs');

  /// Reference to `local_gateway_route_table_id` attribute.
  TfRef<String> get localGatewayRouteTableId =>
      TfRef.attribute<String>(this, 'local_gateway_route_table_id');

  /// Reference to `pool_id` attribute.
  TfRef<String> get poolId => TfRef.attribute<String>(this, 'pool_id');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');
}
