// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

/// Sensitive field paths for `aws_savingsplans_offerings`.
const Set<String> _awsSavingsplansOfferingsSensitive = <String>{};

/// Data Savingsplans Offerings enum for `currencies`.
extension type const DataSavingsplansOfferingsCurrencies._(TfArg<String> _)
    implements TfArg<String> {
  DataSavingsplansOfferingsCurrencies.variable(String name)
    : this._(TfArg.variable(name));
  DataSavingsplansOfferingsCurrencies.expression(String template)
    : this._(TfArg.expression(template));
  const DataSavingsplansOfferingsCurrencies.arg(TfArg<String> arg)
    : this._(arg);
  DataSavingsplansOfferingsCurrencies.allOf(TfArg<List<String>> whole)
    : this._(TfArgAll(whole));

  static const cny = DataSavingsplansOfferingsCurrencies._(TfArgLiteral('CNY'));
  static const usd = DataSavingsplansOfferingsCurrencies._(TfArgLiteral('USD'));
  static const eur = DataSavingsplansOfferingsCurrencies._(TfArgLiteral('EUR'));

  static const List<DataSavingsplansOfferingsCurrencies> values = [
    cny,
    usd,
    eur,
  ];
}

/// Data Savingsplans Offerings Payment enum for `payment_options`.
extension type const DataSavingsplansOfferingsPaymentOptions._(TfArg<String> _)
    implements TfArg<String> {
  DataSavingsplansOfferingsPaymentOptions.variable(String name)
    : this._(TfArg.variable(name));
  DataSavingsplansOfferingsPaymentOptions.expression(String template)
    : this._(TfArg.expression(template));
  const DataSavingsplansOfferingsPaymentOptions.arg(TfArg<String> arg)
    : this._(arg);
  DataSavingsplansOfferingsPaymentOptions.allOf(TfArg<List<String>> whole)
    : this._(TfArgAll(whole));

  static const allUpfront = DataSavingsplansOfferingsPaymentOptions._(
    TfArgLiteral('All Upfront'),
  );
  static const partialUpfront = DataSavingsplansOfferingsPaymentOptions._(
    TfArgLiteral('Partial Upfront'),
  );
  static const noUpfront = DataSavingsplansOfferingsPaymentOptions._(
    TfArgLiteral('No Upfront'),
  );

  static const List<DataSavingsplansOfferingsPaymentOptions> values = [
    allUpfront,
    partialUpfront,
    noUpfront,
  ];
}

/// Data Savingsplans Offerings Plan enum for `plan_types`.
extension type const DataSavingsplansOfferingsPlanTypes._(TfArg<String> _)
    implements TfArg<String> {
  DataSavingsplansOfferingsPlanTypes.variable(String name)
    : this._(TfArg.variable(name));
  DataSavingsplansOfferingsPlanTypes.expression(String template)
    : this._(TfArg.expression(template));
  const DataSavingsplansOfferingsPlanTypes.arg(TfArg<String> arg) : this._(arg);
  DataSavingsplansOfferingsPlanTypes.allOf(TfArg<List<String>> whole)
    : this._(TfArgAll(whole));

  static const compute = DataSavingsplansOfferingsPlanTypes._(
    TfArgLiteral('Compute'),
  );
  static const ec2instance = DataSavingsplansOfferingsPlanTypes._(
    TfArgLiteral('EC2Instance'),
  );
  static const sageMaker = DataSavingsplansOfferingsPlanTypes._(
    TfArgLiteral('SageMaker'),
  );
  static const database = DataSavingsplansOfferingsPlanTypes._(
    TfArgLiteral('Database'),
  );

  static const List<DataSavingsplansOfferingsPlanTypes> values = [
    compute,
    ec2instance,
    sageMaker,
    database,
  ];
}

/// Data Savingsplans Offerings Product enum for `product_type`.
extension type const DataSavingsplansOfferingsProductType._(TfArg<String> _)
    implements TfArg<String> {
  DataSavingsplansOfferingsProductType.variable(String name)
    : this._(TfArg.variable(name));
  DataSavingsplansOfferingsProductType.expression(String template)
    : this._(TfArg.expression(template));
  const DataSavingsplansOfferingsProductType.arg(TfArg<String> arg)
    : this._(arg);

  static const ec2 = DataSavingsplansOfferingsProductType._(
    TfArgLiteral('EC2'),
  );
  static const fargate = DataSavingsplansOfferingsProductType._(
    TfArgLiteral('Fargate'),
  );
  static const lambda = DataSavingsplansOfferingsProductType._(
    TfArgLiteral('Lambda'),
  );
  static const sageMaker = DataSavingsplansOfferingsProductType._(
    TfArgLiteral('SageMaker'),
  );
  static const rds = DataSavingsplansOfferingsProductType._(
    TfArgLiteral('RDS'),
  );
  static const dsql = DataSavingsplansOfferingsProductType._(
    TfArgLiteral('DSQL'),
  );
  static const dynamoDb = DataSavingsplansOfferingsProductType._(
    TfArgLiteral('DynamoDB'),
  );
  static const elastiCache = DataSavingsplansOfferingsProductType._(
    TfArgLiteral('ElastiCache'),
  );
  static const docDb = DataSavingsplansOfferingsProductType._(
    TfArgLiteral('DocDB'),
  );
  static const neptune = DataSavingsplansOfferingsProductType._(
    TfArgLiteral('Neptune'),
  );
  static const timestream = DataSavingsplansOfferingsProductType._(
    TfArgLiteral('Timestream'),
  );
  static const keyspaces = DataSavingsplansOfferingsProductType._(
    TfArgLiteral('Keyspaces'),
  );
  static const dms = DataSavingsplansOfferingsProductType._(
    TfArgLiteral('DMS'),
  );
  static const openSearch = DataSavingsplansOfferingsProductType._(
    TfArgLiteral('OpenSearch'),
  );

  static const List<DataSavingsplansOfferingsProductType> values = [
    ec2,
    fargate,
    lambda,
    sageMaker,
    rds,
    dsql,
    dynamoDb,
    elastiCache,
    docDb,
    neptune,
    timestream,
    keyspaces,
    dms,
    openSearch,
  ];
}

