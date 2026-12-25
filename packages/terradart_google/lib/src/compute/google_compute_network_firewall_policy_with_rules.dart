// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../network/google_network_security_address_group.dart'
    show GoogleNetworkSecurityAddressGroup;
import '../tags/google_tags_tag_value.dart' show GoogleTagsTagValue;

/// Sensitive field paths for `google_compute_network_firewall_policy_with_rules`.
const Set<String> _googleComputeNetworkFirewallPolicyWithRulesSensitive =
    <String>{};

/// Compute Network Firewall Policy With Rules Policy enum for `policy_type`.
extension type const ComputeNetworkFirewallPolicyWithRulesPolicyType._(
  TfArg<String> _
)
    implements TfArg<String> {
  ComputeNetworkFirewallPolicyWithRulesPolicyType.variable(String name)
    : this._(TfArg.variable(name));
  ComputeNetworkFirewallPolicyWithRulesPolicyType.expression(String template)
    : this._(TfArg.expression(template));
  const ComputeNetworkFirewallPolicyWithRulesPolicyType.arg(TfArg<String> arg)
    : this._(arg);

  static const vpcPolicy = ComputeNetworkFirewallPolicyWithRulesPolicyType._(
    TfArgLiteral('VPC_POLICY'),
  );

  static const List<ComputeNetworkFirewallPolicyWithRulesPolicyType> values = [
    vpcPolicy,
  ];
}

/// Typed helper for the `rule` block of
/// `google_compute_network_firewall_policy_with_rules` (derived from provider schema).
@immutable
final class ComputeNetworkFirewallPolicyWithRulesRule {
  const ComputeNetworkFirewallPolicyWithRulesRule({
    required this.action,
    this.description,
    this.direction,
    this.disabled,
    this.enableLogging,
    required this.priority,
    this.ruleName,
    this.securityProfileGroup,
    this.targetServiceAccounts,
    this.tlsInspect,
    required this.match,
    this.targetSecureTag,
  });

  final ComputeNetworkFirewallPolicyWithRulesAction action;

  final TfArg<String>? description;

  final ComputeNetworkFirewallPolicyWithRulesDirection? direction;

  final TfArg<bool>? disabled;

  final TfArg<bool>? enableLogging;

  final TfArg<num> priority;

  final TfArg<String>? ruleName;

  final TfArg<String>? securityProfileGroup;

  final TfArg<List<String>>? targetServiceAccounts;

  final TfArg<bool>? tlsInspect;

  final ComputeNetworkFirewallPolicyWithRulesMatch match;

  final List<ComputeNetworkFirewallPolicyWithRulesTargetSecureTag>?
  targetSecureTag;

  @internal
  Map<String, Object?> encode() => {
    'action': action.toTfJson(),
    'description': ?description?.toTfJson(),
    'direction': ?direction?.toTfJson(),
    'disabled': ?disabled?.toTfJson(),
    'enable_logging': ?enableLogging?.toTfJson(),
    'priority': priority.toTfJson(),
    'rule_name': ?ruleName?.toTfJson(),
    'security_profile_group': ?securityProfileGroup?.toTfJson(),
    'target_service_accounts': ?targetServiceAccounts?.toTfJson(),
    'tls_inspect': ?tlsInspect?.toTfJson(),
    'match': match.encode(),
    if (targetSecureTag != null)
      'target_secure_tag': [for (final e in targetSecureTag!) e.encode()],
  };
}

