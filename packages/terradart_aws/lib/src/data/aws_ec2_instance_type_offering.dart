// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

/// Sensitive field paths for `aws_ec2_instance_type_offering`.
const Set<String> _awsEc2InstanceTypeOfferingSensitive = <String>{};

/// Data Ec2 Instance Type Offering Location enum for `location_type`.
extension type const DataEc2InstanceTypeOfferingLocationType._(TfArg<String> _)
    implements TfArg<String> {
  DataEc2InstanceTypeOfferingLocationType.variable(String name)
    : this._(TfArg.variable(name));
  DataEc2InstanceTypeOfferingLocationType.expression(String template)
    : this._(TfArg.expression(template));
  const DataEc2InstanceTypeOfferingLocationType.arg(TfArg<String> arg)
    : this._(arg);

  static const region = DataEc2InstanceTypeOfferingLocationType._(
    TfArgLiteral('region'),
  );
  static const availabilityZone = DataEc2InstanceTypeOfferingLocationType._(
    TfArgLiteral('availability-zone'),
  );
  static const availabilityZoneId = DataEc2InstanceTypeOfferingLocationType._(
    TfArgLiteral('availability-zone-id'),
  );
  static const outpost = DataEc2InstanceTypeOfferingLocationType._(
    TfArgLiteral('outpost'),
  );

  static const List<DataEc2InstanceTypeOfferingLocationType> values = [
    region,
    availabilityZone,
    availabilityZoneId,
    outpost,
  ];
}

/// Typed helper for the `filter` block of
/// `aws_ec2_instance_type_offering` (derived from provider schema).
@immutable
final class DataEc2InstanceTypeOfferingFilter {
  const DataEc2InstanceTypeOfferingFilter({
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

/// Factory wrapper for `aws_ec2_instance_type_offering`.
final class DataAwsEc2InstanceTypeOffering extends Data {
  DataAwsEc2InstanceTypeOffering(
    super.localName, {
    DataEc2InstanceTypeOfferingLocationType? locationType,
    TfArg<List<String>>? preferredInstanceTypes,
    TfArg<String>? region,
    List<DataEc2InstanceTypeOfferingFilter>? filter,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'location_type': ?locationType,
           'preferred_instance_types': ?preferredInstanceTypes,
           'region': ?region,
           if (filter != null)
             'filter': TfArg.literal([for (final e in filter) e.encode()]),
         },
       );

  static const String tfType = 'aws_ec2_instance_type_offering';

  @override
  Set<String> get sensitiveFields => _awsEc2InstanceTypeOfferingSensitive;

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `instance_type` attribute.
  TfRef<String> get instanceType =>
      TfRef.attribute<String>(this, 'instance_type');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `location_type` attribute.
  TfRef<String> get locationType =>
      TfRef.attribute<String>(this, 'location_type');

  /// Reference to `preferred_instance_types` attribute.
  TfRef<List<String>> get preferredInstanceTypes =>
      TfRef.attribute<List<String>>(this, 'preferred_instance_types');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
