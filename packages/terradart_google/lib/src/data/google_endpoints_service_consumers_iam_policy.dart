// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../endpoints/google_endpoints_service.dart' show GoogleEndpointsService;
import '../endpoints/google_endpoints_service_consumers_iam_policy.dart';

/// Sensitive field paths for `google_endpoints_service_consumers_iam_policy`.
const Set<String> _googleEndpointsServiceConsumersIamPolicySensitive =
    <String>{};

/// Factory wrapper for `google_endpoints_service_consumers_iam_policy`.
///
/// Read-only data source on the apply-excluded leftover path
/// (synth + `terraform validate` only). Do not apply.
final class DataGoogleEndpointsServiceConsumersIamPolicy extends Data {
  DataGoogleEndpointsServiceConsumersIamPolicy(
    super.localName, {
    required TfArg<String> consumerProject,
    required RefTo<GoogleEndpointsService> serviceName,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'consumer_project': consumerProject,
           'service_name': serviceName.encodeAs('service_name'),
         },
       );

  static const String tfType = 'google_endpoints_service_consumers_iam_policy';

  @override
  Set<String> get sensitiveFields =>
      _googleEndpointsServiceConsumersIamPolicySensitive;

  /// A reference to the `google_endpoints_service_consumers_iam_policy` this data source reads, for
  /// arguments typed `RefTo<GoogleEndpointsServiceConsumersIamPolicy>`.
  RefTo<GoogleEndpointsServiceConsumersIamPolicy> get ref =>
      refAs<GoogleEndpointsServiceConsumersIamPolicy>();

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `etag` attribute.
  TfRef<String> get etag => TfRef.attribute<String>(this, 'etag');

  /// Reference to `policy_data` attribute.
  TfRef<String> get policyData => TfRef.attribute<String>(this, 'policy_data');

  /// Reference to `consumer_project` attribute.
  TfRef<String> get consumerProject =>
      TfRef.attribute<String>(this, 'consumer_project');

  /// Reference to `service_name` attribute.
  TfRef<String> get serviceName =>
      TfRef.attribute<String>(this, 'service_name');
}