/// Typed helper for the `filter` block of
/// `aws_savingsplans_offerings` (derived from provider schema).
@immutable
final class DataSavingsplansOfferingsFilter {
  const DataSavingsplansOfferingsFilter({
    required this.name,
    required this.values,
  });

  final DataSavingsplansOfferingsName name;

  final TfArg<List<String>> values;

  @internal
  Map<String, Object?> encode() => {
    'name': name.toTfJson(),
    'values': values.toTfJson(),
  };
}

/// `name` — derived from the provider schema description.
extension type const DataSavingsplansOfferingsName._(TfArg<String> _)
    implements TfArg<String> {
  DataSavingsplansOfferingsName.variable(String name)
    : this._(TfArg.variable(name));
  DataSavingsplansOfferingsName.expression(String template)
    : this._(TfArg.expression(template));
  const DataSavingsplansOfferingsName.arg(TfArg<String> arg) : this._(arg);

  static const region = DataSavingsplansOfferingsName._(TfArgLiteral('region'));
  static const instanceFamily = DataSavingsplansOfferingsName._(
    TfArgLiteral('instanceFamily'),
  );

  static const List<DataSavingsplansOfferingsName> values = [
    region,
    instanceFamily,
  ];
}

/// Factory wrapper for `aws_savingsplans_offerings`.
final class DataAwsSavingsplansOfferings extends Data {
  DataAwsSavingsplansOfferings(
    super.localName, {
    List<DataSavingsplansOfferingsCurrencies>? currencies,
    TfArg<List<String>>? descriptions,
    TfArg<List<num>>? durations,
    TfArg<List<String>>? offeringIds,
    TfArg<List<String>>? operations,
    List<DataSavingsplansOfferingsPaymentOptions>? paymentOptions,
    List<DataSavingsplansOfferingsPlanTypes>? planTypes,
    DataSavingsplansOfferingsProductType? productType,
    TfArg<List<String>>? serviceCodes,
    TfArg<List<String>>? usageTypes,
    List<DataSavingsplansOfferingsFilter>? filter,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'currencies': ?currencies?.encode(),
           'descriptions': ?descriptions,
           'durations': ?durations,
           'offering_ids': ?offeringIds,
           'operations': ?operations,
           'payment_options': ?paymentOptions?.encode(),
           'plan_types': ?planTypes?.encode(),
           'product_type': ?productType,
           'service_codes': ?serviceCodes,
           'usage_types': ?usageTypes,
           if (filter != null)
             'filter': TfArg.literal([for (final e in filter) e.encode()]),
         },
       );

  static const String tfType = 'aws_savingsplans_offerings';

  @override
  Set<String> get sensitiveFields => _awsSavingsplansOfferingsSensitive;

  /// Reference to `offerings` attribute.
  TfRef<List<Map<String, Object?>>> get offerings =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'offerings');

  /// Reference to `currencies` attribute.
  TfRef<List<String>> get currencies =>
      TfRef.attribute<List<String>>(this, 'currencies');

  /// Reference to `descriptions` attribute.
  TfRef<List<String>> get descriptions =>
      TfRef.attribute<List<String>>(this, 'descriptions');

  /// Reference to `durations` attribute.
  TfRef<List<num>> get durations =>
      TfRef.attribute<List<num>>(this, 'durations');

  /// Reference to `offering_ids` attribute.
  TfRef<List<String>> get offeringIds =>
      TfRef.attribute<List<String>>(this, 'offering_ids');

  /// Reference to `operations` attribute.
  TfRef<List<String>> get operations =>
      TfRef.attribute<List<String>>(this, 'operations');

  /// Reference to `payment_options` attribute.
  TfRef<List<String>> get paymentOptions =>
      TfRef.attribute<List<String>>(this, 'payment_options');

  /// Reference to `plan_types` attribute.
  TfRef<List<String>> get planTypes =>
      TfRef.attribute<List<String>>(this, 'plan_types');

  /// Reference to `product_type` attribute.
  TfRef<String> get productType =>
      TfRef.attribute<String>(this, 'product_type');

  /// Reference to `service_codes` attribute.
  TfRef<List<String>> get serviceCodes =>
      TfRef.attribute<List<String>>(this, 'service_codes');

  /// Reference to `usage_types` attribute.
  TfRef<List<String>> get usageTypes =>
      TfRef.attribute<List<String>>(this, 'usage_types');
}
