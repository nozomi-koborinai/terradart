// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

/// Sensitive field paths for `aws_db_event_categories`.
const Set<String> _awsDbEventCategoriesSensitive = <String>{};

/// Data Db Event Categories Source enum for `source_type`.
extension type const DataDbEventCategoriesSourceType._(TfArg<String> _)
    implements TfArg<String> {
  DataDbEventCategoriesSourceType.variable(String name)
    : this._(TfArg.variable(name));
  DataDbEventCategoriesSourceType.expression(String template)
    : this._(TfArg.expression(template));
  const DataDbEventCategoriesSourceType.arg(TfArg<String> arg) : this._(arg);

  static const dbInstance = DataDbEventCategoriesSourceType._(
    TfArgLiteral('db-instance'),
  );
  static const dbParameterGroup = DataDbEventCategoriesSourceType._(
    TfArgLiteral('db-parameter-group'),
  );
  static const dbSecurityGroup = DataDbEventCategoriesSourceType._(
    TfArgLiteral('db-security-group'),
  );
  static const dbSnapshot = DataDbEventCategoriesSourceType._(
    TfArgLiteral('db-snapshot'),
  );
  static const dbCluster = DataDbEventCategoriesSourceType._(
    TfArgLiteral('db-cluster'),
  );
  static const dbClusterSnapshot = DataDbEventCategoriesSourceType._(
    TfArgLiteral('db-cluster-snapshot'),
  );
  static const customEngineVersion = DataDbEventCategoriesSourceType._(
    TfArgLiteral('custom-engine-version'),
  );
  static const dbProxy = DataDbEventCategoriesSourceType._(
    TfArgLiteral('db-proxy'),
  );
  static const blueGreenDeployment = DataDbEventCategoriesSourceType._(
    TfArgLiteral('blue-green-deployment'),
  );
  static const dbShardGroup = DataDbEventCategoriesSourceType._(
    TfArgLiteral('db-shard-group'),
  );
  static const zeroEtl = DataDbEventCategoriesSourceType._(
    TfArgLiteral('zero-etl'),
  );

  static const List<DataDbEventCategoriesSourceType> values = [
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

/// Factory wrapper for `aws_db_event_categories`.
final class DataAwsDbEventCategories extends Data {
  DataAwsDbEventCategories(
    super.localName, {
    TfArg<String>? region,
    DataDbEventCategoriesSourceType? sourceType,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {'region': ?region, 'source_type': ?sourceType},
       );

  static const String tfType = 'aws_db_event_categories';

  @override
  Set<String> get sensitiveFields => _awsDbEventCategoriesSensitive;

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `event_categories` attribute.
  TfRef<List<String>> get eventCategories =>
      TfRef.attribute<List<String>>(this, 'event_categories');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `source_type` attribute.
  TfRef<String> get sourceType => TfRef.attribute<String>(this, 'source_type');
}
