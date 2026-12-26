// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../bigquery/google_bigquery_analytics_hub_data_exchange.dart'
    show GoogleBigqueryAnalyticsHubDataExchange;
import '../bigquery/google_bigquery_analytics_hub_data_exchange_iam_policy.dart';

/// Sensitive field paths for `google_bigquery_analytics_hub_data_exchange_iam_policy`.
const Set<String> _googleBigqueryAnalyticsHubDataExchangeIamPolicySensitive =
    <String>{};

/// Factory wrapper for `google_bigquery_analytics_hub_data_exchange_iam_policy`.
///
/// Read-only data source on the apply-excluded leftover path
/// (synth + `terraform validate` only). Do not apply.
final class DataGoogleBigqueryAnalyticsHubDataExchangeIamPolicy extends Data {
  DataGoogleBigqueryAnalyticsHubDataExchangeIamPolicy(
    super.localName, {
    required RefTo<GoogleBigqueryAnalyticsHubDataExchange> dataExchangeId,
    TfArg<String>? location,
    TfArg<String>? project,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'data_exchange_id': dataExchangeId.encodeAs('data_exchange_id'),
           'location': ?location,
           'project': ?project,
         },
       );

  static const String tfType =
      'google_bigquery_analytics_hub_data_exchange_iam_policy';

  @override
  Set<String> get sensitiveFields =>
      _googleBigqueryAnalyticsHubDataExchangeIamPolicySensitive;

  /// A reference to the `google_bigquery_analytics_hub_data_exchange_iam_policy` this data source reads, for
  /// arguments typed `RefTo<GoogleBigqueryAnalyticsHubDataExchangeIamPolicy>`.
  RefTo<GoogleBigqueryAnalyticsHubDataExchangeIamPolicy> get ref =>
      refAs<GoogleBigqueryAnalyticsHubDataExchangeIamPolicy>();

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `etag` attribute.
  TfRef<String> get etag => TfRef.attribute<String>(this, 'etag');

  /// Reference to `policy_data` attribute.
  TfRef<String> get policyData => TfRef.attribute<String>(this, 'policy_data');

  /// Reference to `data_exchange_id` attribute.
  TfRef<String> get dataExchangeId =>
      TfRef.attribute<String>(this, 'data_exchange_id');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');
}
