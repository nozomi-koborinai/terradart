// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../compute/google_compute_backend_service.dart'
    show GoogleComputeBackendService;

/// Sensitive field paths for `google_iap_web_backend_service_iam_policy`.
const Set<String> _googleIapWebBackendServiceIamPolicySensitive = <String>{};

/// Factory wrapper for `google_iap_web_backend_service_iam_policy`.
///
/// Authoritative IAM policy for an **external HTTPS load balancer backend
/// service** protected by Identity-Aware Proxy (IAP).
///
/// `policy_data` replaces the entire IAM policy. Prefer
/// [GoogleIapWebBackendServiceIamMember] for single-principal grants.
final class GoogleIapWebBackendServiceIamPolicy extends Resource {
  GoogleIapWebBackendServiceIamPolicy(
    super.localName, {
    required RefTo<GoogleComputeBackendService> webBackendService,
    required TfArg<String> policyData,
    TfArg<String>? project,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'web_backend_service': webBackendService.encodeAs('name'),
           'policy_data': policyData,
           'project': ?project,
         },
       );

  static const String tfType = 'google_iap_web_backend_service_iam_policy';

  @override
  Set<String> get sensitiveFields =>
      _googleIapWebBackendServiceIamPolicySensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleIapWebBackendServiceIamPolicy>`.
  RefTo<GoogleIapWebBackendServiceIamPolicy> get ref => RefTo.of(this);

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
