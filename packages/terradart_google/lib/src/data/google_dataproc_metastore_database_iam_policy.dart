// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../dataproc/google_dataproc_metastore_database_iam_policy.dart';
import '../dataproc/google_dataproc_metastore_service.dart'
    show GoogleDataprocMetastoreService;

/// Sensitive field paths for `google_dataproc_metastore_database_iam_policy`.
const Set<String> _googleDataprocMetastoreDatabaseIamPolicySensitive =
    <String>{};

/// Factory wrapper for `google_dataproc_metastore_database_iam_policy`.
///
/// Read-only data source on the apply-excluded leftover path
/// (synth + `terraform validate` only). Do not apply.
final class DataGoogleDataprocMetastoreDatabaseIamPolicy extends Data {
  DataGoogleDataprocMetastoreDatabaseIamPolicy(
    super.localName, {
    required TfArg<String> database,
    TfArg<String>? location,
    TfArg<String>? project,
    required RefTo<GoogleDataprocMetastoreService> serviceId,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'database': database,
           'location': ?location,
           'project': ?project,
           'service_id': serviceId.encodeAs('service_id'),
         },
       );

  static const String tfType = 'google_dataproc_metastore_database_iam_policy';

  @override
  Set<String> get sensitiveFields =>
      _googleDataprocMetastoreDatabaseIamPolicySensitive;

  /// A reference to the `google_dataproc_metastore_database_iam_policy` this data source reads, for
  /// arguments typed `RefTo<GoogleDataprocMetastoreDatabaseIamPolicy>`.
  RefTo<GoogleDataprocMetastoreDatabaseIamPolicy> get ref =>
      refAs<GoogleDataprocMetastoreDatabaseIamPolicy>();

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `etag` attribute.
  TfRef<String> get etag => TfRef.attribute<String>(this, 'etag');

  /// Reference to `policy_data` attribute.
  TfRef<String> get policyData => TfRef.attribute<String>(this, 'policy_data');

  /// Reference to `database` attribute.
  TfRef<String> get database => TfRef.attribute<String>(this, 'database');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');

  /// Reference to `service_id` attribute.
  TfRef<String> get serviceId => TfRef.attribute<String>(this, 'service_id');
}
