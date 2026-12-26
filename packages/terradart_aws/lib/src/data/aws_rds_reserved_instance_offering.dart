// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

/// Sensitive field paths for `aws_rds_reserved_instance_offering`.
const Set<String> _awsRdsReservedInstanceOfferingSensitive = <String>{};

/// Data Rds Reserved Instance Offering enum for `offering_type`.
extension type const DataRdsReservedInstanceOfferingType._(TfArg<String> _)
    implements TfArg<String> {
  DataRdsReservedInstanceOfferingType.variable(String name)
    : this._(TfArg.variable(name));
  DataRdsReservedInstanceOfferingType.expression(String template)
    : this._(TfArg.expression(template));
  const DataRdsReservedInstanceOfferingType.arg(TfArg<String> arg)
    : this._(arg);

  static const partialUpfront = DataRdsReservedInstanceOfferingType._(
    TfArgLiteral('Partial Upfront'),
  );
  static const allUpfront = DataRdsReservedInstanceOfferingType._(
    TfArgLiteral('All Upfront'),
  );
  static const noUpfront = DataRdsReservedInstanceOfferingType._(
    TfArgLiteral('No Upfront'),
  );

  static const List<DataRdsReservedInstanceOfferingType> values = [
    partialUpfront,
    allUpfront,
    noUpfront,
  ];
}

/// Factory wrapper for `aws_rds_reserved_instance_offering`.
final class DataAwsRdsReservedInstanceOffering extends Data {
  DataAwsRdsReservedInstanceOffering(
    super.localName, {
    required TfArg<String> dbInstanceClass,
    required TfArg<num> duration,
    required TfArg<bool> multiAz,
    required DataRdsReservedInstanceOfferingType offeringType,
    required TfArg<String> productDescription,
    TfArg<String>? region,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'db_instance_class': dbInstanceClass,
           'duration': duration,
           'multi_az': multiAz,
           'offering_type': offeringType,
           'product_description': productDescription,
           'region': ?region,
         },
       );

  static const String tfType = 'aws_rds_reserved_instance_offering';

  @override
  Set<String> get sensitiveFields => _awsRdsReservedInstanceOfferingSensitive;

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `currency_code` attribute.
  TfRef<String> get currencyCode =>
      TfRef.attribute<String>(this, 'currency_code');

  /// Reference to `fixed_price` attribute.
  TfRef<num> get fixedPrice => TfRef.attribute<num>(this, 'fixed_price');

  /// Reference to `offering_id` attribute.
  TfRef<String> get offeringId => TfRef.attribute<String>(this, 'offering_id');

  /// Reference to `db_instance_class` attribute.
  TfRef<String> get dbInstanceClass =>
      TfRef.attribute<String>(this, 'db_instance_class');

  /// Reference to `duration` attribute.
  TfRef<num> get duration => TfRef.attribute<num>(this, 'duration');

  /// Reference to `multi_az` attribute.
  TfRef<bool> get multiAz => TfRef.attribute<bool>(this, 'multi_az');

  /// Reference to `offering_type` attribute.
  TfRef<String> get offeringType =>
      TfRef.attribute<String>(this, 'offering_type');

  /// Reference to `product_description` attribute.
  TfRef<String> get productDescription =>
      TfRef.attribute<String>(this, 'product_description');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
