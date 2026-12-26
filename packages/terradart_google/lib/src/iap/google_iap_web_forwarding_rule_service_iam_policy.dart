// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../compute/google_compute_global_forwarding_rule.dart'
    show GoogleComputeGlobalForwardingRule;

/// Sensitive field paths for `google_iap_web_forwarding_rule_service_iam_policy`.
const Set<String> _googleIapWebForwardingRuleServiceIamPolicySensitive =
    <String>{};

/// Factory wrapper for `google_iap_web_forwarding_rule_service_iam_policy`.
///
/// Authoritative IAM policy for an IAP-protected forwarding rule service.
///
/// `policy_data` replaces the entire IAM policy, overwriting grants made
/// outside Terraform. Prefer [GoogleIapWebForwardingRuleServiceIamMember] for single-principal grants.
final class GoogleIapWebForwardingRuleServiceIamPolicy extends Resource {
  GoogleIapWebForwardingRuleServiceIamPolicy(
    super.localName, {
    required RefTo<GoogleComputeGlobalForwardingRule> forwardingRuleServiceName,
    required TfArg<String> policyData,
    TfArg<String>? project,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'forwarding_rule_service_name': forwardingRuleServiceName.encodeAs(
             'name',
           ),
           'policy_data': policyData,
           'project': ?project,
         },
       );

  static const String tfType =
      'google_iap_web_forwarding_rule_service_iam_policy';

  @override
  Set<String> get sensitiveFields =>
      _googleIapWebForwardingRuleServiceIamPolicySensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleIapWebForwardingRuleServiceIamPolicy>`.
  RefTo<GoogleIapWebForwardingRuleServiceIamPolicy> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `etag` attribute.
  TfRef<String> get etag => TfRef.attribute<String>(this, 'etag');

  /// Reference to `forwarding_rule_service_name` attribute.
  TfRef<String> get forwardingRuleServiceName =>
      TfRef.attribute<String>(this, 'forwarding_rule_service_name');

  /// Reference to `policy_data` attribute.
  TfRef<String> get policyData => TfRef.attribute<String>(this, 'policy_data');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');
}
