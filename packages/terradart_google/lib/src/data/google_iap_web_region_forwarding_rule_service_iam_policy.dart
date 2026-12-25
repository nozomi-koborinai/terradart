// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../compute/google_compute_forwarding_rule.dart'
    show GoogleComputeForwardingRule;
import '../iap/google_iap_web_region_forwarding_rule_service_iam_policy.dart';

/// Sensitive field paths for `google_iap_web_region_forwarding_rule_service_iam_policy`.
const Set<String> _googleIapWebRegionForwardingRuleServiceIamPolicySensitive =
    <String>{};

/// Factory wrapper for `google_iap_web_region_forwarding_rule_service_iam_policy`.
///
/// Read-only data source on the apply-excluded leftover path
/// (synth + `terraform validate` only). Do not apply.
final class DataGoogleIapWebRegionForwardingRuleServiceIamPolicy extends Data {
  DataGoogleIapWebRegionForwardingRuleServiceIamPolicy(
    super.localName, {
    required RefTo<GoogleComputeForwardingRule> forwardingRuleRegionServiceName,
    TfArg<String>? project,
    TfArg<String>? region,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'forwarding_rule_region_service_name':
               forwardingRuleRegionServiceName.encodeAs('name'),
           'project': ?project,
           'region': ?region,
         },
       );

  static const String tfType =
      'google_iap_web_region_forwarding_rule_service_iam_policy';

  @override
  Set<String> get sensitiveFields =>
      _googleIapWebRegionForwardingRuleServiceIamPolicySensitive;

  /// A reference to the `google_iap_web_region_forwarding_rule_service_iam_policy` this data source reads, for
  /// arguments typed `RefTo<GoogleIapWebRegionForwardingRuleServiceIamPolicy>`.
  RefTo<GoogleIapWebRegionForwardingRuleServiceIamPolicy> get ref =>
      refAs<GoogleIapWebRegionForwardingRuleServiceIamPolicy>();

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `etag` attribute.
  TfRef<String> get etag => TfRef.attribute<String>(this, 'etag');

  /// Reference to `policy_data` attribute.
  TfRef<String> get policyData => TfRef.attribute<String>(this, 'policy_data');

  /// Reference to `forwarding_rule_region_service_name` attribute.
  TfRef<String> get forwardingRuleRegionServiceName =>
      TfRef.attribute<String>(this, 'forwarding_rule_region_service_name');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
