// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

/// Sensitive field paths for `google_compute_region_network_firewall_policy`.
const Set<String> _googleComputeRegionNetworkFirewallPolicySensitive =
    <String>{};

/// Compute Region Network Firewall Policy enum for `policy_type`.
extension type const ComputeRegionNetworkFirewallPolicyType._(TfArg<String> _)
    implements TfArg<String> {
  ComputeRegionNetworkFirewallPolicyType.variable(String name)
    : this._(TfArg.variable(name));
  ComputeRegionNetworkFirewallPolicyType.expression(String template)
    : this._(TfArg.expression(template));
  const ComputeRegionNetworkFirewallPolicyType.arg(TfArg<String> arg)
    : this._(arg);

  static const vpcPolicy = ComputeRegionNetworkFirewallPolicyType._(
    TfArgLiteral('VPC_POLICY'),
  );
  static const rdmaRocePolicy = ComputeRegionNetworkFirewallPolicyType._(
    TfArgLiteral('RDMA_ROCE_POLICY'),
  );
  static const rdmaFalconPolicy = ComputeRegionNetworkFirewallPolicyType._(
    TfArgLiteral('RDMA_FALCON_POLICY'),
  );
  static const ullPolicy = ComputeRegionNetworkFirewallPolicyType._(
    TfArgLiteral('ULL_POLICY'),
  );

  static const List<ComputeRegionNetworkFirewallPolicyType> values = [
    vpcPolicy,
    rdmaRocePolicy,
    rdmaFalconPolicy,
    ullPolicy,
  ];
}

/// Factory wrapper for `google_compute_region_network_firewall_policy`.
///
/// The Compute NetworkFirewallPolicy resource
final class GoogleComputeRegionNetworkFirewallPolicy extends Resource {
  GoogleComputeRegionNetworkFirewallPolicy(
    super.localName, {
    required TfArg<String> name,
    TfArg<String>? region,
    TfArg<String>? description,
    ComputeRegionNetworkFirewallPolicyType? policyType,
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
           'region': ?region,
           'description': ?description,
           'policy_type': ?policyType,
           'deletion_policy': ?deletionPolicy,
           'project': ?project,
         },
       );

  static const String tfType = 'google_compute_region_network_firewall_policy';

  @override
  Set<String> get sensitiveFields =>
      _googleComputeRegionNetworkFirewallPolicySensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleComputeRegionNetworkFirewallPolicy>`.
  RefTo<GoogleComputeRegionNetworkFirewallPolicy> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `creation_timestamp` attribute.
  TfRef<String> get creationTimestamp =>
      TfRef.attribute<String>(this, 'creation_timestamp');

  /// Reference to `fingerprint` attribute.
  TfRef<String> get fingerprint => TfRef.attribute<String>(this, 'fingerprint');

  /// Reference to `region_network_firewall_policy_id` attribute.
  TfRef<String> get regionNetworkFirewallPolicyId =>
      TfRef.attribute<String>(this, 'region_network_firewall_policy_id');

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

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
