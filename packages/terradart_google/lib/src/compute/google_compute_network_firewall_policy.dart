// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

/// Sensitive field paths for `google_compute_network_firewall_policy`.
const Set<String> _googleComputeNetworkFirewallPolicySensitive = <String>{};

/// Compute Network Firewall Policy enum for `policy_type`.
extension type const ComputeNetworkFirewallPolicyType._(TfArg<String> _)
    implements TfArg<String> {
  ComputeNetworkFirewallPolicyType.variable(String name)
    : this._(TfArg.variable(name));
  ComputeNetworkFirewallPolicyType.expression(String template)
    : this._(TfArg.expression(template));
  const ComputeNetworkFirewallPolicyType.arg(TfArg<String> arg) : this._(arg);

  static const vpcPolicy = ComputeNetworkFirewallPolicyType._(
    TfArgLiteral('VPC_POLICY'),
  );

  static const List<ComputeNetworkFirewallPolicyType> values = [vpcPolicy];
}

/// Factory wrapper for `google_compute_network_firewall_policy`.
///
/// The Compute NetworkFirewallPolicy resource
final class GoogleComputeNetworkFirewallPolicy extends Resource {
  GoogleComputeNetworkFirewallPolicy(
    super.localName, {
    required TfArg<String> name,
    TfArg<String>? description,
    ComputeNetworkFirewallPolicyType? policyType,
    TfArg<String>? deletionPolicy,
    TfArg<String>? project,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'name': name,
           'description': ?description,
           'policy_type': ?policyType,
           'deletion_policy': ?deletionPolicy,
           'project': ?project,
         },
       );

  static const String tfType = 'google_compute_network_firewall_policy';

  @override
  Set<String> get sensitiveFields =>
      _googleComputeNetworkFirewallPolicySensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleComputeNetworkFirewallPolicy>`.
  RefTo<GoogleComputeNetworkFirewallPolicy> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `creation_timestamp` attribute.
  TfRef<String> get creationTimestamp =>
      TfRef.attribute<String>(this, 'creation_timestamp');

  /// Reference to `fingerprint` attribute.
  TfRef<String> get fingerprint => TfRef.attribute<String>(this, 'fingerprint');

  /// Reference to `network_firewall_policy_id` attribute.
  TfRef<String> get networkFirewallPolicyId =>
      TfRef.attribute<String>(this, 'network_firewall_policy_id');

  /// Reference to `rule_tuple_count` attribute.
  TfRef<num> get ruleTupleCount =>
      TfRef.attribute<num>(this, 'rule_tuple_count');

  /// Reference to `self_link` attribute.
  TfRef<String> get selfLink => TfRef.attribute<String>(this, 'self_link');

  /// Reference to `self_link_with_id` attribute.
  TfRef<String> get selfLinkWithId =>
      TfRef.attribute<String>(this, 'self_link_with_id');

  /// Reference to `deletion_policy` attribute.
  TfRef<String> get deletionPolicy =>
      TfRef.attribute<String>(this, 'deletion_policy');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `policy_type` attribute.
  TfRef<String> get policyType => TfRef.attribute<String>(this, 'policy_type');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');
}
