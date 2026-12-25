// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../bigquery/google_bigquery_connection.dart'
    show GoogleBigqueryConnection;
import '../bigquery/google_bigquery_connection_iam_policy.dart';

/// Sensitive field paths for `google_bigquery_connection_iam_policy`.
const Set<String> _googleBigqueryConnectionIamPolicySensitive = <String>{};

/// Factory wrapper for `google_bigquery_connection_iam_policy`.
///
/// Read-only data source on the apply-excluded leftover path
/// (synth + `terraform validate` only). Do not apply.
final class DataGoogleBigqueryConnectionIamPolicy extends Data {
  DataGoogleBigqueryConnectionIamPolicy(
    super.localName, {
    required RefTo<GoogleBigqueryConnection> connectionId,
    TfArg<String>? location,
    TfArg<String>? project,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'connection_id': connectionId.encodeAs('connection_id'),
           'location': ?location,
           'project': ?project,
         },
       );

  static const String tfType = 'google_bigquery_connection_iam_policy';

  @override
  Set<String> get sensitiveFields =>
      _googleBigqueryConnectionIamPolicySensitive;

  /// A reference to the `google_bigquery_connection_iam_policy` this data source reads, for
  /// arguments typed `RefTo<GoogleBigqueryConnectionIamPolicy>`.
  RefTo<GoogleBigqueryConnectionIamPolicy> get ref =>
      refAs<GoogleBigqueryConnectionIamPolicy>();

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `etag` attribute.
  TfRef<String> get etag => TfRef.attribute<String>(this, 'etag');

  /// Reference to `policy_data` attribute.
  TfRef<String> get policyData => TfRef.attribute<String>(this, 'policy_data');

  /// Reference to `connection_id` attribute.
  TfRef<String> get connectionId =>
      TfRef.attribute<String>(this, 'connection_id');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');
}
