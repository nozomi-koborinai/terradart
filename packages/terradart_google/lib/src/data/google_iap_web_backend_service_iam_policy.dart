// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../compute/google_compute_backend_service.dart'
    show GoogleComputeBackendService;
import '../iap/google_iap_web_backend_service_iam_policy.dart';

/// Sensitive field paths for `google_iap_web_backend_service_iam_policy`.
const Set<String> _googleIapWebBackendServiceIamPolicySensitive = <String>{};

/// Factory wrapper for `google_iap_web_backend_service_iam_policy`.
///
/// Read-only data source on the apply-excluded leftover path
/// (synth + `terraform validate` only). Do not apply.
final class DataGoogleIapWebBackendServiceIamPolicy extends Data {
  DataGoogleIapWebBackendServiceIamPolicy(
    super.localName, {
    TfArg<String>? project,
    required RefTo<GoogleComputeBackendService> webBackendService,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'project': ?project,
           'web_backend_service': webBackendService.encodeAs('name'),
         },
       );

  static const String tfType = 'google_iap_web_backend_service_iam_policy';

  @override
  Set<String> get sensitiveFields =>
      _googleIapWebBackendServiceIamPolicySensitive;

  /// A reference to the `google_iap_web_backend_service_iam_policy` this data source reads, for
  /// arguments typed `RefTo<GoogleIapWebBackendServiceIamPolicy>`.
  RefTo<GoogleIapWebBackendServiceIamPolicy> get ref =>
      refAs<GoogleIapWebBackendServiceIamPolicy>();

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `etag` attribute.
  TfRef<String> get etag => TfRef.attribute<String>(this, 'etag');

  /// Reference to `policy_data` attribute.
  TfRef<String> get policyData => TfRef.attribute<String>(this, 'policy_data');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');

  /// Reference to `web_backend_service` attribute.
  TfRef<String> get webBackendService =>
      TfRef.attribute<String>(this, 'web_backend_service');
}
