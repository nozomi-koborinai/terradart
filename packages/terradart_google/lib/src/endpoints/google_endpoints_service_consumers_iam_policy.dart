// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../endpoints/google_endpoints_service.dart' show GoogleEndpointsService;

/// Sensitive field paths for `google_endpoints_service_consumers_iam_policy`.
const Set<String> _googleEndpointsServiceConsumersIamPolicySensitive =
    <String>{};

/// Factory wrapper for `google_endpoints_service_consumers_iam_policy`.
///
/// Authoritative IAM policy for a Cloud Endpoints service consumer.
///
/// `policy_data` replaces the entire IAM policy, overwriting grants made
/// outside Terraform. Prefer [GoogleEndpointsServiceConsumersIamMember] for single-principal grants.
final class GoogleEndpointsServiceConsumersIamPolicy extends Resource {
  GoogleEndpointsServiceConsumersIamPolicy(
    super.localName, {
    required RefTo<GoogleEndpointsService> serviceName,
    required TfArg<String> consumerProject,
    required TfArg<String> policyData,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'service_name': serviceName.encodeAs('service_name'),
           'consumer_project': consumerProject,
           'policy_data': policyData,
         },
       );

  static const String tfType = 'google_endpoints_service_consumers_iam_policy';

  @override
  Set<String> get sensitiveFields =>
      _googleEndpointsServiceConsumersIamPolicySensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleEndpointsServiceConsumersIamPolicy>`.
  RefTo<GoogleEndpointsServiceConsumersIamPolicy> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `etag` attribute.
  TfRef<String> get etag => TfRef.attribute<String>(this, 'etag');

  /// Reference to `consumer_project` attribute.
  TfRef<String> get consumerProject =>
      TfRef.attribute<String>(this, 'consumer_project');

  /// Reference to `policy_data` attribute.
  TfRef<String> get policyData => TfRef.attribute<String>(this, 'policy_data');

  /// Reference to `service_name` attribute.
  TfRef<String> get serviceName =>
      TfRef.attribute<String>(this, 'service_name');
}