/// `action` — derived from the provider schema description.
extension type const ComputeNetworkFirewallPolicyWithRulesAction._(
  TfArg<String> _
)
    implements TfArg<String> {
  ComputeNetworkFirewallPolicyWithRulesAction.variable(String name)
    : this._(TfArg.variable(name));
  ComputeNetworkFirewallPolicyWithRulesAction.expression(String template)
    : this._(TfArg.expression(template));
  const ComputeNetworkFirewallPolicyWithRulesAction.arg(TfArg<String> arg)
    : this._(arg);

  static const allow = ComputeNetworkFirewallPolicyWithRulesAction._(
    TfArgLiteral('allow'),
  );
  static const deny = ComputeNetworkFirewallPolicyWithRulesAction._(
    TfArgLiteral('deny'),
  );
  static const applySecurityProfileGroup =
      ComputeNetworkFirewallPolicyWithRulesAction._(
        TfArgLiteral('apply_security_profile_group'),
      );
  static const gotoNext = ComputeNetworkFirewallPolicyWithRulesAction._(
    TfArgLiteral('goto_next'),
  );

  static const List<ComputeNetworkFirewallPolicyWithRulesAction> values = [
    allow,
    deny,
    applySecurityProfileGroup,
    gotoNext,
  ];
}

/// `direction` — derived from the provider schema description.
extension type const ComputeNetworkFirewallPolicyWithRulesDirection._(
  TfArg<String> _
)
    implements TfArg<String> {
  ComputeNetworkFirewallPolicyWithRulesDirection.variable(String name)
    : this._(TfArg.variable(name));
  ComputeNetworkFirewallPolicyWithRulesDirection.expression(String template)
    : this._(TfArg.expression(template));
  const ComputeNetworkFirewallPolicyWithRulesDirection.arg(TfArg<String> arg)
    : this._(arg);

  static const ingress = ComputeNetworkFirewallPolicyWithRulesDirection._(
    TfArgLiteral('INGRESS'),
  );
  static const egress = ComputeNetworkFirewallPolicyWithRulesDirection._(
    TfArgLiteral('EGRESS'),
  );

  static const List<ComputeNetworkFirewallPolicyWithRulesDirection> values = [
    ingress,
    egress,
  ];
}

/// Typed helper for the `rule.match` block of
/// `google_compute_network_firewall_policy_with_rules` (derived from provider schema).
@immutable
final class ComputeNetworkFirewallPolicyWithRulesMatch {
  const ComputeNetworkFirewallPolicyWithRulesMatch({
    this.destAddressGroups,
    this.destFqdns,
    this.destIpRanges,
    this.destRegionCodes,
    this.destThreatIntelligences,
    this.srcAddressGroups,
    this.srcFqdns,
    this.srcIpRanges,
    this.srcRegionCodes,
    this.srcThreatIntelligences,
    required this.layer4Config,
    this.srcSecureTag,
  });

  final TfArg<List<RefTo<GoogleNetworkSecurityAddressGroup>>>?
  destAddressGroups;

  final TfArg<List<String>>? destFqdns;

  final TfArg<List<String>>? destIpRanges;

  final TfArg<List<String>>? destRegionCodes;

  final TfArg<List<String>>? destThreatIntelligences;

  final TfArg<List<RefTo<GoogleNetworkSecurityAddressGroup>>>? srcAddressGroups;

  final TfArg<List<String>>? srcFqdns;

  final TfArg<List<String>>? srcIpRanges;

  final TfArg<List<String>>? srcRegionCodes;

  final TfArg<List<String>>? srcThreatIntelligences;

  final List<ComputeNetworkFirewallPolicyWithRulesLayer4Config> layer4Config;

  final List<ComputeNetworkFirewallPolicyWithRulesSrcSecureTag>? srcSecureTag;

  @internal
  Map<String, Object?> encode() => {
    'dest_address_groups': ?destAddressGroups?.encodeAs('id').toTfJson(),
    'dest_fqdns': ?destFqdns?.toTfJson(),
    'dest_ip_ranges': ?destIpRanges?.toTfJson(),
    'dest_region_codes': ?destRegionCodes?.toTfJson(),
    'dest_threat_intelligences': ?destThreatIntelligences?.toTfJson(),
    'src_address_groups': ?srcAddressGroups?.encodeAs('id').toTfJson(),
    'src_fqdns': ?srcFqdns?.toTfJson(),
    'src_ip_ranges': ?srcIpRanges?.toTfJson(),
    'src_region_codes': ?srcRegionCodes?.toTfJson(),
    'src_threat_intelligences': ?srcThreatIntelligences?.toTfJson(),
    'layer4_config': [for (final e in layer4Config) e.encode()],
    if (srcSecureTag != null)
      'src_secure_tag': [for (final e in srcSecureTag!) e.encode()],
  };
}

