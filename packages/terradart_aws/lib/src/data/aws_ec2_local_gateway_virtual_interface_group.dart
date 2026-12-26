// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../ec2/aws_ec2_local_gateway_route_table.dart'
    show AwsEc2LocalGatewayRouteTable;

/// Sensitive field paths for `aws_ec2_local_gateway_virtual_interface_group`.
const Set<String> _awsEc2LocalGatewayVirtualInterfaceGroupSensitive =
    <String>{};

/// Typed helper for the `filter` block of
/// `aws_ec2_local_gateway_virtual_interface_group` (derived from provider schema).
@immutable
final class DataEc2LocalGatewayVirtualInterfaceGroupFilter {
  const DataEc2LocalGatewayVirtualInterfaceGroupFilter({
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

/// Factory wrapper for `aws_ec2_local_gateway_virtual_interface_group`.
final class DataAwsEc2LocalGatewayVirtualInterfaceGroup extends Data {
  DataAwsEc2LocalGatewayVirtualInterfaceGroup(
    super.localName, {
    RefTo<AwsEc2LocalGatewayRouteTable>? localGatewayId,
    TfArg<String>? region,
    TfArg<Map<String, String>>? tags,
    List<DataEc2LocalGatewayVirtualInterfaceGroupFilter>? filter,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'local_gateway_id': ?localGatewayId?.encodeAs('local_gateway_id'),
           'region': ?region,
           'tags': ?tags,
           if (filter != null)
             'filter': TfArg.literal([for (final e in filter) e.encode()]),
         },
       );

  static const String tfType = 'aws_ec2_local_gateway_virtual_interface_group';

  @override
  Set<String> get sensitiveFields =>
      _awsEc2LocalGatewayVirtualInterfaceGroupSensitive;

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `local_gateway_virtual_interface_ids` attribute.
  TfRef<List<String>> get localGatewayVirtualInterfaceIds =>
      TfRef.attribute<List<String>>(
        this,
        'local_gateway_virtual_interface_ids',
      );

  /// Reference to `local_gateway_id` attribute.
  TfRef<String> get localGatewayId =>
      TfRef.attribute<String>(this, 'local_gateway_id');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');
}
