// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../cloud_run/google_cloud_run_service.dart' show GoogleCloudRunService;
import '../cloud_run/google_cloud_run_service_iam_policy.dart';

/// Sensitive field paths for `google_cloud_run_service_iam_policy`.
const Set<String> _googleCloudRunServiceIamPolicySensitive = <String>{};

/// Factory wrapper for `google_cloud_run_service_iam_policy`.
///
/// Read-only data source on the apply-excluded leftover path
/// (synth + `terraform validate` only). Do not apply.
final class DataGoogleCloudRunServiceIamPolicy extends Data {
  DataGoogleCloudRunServiceIamPolicy(
    super.localName, {
    TfArg<String>? location,
    TfArg<String>? project,
    required RefTo<GoogleCloudRunService> service,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'location': ?location,
           'project': ?project,
           'service': service.encodeAs('name'),
         },
       );

  static const String tfType = 'google_cloud_run_service_iam_policy';

  @override
  Set<String> get sensitiveFields => _googleCloudRunServiceIamPolicySensitive;

  /// A reference to the `google_cloud_run_service_iam_policy` this data source reads, for
  /// arguments typed `RefTo<GoogleCloudRunServiceIamPolicy>`.
  RefTo<GoogleCloudRunServiceIamPolicy> get ref =>
      refAs<GoogleCloudRunServiceIamPolicy>();

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `etag` attribute.
  TfRef<String> get etag => TfRef.attribute<String>(this, 'etag');

  /// Reference to `policy_data` attribute.
  TfRef<String> get policyData => TfRef.attribute<String>(this, 'policy_data');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');

  /// Reference to `service` attribute.
  TfRef<String> get service => TfRef.attribute<String>(this, 'service');
}