/// Typed helper for the `rule.match.layer4_config` block of
/// `google_compute_network_firewall_policy_with_rules` (derived from provider schema).
@immutable
final class ComputeNetworkFirewallPolicyWithRulesLayer4Config {
  const ComputeNetworkFirewallPolicyWithRulesLayer4Config({
    required this.ipProtocol,
    this.ports,
  });

  final TfArg<String> ipProtocol;

  final TfArg<List<String>>? ports;

  @internal
  Map<String, Object?> encode() => {
    'ip_protocol': ipProtocol.toTfJson(),
    'ports': ?ports?.toTfJson(),
  };
}

/// Typed helper for the `rule.match.src_secure_tag` block of
/// `google_compute_network_firewall_policy_with_rules` (derived from provider schema).
@immutable
final class ComputeNetworkFirewallPolicyWithRulesSrcSecureTag {
  const ComputeNetworkFirewallPolicyWithRulesSrcSecureTag({this.name});

  final RefTo<GoogleTagsTagValue>? name;

  @internal
  Map<String, Object?> encode() => {'name': ?name?.encodeAs('id').toTfJson()};
}

/// Typed helper for the `rule.target_secure_tag` block of
/// `google_compute_network_firewall_policy_with_rules` (derived from provider schema).
@immutable
final class ComputeNetworkFirewallPolicyWithRulesTargetSecureTag {
  const ComputeNetworkFirewallPolicyWithRulesTargetSecureTag({this.name});

  final RefTo<GoogleTagsTagValue>? name;

  @internal
  Map<String, Object?> encode() => {'name': ?name?.encodeAs('id').toTfJson()};
}

/// Factory wrapper for `google_compute_network_firewall_policy_with_rules`.
///
/// The Compute NetworkFirewallPolicy with rules resource
///
/// Global network firewall policy that embeds its rules in one resource
/// (`rule` blocks) instead of separate
/// `google_compute_network_firewall_policy_rule` children. Prefer the
/// split policy + rule factories when rules are owned by multiple stacks.
final class GoogleComputeNetworkFirewallPolicyWithRules extends Resource {
  GoogleComputeNetworkFirewallPolicyWithRules(
    super.localName, {
    required TfArg<String> name,
    required List<ComputeNetworkFirewallPolicyWithRulesRule> rule,
    TfArg<String>? description,
    ComputeNetworkFirewallPolicyWithRulesPolicyType? policyType,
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
           'rule': TfArg.literal([for (final e in rule) e.encode()]),
           'description': ?description,
           'policy_type': ?policyType,
           'deletion_policy': ?deletionPolicy,
           'project': ?project,
         },
       );

  static const String tfType =
      'google_compute_network_firewall_policy_with_rules';

  @override
  Set<String> get sensitiveFields =>
      _googleComputeNetworkFirewallPolicyWithRulesSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleComputeNetworkFirewallPolicyWithRules>`.
  RefTo<GoogleComputeNetworkFirewallPolicyWithRules> get ref => RefTo.of(this);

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

  /// Reference to `predefined_rules` attribute.
  TfRef<List<Map<String, Object?>>> get predefinedRules =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'predefined_rules');

  /// Reference to `rule_tuple_count` attribute.
  TfRef<num> get ruleTupleCount =>
      TfRef.attribute<num>(this, 'rule_tuple_count');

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

  /// Reference to `self_link` attribute.
  TfRef<String> get selfLink => TfRef.attribute<String>(this, 'self_link');
}
