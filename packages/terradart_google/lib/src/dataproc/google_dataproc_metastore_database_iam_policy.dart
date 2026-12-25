// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../dataproc/google_dataproc_metastore_service.dart'
    show GoogleDataprocMetastoreService;

/// Sensitive field paths for `google_dataproc_metastore_database_iam_policy`.
const Set<String> _googleDataprocMetastoreDatabaseIamPolicySensitive =
    <String>{};

/// Factory wrapper for `google_dataproc_metastore_database_iam_policy`.
///
/// Authoritative IAM policy for a Dataproc Metastore database.
///
/// `policy_data` replaces the entire IAM policy, overwriting grants made
/// outside Terraform. Prefer [GoogleDataprocMetastoreDatabaseIamMember] for single-principal grants.
final class GoogleDataprocMetastoreDatabaseIamPolicy extends Resource {
  GoogleDataprocMetastoreDatabaseIamPolicy(
    super.localName, {
    required RefTo<GoogleDataprocMetastoreService> serviceId,
    required TfArg<String> database,
    required TfArg<String> policyData,
    TfArg<String>? location,
    TfArg<String>? project,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'service_id': serviceId.encodeAs('service_id'),
           'database': database,
           'policy_data': policyData,
           'location': ?location,
           'project': ?project,
         },
       );

  static const String tfType = 'google_dataproc_metastore_database_iam_policy';

  @override
  Set<String> get sensitiveFields =>
      _googleDataprocMetastoreDatabaseIamPolicySensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleDataprocMetastoreDatabaseIamPolicy>`.
  RefTo<GoogleDataprocMetastoreDatabaseIamPolicy> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `etag` attribute.
  TfRef<String> get etag => TfRef.attribute<String>(this, 'etag');

  /// Reference to `database` attribute.
  TfRef<String> get database => TfRef.attribute<String>(this, 'database');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `policy_data` attribute.
  TfRef<String> get policyData => TfRef.attribute<String>(this, 'policy_data');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');

  /// Reference to `service_id` attribute.
  TfRef<String> get serviceId => TfRef.attribute<String>(this, 'service_id');
}
