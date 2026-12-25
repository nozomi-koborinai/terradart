// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../dataproc/google_dataproc_metastore_service.dart'
    show GoogleDataprocMetastoreService;
import '../dataproc/google_dataproc_metastore_table_iam_policy.dart';

/// Sensitive field paths for `google_dataproc_metastore_table_iam_policy`.
const Set<String> _googleDataprocMetastoreTableIamPolicySensitive = <String>{};

/// Factory wrapper for `google_dataproc_metastore_table_iam_policy`.
///
/// Read-only data source on the apply-excluded leftover path
/// (synth + `terraform validate` only). Do not apply.
final class DataGoogleDataprocMetastoreTableIamPolicy extends Data {
  DataGoogleDataprocMetastoreTableIamPolicy(
    super.localName, {
    required TfArg<String> databaseId,
    TfArg<String>? location,
    TfArg<String>? project,
    required RefTo<GoogleDataprocMetastoreService> serviceId,
    required TfArg<String> table,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'database_id': databaseId,
           'location': ?location,
           'project': ?project,
           'service_id': serviceId.encodeAs('service_id'),
           'table': table,
         },
       );

  static const String tfType = 'google_dataproc_metastore_table_iam_policy';

  @override
  Set<String> get sensitiveFields =>
      _googleDataprocMetastoreTableIamPolicySensitive;

  /// A reference to the `google_dataproc_metastore_table_iam_policy` this data source reads, for
  /// arguments typed `RefTo<GoogleDataprocMetastoreTableIamPolicy>`.
  RefTo<GoogleDataprocMetastoreTableIamPolicy> get ref =>
      refAs<GoogleDataprocMetastoreTableIamPolicy>();

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `etag` attribute.
  TfRef<String> get etag => TfRef.attribute<String>(this, 'etag');

  /// Reference to `policy_data` attribute.
  TfRef<String> get policyData => TfRef.attribute<String>(this, 'policy_data');

  /// Reference to `database_id` attribute.
  TfRef<String> get databaseId => TfRef.attribute<String>(this, 'database_id');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');

  /// Reference to `service_id` attribute.
  TfRef<String> get serviceId => TfRef.attribute<String>(this, 'service_id');

  /// Reference to `table` attribute.
  TfRef<String> get table => TfRef.attribute<String>(this, 'table');
}
