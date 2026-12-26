// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../dataproc/google_dataproc_metastore_federation.dart'
    show GoogleDataprocMetastoreFederation;
import '../dataproc/google_dataproc_metastore_federation_iam_policy.dart';

/// Sensitive field paths for `google_dataproc_metastore_federation_iam_policy`.
const Set<String> _googleDataprocMetastoreFederationIamPolicySensitive =
    <String>{};

/// Factory wrapper for `google_dataproc_metastore_federation_iam_policy`.
///
/// Read-only data source on the apply-excluded leftover path
/// (synth + `terraform validate` only). Do not apply.
final class DataGoogleDataprocMetastoreFederationIamPolicy extends Data {
  DataGoogleDataprocMetastoreFederationIamPolicy(
    super.localName, {
    required RefTo<GoogleDataprocMetastoreFederation> federationId,
    TfArg<String>? location,
    TfArg<String>? project,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'federation_id': federationId.encodeAs('federation_id'),
           'location': ?location,
           'project': ?project,
         },
       );

  static const String tfType =
      'google_dataproc_metastore_federation_iam_policy';

  @override
  Set<String> get sensitiveFields =>
      _googleDataprocMetastoreFederationIamPolicySensitive;

  /// A reference to the `google_dataproc_metastore_federation_iam_policy` this data source reads, for
  /// arguments typed `RefTo<GoogleDataprocMetastoreFederationIamPolicy>`.
  RefTo<GoogleDataprocMetastoreFederationIamPolicy> get ref =>
      refAs<GoogleDataprocMetastoreFederationIamPolicy>();

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `etag` attribute.
  TfRef<String> get etag => TfRef.attribute<String>(this, 'etag');

  /// Reference to `policy_data` attribute.
  TfRef<String> get policyData => TfRef.attribute<String>(this, 'policy_data');

  /// Reference to `federation_id` attribute.
  TfRef<String> get federationId =>
      TfRef.attribute<String>(this, 'federation_id');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');
}
