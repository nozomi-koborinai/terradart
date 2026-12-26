// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../ec2/aws_vpc_ipam.dart' show AwsVpcIpam;

/// Sensitive field paths for `aws_vpc_ipams`.
const Set<String> _awsVpcIpamsSensitive = <String>{};

/// Typed helper for the `filter` block of
/// `aws_vpc_ipams` (derived from provider schema).
@immutable
final class DataVpcIpamsFilter {
  const DataVpcIpamsFilter({required this.name, required this.values});

  final TfArg<String> name;

  final TfArg<List<String>> values;

  @internal
  Map<String, Object?> encode() => {
    'name': name.toTfJson(),
    'values': values.toTfJson(),
  };
}

/// Factory wrapper for `aws_vpc_ipams`.
final class DataAwsVpcIpams extends Data {
  DataAwsVpcIpams(
    super.localName, {
    TfArg<List<RefTo<AwsVpcIpam>>>? ipamIds,
    TfArg<String>? region,
    List<DataVpcIpamsFilter>? filter,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'ipam_ids': ?ipamIds?.encodeAs('id'),
           'region': ?region,
           if (filter != null)
             'filter': TfArg.literal([for (final e in filter) e.encode()]),
         },
       );

  static const String tfType = 'aws_vpc_ipams';

  @override
  Set<String> get sensitiveFields => _awsVpcIpamsSensitive;

  /// Reference to `ipams` attribute.
  TfRef<List<Map<String, Object?>>> get ipams =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'ipams');

  /// Reference to `ipam_ids` attribute.
  TfRef<List<String>> get ipamIds =>
      TfRef.attribute<List<String>>(this, 'ipam_ids');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
