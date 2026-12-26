// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

/// Sensitive field paths for `aws_elasticache_reserved_cache_node_offering`.
const Set<String> _awsElasticacheReservedCacheNodeOfferingSensitive =
    <String>{};

/// Data Elasticache Reserved Cache Node Offering enum for `duration`.
extension type const DataElasticacheReservedCacheNodeOfferingDuration._(
  TfArg<String> _
)
    implements TfArg<String> {
  DataElasticacheReservedCacheNodeOfferingDuration.variable(String name)
    : this._(TfArg.variable(name));
  DataElasticacheReservedCacheNodeOfferingDuration.expression(String template)
    : this._(TfArg.expression(template));
  const DataElasticacheReservedCacheNodeOfferingDuration.arg(TfArg<String> arg)
    : this._(arg);

  static const p1y = DataElasticacheReservedCacheNodeOfferingDuration._(
    TfArgLiteral('P1Y'),
  );
  static const p3y = DataElasticacheReservedCacheNodeOfferingDuration._(
    TfArgLiteral('P3Y'),
  );

  static const List<DataElasticacheReservedCacheNodeOfferingDuration> values = [
    p1y,
    p3y,
  ];
}

/// Data Elasticache Reserved Cache Node Offering enum for `offering_type`.
extension type const DataElasticacheReservedCacheNodeOfferingType._(
  TfArg<String> _
)
    implements TfArg<String> {
  DataElasticacheReservedCacheNodeOfferingType.variable(String name)
    : this._(TfArg.variable(name));
  DataElasticacheReservedCacheNodeOfferingType.expression(String template)
    : this._(TfArg.expression(template));
  const DataElasticacheReservedCacheNodeOfferingType.arg(TfArg<String> arg)
    : this._(arg);

  static const lightUtilization =
      DataElasticacheReservedCacheNodeOfferingType._(
        TfArgLiteral('Light Utilization'),
      );
  static const mediumUtilization =
      DataElasticacheReservedCacheNodeOfferingType._(
        TfArgLiteral('Medium Utilization'),
      );
  static const heavyUtilization =
      DataElasticacheReservedCacheNodeOfferingType._(
        TfArgLiteral('Heavy Utilization'),
      );
  static const partialUpfront = DataElasticacheReservedCacheNodeOfferingType._(
    TfArgLiteral('Partial Upfront'),
  );
  static const allUpfront = DataElasticacheReservedCacheNodeOfferingType._(
    TfArgLiteral('All Upfront'),
  );
  static const noUpfront = DataElasticacheReservedCacheNodeOfferingType._(
    TfArgLiteral('No Upfront'),
  );

  static const List<DataElasticacheReservedCacheNodeOfferingType> values = [
    lightUtilization,
    mediumUtilization,
    heavyUtilization,
    partialUpfront,
    allUpfront,
    noUpfront,
  ];
}

/// Data Elasticache Reserved Cache Node Offering Product enum for `product_description`.
extension type const DataElasticacheReservedCacheNodeOfferingProductDescription._(
  TfArg<String> _
)
    implements TfArg<String> {
  DataElasticacheReservedCacheNodeOfferingProductDescription.variable(
    String name,
  ) : this._(TfArg.variable(name));
  DataElasticacheReservedCacheNodeOfferingProductDescription.expression(
    String template,
  ) : this._(TfArg.expression(template));
  const DataElasticacheReservedCacheNodeOfferingProductDescription.arg(
    TfArg<String> arg,
  ) : this._(arg);

  static const memcached =
      DataElasticacheReservedCacheNodeOfferingProductDescription._(
        TfArgLiteral('memcached'),
      );
  static const redis =
      DataElasticacheReservedCacheNodeOfferingProductDescription._(
        TfArgLiteral('redis'),
      );
  static const valkey =
      DataElasticacheReservedCacheNodeOfferingProductDescription._(
        TfArgLiteral('valkey'),
      );

  static const List<DataElasticacheReservedCacheNodeOfferingProductDescription>
  values = [memcached, redis, valkey];
}

/// Factory wrapper for `aws_elasticache_reserved_cache_node_offering`.
final class DataAwsElasticacheReservedCacheNodeOffering extends Data {
  DataAwsElasticacheReservedCacheNodeOffering(
    super.localName, {
    required TfArg<String> cacheNodeType,
    required DataElasticacheReservedCacheNodeOfferingDuration duration,
    required DataElasticacheReservedCacheNodeOfferingType offeringType,
    required DataElasticacheReservedCacheNodeOfferingProductDescription
    productDescription,
    TfArg<String>? region,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'cache_node_type': cacheNodeType,
           'duration': duration,
           'offering_type': offeringType,
           'product_description': productDescription,
           'region': ?region,
         },
       );

  static const String tfType = 'aws_elasticache_reserved_cache_node_offering';

  @override
  Set<String> get sensitiveFields =>
      _awsElasticacheReservedCacheNodeOfferingSensitive;

  /// Reference to `fixed_price` attribute.
  TfRef<num> get fixedPrice => TfRef.attribute<num>(this, 'fixed_price');

  /// Reference to `offering_id` attribute.
  TfRef<String> get offeringId => TfRef.attribute<String>(this, 'offering_id');

  /// Reference to `cache_node_type` attribute.
  TfRef<String> get cacheNodeType =>
      TfRef.attribute<String>(this, 'cache_node_type');

  /// Reference to `duration` attribute.
  TfRef<String> get duration => TfRef.attribute<String>(this, 'duration');

  /// Reference to `offering_type` attribute.
  TfRef<String> get offeringType =>
      TfRef.attribute<String>(this, 'offering_type');

  /// Reference to `product_description` attribute.
  TfRef<String> get productDescription =>
      TfRef.attribute<String>(this, 'product_description');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
