// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../endpoints/google_endpoints_service.dart' show GoogleEndpointsService;
import '../endpoints/google_endpoints_service_iam_policy.dart';

/// Sensitive field paths for `google_endpoints_service_iam_policy`.
const Set<String> _googleEndpointsServiceIamPolicySensitive = <String>{};

/// Factory wrapper for `google_endpoints_service_iam_policy`.
///
/// Read-only data source on the apply-excluded leftover path
/// (synth + `terraform validate` only). Do not apply.
final class DataGoogleEndpointsServiceIamPolicy extends Data {
  DataGoogleEndpointsServiceIamPolicy(
    super.localName, {
    required RefTo<GoogleEndpointsService> serviceName,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {'service_name': serviceName.encodeAs('service_name')},
       );

  static const String tfType = 'google_endpoints_service_iam_policy';

  @override
  Set<String> get sensitiveFields => _googleEndpointsServiceIamPolicySensitive;

  /// A reference to the `google_endpoints_service_iam_policy` this data source reads, for
  /// arguments typed `RefTo<GoogleEndpointsServiceIamPolicy>`.
  RefTo<GoogleEndpointsServiceIamPolicy> get ref =>
      refAs<GoogleEndpointsServiceIamPolicy>();

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `etag` attribute.
  TfRef<String> get etag => TfRef.attribute<String>(this, 'etag');

  /// Reference to `policy_data` attribute.
  TfRef<String> get policyData => TfRef.attribute<String>(this, 'policy_data');

  /// Reference to `service_name` attribute.
  TfRef<String> get serviceName =>
      TfRef.attribute<String>(this, 'service_name');
}
