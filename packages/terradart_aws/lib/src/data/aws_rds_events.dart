// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

/// Sensitive field paths for `aws_rds_events`.
const Set<String> _awsRdsEventsSensitive = <String>{};

/// Data Rds Events Source enum for `source_type`.
extension type const DataRdsEventsSourceType._(TfArg<String> _)
    implements TfArg<String> {
  DataRdsEventsSourceType.variable(String name) : this._(TfArg.variable(name));
  DataRdsEventsSourceType.expression(String template)
    : this._(TfArg.expression(template));
  const DataRdsEventsSourceType.arg(TfArg<String> arg) : this._(arg);

  static const dbInstance = DataRdsEventsSourceType._(
    TfArgLiteral('db-instance'),
  );
  static const dbParameterGroup = DataRdsEventsSourceType._(
    TfArgLiteral('db-parameter-group'),
  );
  static const dbSecurityGroup = DataRdsEventsSourceType._(
    TfArgLiteral('db-security-group'),
  );
  static const dbSnapshot = DataRdsEventsSourceType._(
    TfArgLiteral('db-snapshot'),
  );
  static const dbCluster = DataRdsEventsSourceType._(
    TfArgLiteral('db-cluster'),
  );
  static const dbClusterSnapshot = DataRdsEventsSourceType._(
    TfArgLiteral('db-cluster-snapshot'),
  );
  static const customEngineVersion = DataRdsEventsSourceType._(
    TfArgLiteral('custom-engine-version'),
  );
  static const dbProxy = DataRdsEventsSourceType._(TfArgLiteral('db-proxy'));
  static const blueGreenDeployment = DataRdsEventsSourceType._(
    TfArgLiteral('blue-green-deployment'),
  );
  static const dbShardGroup = DataRdsEventsSourceType._(
    TfArgLiteral('db-shard-group'),
  );
  static const zeroEtl = DataRdsEventsSourceType._(TfArgLiteral('zero-etl'));

  static const List<DataRdsEventsSourceType> values = [
    dbInstance,
    dbParameterGroup,
    dbSecurityGroup,
    dbSnapshot,
    dbCluster,
    dbClusterSnapshot,
    customEngineVersion,
    dbProxy,
    blueGreenDeployment,
    dbShardGroup,
    zeroEtl,
  ];
}

/// Factory wrapper for `aws_rds_events`.
final class DataAwsRdsEvents extends Data {
  DataAwsRdsEvents(
    super.localName, {
    TfArg<num>? duration,
    TfArg<String>? endTime,
    TfArg<List<String>>? eventCategories,
    TfArg<String>? region,
    TfArg<String>? sourceIdentifier,
    DataRdsEventsSourceType? sourceType,
    TfArg<String>? startTime,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'duration': ?duration,
           'end_time': ?endTime,
           'event_categories': ?eventCategories,
           'region': ?region,
           'source_identifier': ?sourceIdentifier,
           'source_type': ?sourceType,
           'start_time': ?startTime,
         },
       );

  static const String tfType = 'aws_rds_events';

  @override
  Set<String> get sensitiveFields => _awsRdsEventsSensitive;

  /// Reference to `events` attribute.
  TfRef<List<Map<String, Object?>>> get events =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'events');

  /// Reference to `duration` attribute.
  TfRef<num> get duration => TfRef.attribute<num>(this, 'duration');

  /// Reference to `end_time` attribute.
  TfRef<String> get endTime => TfRef.attribute<String>(this, 'end_time');

  /// Reference to `event_categories` attribute.
  TfRef<List<String>> get eventCategories =>
      TfRef.attribute<List<String>>(this, 'event_categories');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `source_identifier` attribute.
  TfRef<String> get sourceIdentifier =>
      TfRef.attribute<String>(this, 'source_identifier');

  /// Reference to `source_type` attribute.
  TfRef<String> get sourceType => TfRef.attribute<String>(this, 'source_type');

  /// Reference to `start_time` attribute.
  TfRef<String> get startTime => TfRef.attribute<String>(this, 'start_time');
}
