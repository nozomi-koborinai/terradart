// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

/// Sensitive field paths for `aws_ec2_instance_type_offerings`.
const Set<String> _awsEc2InstanceTypeOfferingsSensitive = <String>{};

/// Data Ec2 Instance Type Offerings Location enum for `location_type`.
extension type const DataEc2InstanceTypeOfferingsLocationType._(TfArg<String> _)
    implements TfArg<String> {
  DataEc2InstanceTypeOfferingsLocationType.variable(String name)
    : this._(TfArg.variable(name));
  DataEc2InstanceTypeOfferingsLocationType.expression(String template)
    : this._(TfArg.expression(template));
  const DataEc2InstanceTypeOfferingsLocationType.arg(TfArg<String> arg)
    : this._(arg);

  static const region = DataEc2InstanceTypeOfferingsLocationType._(
    TfArgLiteral('region'),
  );
  static const availabilityZone = DataEc2InstanceTypeOfferingsLocationType._(
    TfArgLiteral('availability-zone'),
  );
  static const availabilityZoneId = DataEc2InstanceTypeOfferingsLocationType._(
    TfArgLiteral('availability-zone-id'),
  );
  static const outpost = DataEc2InstanceTypeOfferingsLocationType._(
    TfArgLiteral('outpost'),
  );

  static const List<DataEc2InstanceTypeOfferingsLocationType> values = [
    region,
    availabilityZone,
    availabilityZoneId,
    outpost,
  ];
}

/// Typed helper for the `filter` block of
/// `aws_ec2_instance_type_offerings` (derived from provider schema).
@immutable
final class DataEc2InstanceTypeOfferingsFilter {
  const DataEc2InstanceTypeOfferingsFilter({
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

/// Factory wrapper for `aws_ec2_instance_type_offerings`.
final class DataAwsEc2InstanceTypeOfferings extends Data {
  DataAwsEc2InstanceTypeOfferings(
    super.localName, {
    DataEc2InstanceTypeOfferingsLocationType? locationType,
    TfArg<String>? region,
    List<DataEc2InstanceTypeOfferingsFilter>? filter,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'location_type': ?locationType,
           'region': ?region,
           if (filter != null)
             'filter': TfArg.literal([for (final e in filter) e.encode()]),
         },
       );

  static const String tfType = 'aws_ec2_instance_type_offerings';

  @override
  Set<String> get sensitiveFields => _awsEc2InstanceTypeOfferingsSensitive;

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `instance_types` attribute.
  TfRef<List<String>> get instanceTypes =>
      TfRef.attribute<List<String>>(this, 'instance_types');

  /// Reference to `location_types` attribute.
  TfRef<List<String>> get locationTypes =>
      TfRef.attribute<List<String>>(this, 'location_types');

  /// Reference to `locations` attribute.
  TfRef<List<String>> get locations =>
      TfRef.attribute<List<String>>(this, 'locations');

  /// Reference to `location_type` attribute.
  TfRef<String> get locationType =>
      TfRef.attribute<String>(this, 'location_type');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
