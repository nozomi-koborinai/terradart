// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

/// Sensitive field paths for `aws_mq_broker_instance_type_offerings`.
const Set<String> _awsMqBrokerInstanceTypeOfferingsSensitive = <String>{};

/// Data Mq Broker Instance Type Offerings Engine enum for `engine_type`.
extension type const DataMqBrokerInstanceTypeOfferingsEngineType._(
  TfArg<String> _
)
    implements TfArg<String> {
  DataMqBrokerInstanceTypeOfferingsEngineType.variable(String name)
    : this._(TfArg.variable(name));
  DataMqBrokerInstanceTypeOfferingsEngineType.expression(String template)
    : this._(TfArg.expression(template));
  const DataMqBrokerInstanceTypeOfferingsEngineType.arg(TfArg<String> arg)
    : this._(arg);

  static const activemq = DataMqBrokerInstanceTypeOfferingsEngineType._(
    TfArgLiteral('ACTIVEMQ'),
  );
  static const rabbitmq = DataMqBrokerInstanceTypeOfferingsEngineType._(
    TfArgLiteral('RABBITMQ'),
  );

  static const List<DataMqBrokerInstanceTypeOfferingsEngineType> values = [
    activemq,
    rabbitmq,
  ];
}

/// Data Mq Broker Instance Type Offerings Storage enum for `storage_type`.
extension type const DataMqBrokerInstanceTypeOfferingsStorageType._(
  TfArg<String> _
)
    implements TfArg<String> {
  DataMqBrokerInstanceTypeOfferingsStorageType.variable(String name)
    : this._(TfArg.variable(name));
  DataMqBrokerInstanceTypeOfferingsStorageType.expression(String template)
    : this._(TfArg.expression(template));
  const DataMqBrokerInstanceTypeOfferingsStorageType.arg(TfArg<String> arg)
    : this._(arg);

  static const ebs = DataMqBrokerInstanceTypeOfferingsStorageType._(
    TfArgLiteral('EBS'),
  );
  static const efs = DataMqBrokerInstanceTypeOfferingsStorageType._(
    TfArgLiteral('EFS'),
  );

  static const List<DataMqBrokerInstanceTypeOfferingsStorageType> values = [
    ebs,
    efs,
  ];
}

/// Factory wrapper for `aws_mq_broker_instance_type_offerings`.
final class DataAwsMqBrokerInstanceTypeOfferings extends Data {
  DataAwsMqBrokerInstanceTypeOfferings(
    super.localName, {
    DataMqBrokerInstanceTypeOfferingsEngineType? engineType,
    TfArg<String>? hostInstanceType,
    TfArg<String>? region,
    DataMqBrokerInstanceTypeOfferingsStorageType? storageType,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'engine_type': ?engineType,
           'host_instance_type': ?hostInstanceType,
           'region': ?region,
           'storage_type': ?storageType,
         },
       );

  static const String tfType = 'aws_mq_broker_instance_type_offerings';

  @override
  Set<String> get sensitiveFields => _awsMqBrokerInstanceTypeOfferingsSensitive;

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `broker_instance_options` attribute.
  TfRef<List<Map<String, Object?>>> get brokerInstanceOptions =>
      TfRef.attribute<List<Map<String, Object?>>>(
        this,
        'broker_instance_options',
      );

  /// Reference to `engine_type` attribute.
  TfRef<String> get engineType => TfRef.attribute<String>(this, 'engine_type');

  /// Reference to `host_instance_type` attribute.
  TfRef<String> get hostInstanceType =>
      TfRef.attribute<String>(this, 'host_instance_type');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `storage_type` attribute.
  TfRef<String> get storageType =>
      TfRef.attribute<String>(this, 'storage_type');
}
