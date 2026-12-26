// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

/// Sensitive field paths for `aws_elasticache_service_updates`.
const Set<String> _awsElasticacheServiceUpdatesSensitive = <String>{};

/// Data Elasticache Service Updates enum for `status`.
extension type const DataElasticacheServiceUpdatesStatus._(TfArg<String> _)
    implements TfArg<String> {
  DataElasticacheServiceUpdatesStatus.variable(String name)
    : this._(TfArg.variable(name));
  DataElasticacheServiceUpdatesStatus.expression(String template)
    : this._(TfArg.expression(template));
  const DataElasticacheServiceUpdatesStatus.arg(TfArg<String> arg)
    : this._(arg);
  DataElasticacheServiceUpdatesStatus.allOf(TfArg<List<String>> whole)
    : this._(TfArgAll(whole));

  static const available = DataElasticacheServiceUpdatesStatus._(
    TfArgLiteral('available'),
  );
  static const cancelled = DataElasticacheServiceUpdatesStatus._(
    TfArgLiteral('cancelled'),
  );
  static const expired = DataElasticacheServiceUpdatesStatus._(
    TfArgLiteral('expired'),
  );

  static const List<DataElasticacheServiceUpdatesStatus> values = [
    available,
    cancelled,
    expired,
  ];
}

/// Factory wrapper for `aws_elasticache_service_updates`.
final class DataAwsElasticacheServiceUpdates extends Data {
  DataAwsElasticacheServiceUpdates(
    super.localName, {
    TfArg<String>? region,
    List<DataElasticacheServiceUpdatesStatus>? status,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {'region': ?region, 'status': ?status?.encode()},
       );

  static const String tfType = 'aws_elasticache_service_updates';

  @override
  Set<String> get sensitiveFields => _awsElasticacheServiceUpdatesSensitive;

  /// Reference to `service_updates` attribute.
  TfRef<List<Map<String, Object?>>> get serviceUpdates =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'service_updates');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `status` attribute.
  TfRef<List<String>> get status =>
      TfRef.attribute<List<String>>(this, 'status');
}
