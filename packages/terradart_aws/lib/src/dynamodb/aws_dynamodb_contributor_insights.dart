// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../dynamodb/aws_dynamodb_table.dart' show AwsDynamodbTable;

/// Sensitive field paths for `aws_dynamodb_contributor_insights`.
const Set<String> _awsDynamodbContributorInsightsSensitive = <String>{};

/// Dynamodb Contributor Insights enum for `mode`.
extension type const DynamodbContributorInsightsMode._(TfArg<String> _)
    implements TfArg<String> {
  DynamodbContributorInsightsMode.variable(String name)
    : this._(TfArg.variable(name));
  DynamodbContributorInsightsMode.expression(String template)
    : this._(TfArg.expression(template));
  const DynamodbContributorInsightsMode.arg(TfArg<String> arg) : this._(arg);

  static const accessedAndThrottledKeys = DynamodbContributorInsightsMode._(
    TfArgLiteral('ACCESSED_AND_THROTTLED_KEYS'),
  );
  static const throttledKeys = DynamodbContributorInsightsMode._(
    TfArgLiteral('THROTTLED_KEYS'),
  );

  static const List<DynamodbContributorInsightsMode> values = [
    accessedAndThrottledKeys,
    throttledKeys,
  ];
}

/// Factory wrapper for `aws_dynamodb_contributor_insights`.
final class AwsDynamodbContributorInsights extends Resource {
  AwsDynamodbContributorInsights(
    super.localName, {
    TfArg<String>? indexName,
    DynamodbContributorInsightsMode? mode,
    TfArg<String>? region,
    required RefTo<AwsDynamodbTable> tableName,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'index_name': ?indexName,
           'mode': ?mode,
           'region': ?region,
           'table_name': tableName.encodeAs('name'),
         },
       );

  static const String tfType = 'aws_dynamodb_contributor_insights';

  @override
  Set<String> get sensitiveFields => _awsDynamodbContributorInsightsSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsDynamodbContributorInsights>`.
  RefTo<AwsDynamodbContributorInsights> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `index_name` attribute.
  TfRef<String> get indexName => TfRef.attribute<String>(this, 'index_name');

  /// Reference to `mode` attribute.
  TfRef<String> get mode => TfRef.attribute<String>(this, 'mode');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `table_name` attribute.
  TfRef<String> get tableName => TfRef.attribute<String>(this, 'table_name');
}
