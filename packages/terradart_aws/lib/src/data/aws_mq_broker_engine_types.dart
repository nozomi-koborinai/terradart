// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

/// Sensitive field paths for `aws_mq_broker_engine_types`.
const Set<String> _awsMqBrokerEngineTypesSensitive = <String>{};

/// Data Mq Broker Engine Types Engine enum for `engine_type`.
extension type const DataMqBrokerEngineTypesEngineType._(TfArg<String> _)
    implements TfArg<String> {
  DataMqBrokerEngineTypesEngineType.variable(String name)
    : this._(TfArg.variable(name));
  DataMqBrokerEngineTypesEngineType.expression(String template)
    : this._(TfArg.expression(template));
  const DataMqBrokerEngineTypesEngineType.arg(TfArg<String> arg) : this._(arg);

  static const activemq = DataMqBrokerEngineTypesEngineType._(
    TfArgLiteral('ACTIVEMQ'),
  );
  static const rabbitmq = DataMqBrokerEngineTypesEngineType._(
    TfArgLiteral('RABBITMQ'),
  );

  static const List<DataMqBrokerEngineTypesEngineType> values = [
    activemq,
    rabbitmq,
  ];
}

/// Factory wrapper for `aws_mq_broker_engine_types`.
final class DataAwsMqBrokerEngineTypes extends Data {
  DataAwsMqBrokerEngineTypes(
    super.localName, {
    DataMqBrokerEngineTypesEngineType? engineType,
    TfArg<String>? region,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {'engine_type': ?engineType, 'region': ?region},
       );

  static const String tfType = 'aws_mq_broker_engine_types';

  @override
  Set<String> get sensitiveFields => _awsMqBrokerEngineTypesSensitive;

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `broker_engine_types` attribute.
  TfRef<List<Map<String, Object?>>> get brokerEngineTypes =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'broker_engine_types');

  /// Reference to `engine_type` attribute.
  TfRef<String> get engineType => TfRef.attribute<String>(this, 'engine_type');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
