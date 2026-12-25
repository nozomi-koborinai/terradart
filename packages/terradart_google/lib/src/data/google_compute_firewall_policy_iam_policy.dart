// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../compute/google_compute_firewall_policy.dart'
    show GoogleComputeFirewallPolicy;
import '../compute/google_compute_firewall_policy_iam_policy.dart';

/// Sensitive field paths for `google_compute_firewall_policy_iam_policy`.
const Set<String> _googleComputeFirewallPolicyIamPolicySensitive = <String>{};

/// Factory wrapper for `google_compute_firewall_policy_iam_policy`.
///
/// Read-only data source on the apply-excluded leftover path
/// (synth + `terraform validate` only). Do not apply.
final class DataGoogleComputeFirewallPolicyIamPolicy extends Data {
  DataGoogleComputeFirewallPolicyIamPolicy(
    super.localName, {
    required RefTo<GoogleComputeFirewallPolicy> name,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(terraformType: tfType, argMap: {'name': name.encodeAs('name')});

  static const String tfType = 'google_compute_firewall_policy_iam_policy';

  @override
  Set<String> get sensitiveFields =>
      _googleComputeFirewallPolicyIamPolicySensitive;

  /// A reference to the `google_compute_firewall_policy_iam_policy` this data source reads, for
  /// arguments typed `RefTo<GoogleComputeFirewallPolicyIamPolicy>`.
  RefTo<GoogleComputeFirewallPolicyIamPolicy> get ref =>
      refAs<GoogleComputeFirewallPolicyIamPolicy>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `etag` attribute.
  TfRef<String> get etag => TfRef.attribute<String>(this, 'etag');

  /// Reference to `policy_data` attribute.
  TfRef<String> get policyData => TfRef.attribute<String>(this, 'policy_data');
}
