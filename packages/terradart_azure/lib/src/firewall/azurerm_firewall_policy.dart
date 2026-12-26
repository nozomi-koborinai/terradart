// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../identity/azurerm_user_assigned_identity.dart'
    show AzurermUserAssignedIdentity;
import '../ip/azurerm_ip_group.dart' show AzurermIpGroup;
import '../log_analytics/azurerm_log_analytics_workspace.dart'
    show AzurermLogAnalyticsWorkspace;
import '../resource/azurerm_resource_group.dart' show AzurermResourceGroup;

/// Sensitive field paths for `azurerm_firewall_policy`.
const Set<String> _azurermFirewallPolicySensitive = <String>{};

/// Firewall Policy enum for `sku`.
extension type const FirewallPolicySku._(TfArg<String> _)
    implements TfArg<String> {
  FirewallPolicySku.variable(String name) : this._(TfArg.variable(name));
  FirewallPolicySku.expression(String template)
    : this._(TfArg.expression(template));
  const FirewallPolicySku.arg(TfArg<String> arg) : this._(arg);

  static const basic = FirewallPolicySku._(TfArgLiteral('Basic'));
  static const premium = FirewallPolicySku._(TfArgLiteral('Premium'));
  static const standard = FirewallPolicySku._(TfArgLiteral('Standard'));

  static const List<FirewallPolicySku> values = [basic, premium, standard];
}

/// Firewall Policy Threat Intelligence enum for `threat_intelligence_mode`.
extension type const FirewallPolicyThreatIntelligenceMode._(TfArg<String> _)
    implements TfArg<String> {
  FirewallPolicyThreatIntelligenceMode.variable(String name)
    : this._(TfArg.variable(name));
  FirewallPolicyThreatIntelligenceMode.expression(String template)
    : this._(TfArg.expression(template));
  const FirewallPolicyThreatIntelligenceMode.arg(TfArg<String> arg)
    : this._(arg);

  static const alert = FirewallPolicyThreatIntelligenceMode._(
    TfArgLiteral('Alert'),
  );
  static const deny = FirewallPolicyThreatIntelligenceMode._(
    TfArgLiteral('Deny'),
  );
  static const off = FirewallPolicyThreatIntelligenceMode._(
    TfArgLiteral('Off'),
  );

  static const List<FirewallPolicyThreatIntelligenceMode> values = [
    alert,
    deny,
    off,
  ];
}

/// Typed helper for the `dns` block of
/// `azurerm_firewall_policy` (derived from provider schema).
@immutable
final class FirewallPolicyDns {
  const FirewallPolicyDns({this.proxyEnabled, this.servers});

  final TfArg<bool>? proxyEnabled;

  final TfArg<List<String>>? servers;

  @internal
  Map<String, Object?> encode() => {
    'proxy_enabled': ?proxyEnabled?.toTfJson(),
    'servers': ?servers?.toTfJson(),
  };
}

/// Typed helper for the `explicit_proxy` block of
/// `azurerm_firewall_policy` (derived from provider schema).
@immutable
final class FirewallPolicyExplicitProxy {
  const FirewallPolicyExplicitProxy({
    this.enablePacFile,
    this.enabled,
    this.httpPort,
    this.httpsPort,
    this.pacFile,
    this.pacFilePort,
  });

  final TfArg<bool>? enablePacFile;

  final TfArg<bool>? enabled;

  final TfArg<num>? httpPort;

  final TfArg<num>? httpsPort;

  final TfArg<String>? pacFile;

  final TfArg<num>? pacFilePort;

  @internal
  Map<String, Object?> encode() => {
    'enable_pac_file': ?enablePacFile?.toTfJson(),
    'enabled': ?enabled?.toTfJson(),
    'http_port': ?httpPort?.toTfJson(),
    'https_port': ?httpsPort?.toTfJson(),
    'pac_file': ?pacFile?.toTfJson(),
    'pac_file_port': ?pacFilePort?.toTfJson(),
  };
}

/// Typed helper for the `identity` block of
/// `azurerm_firewall_policy` (derived from provider schema).
@immutable
final class FirewallPolicyIdentity {
  const FirewallPolicyIdentity({this.identityIds, required this.type});

  final TfArg<List<RefTo<AzurermUserAssignedIdentity>>>? identityIds;

  final FirewallPolicyType type;

  @internal
  Map<String, Object?> encode() => {
    'identity_ids': ?identityIds?.encodeAs('id').toTfJson(),
    'type': type.toTfJson(),
  };
}

/// `type` — derived from the provider schema description.
extension type const FirewallPolicyType._(TfArg<String> _)
    implements TfArg<String> {
  FirewallPolicyType.variable(String name) : this._(TfArg.variable(name));
  FirewallPolicyType.expression(String template)
    : this._(TfArg.expression(template));
  const FirewallPolicyType.arg(TfArg<String> arg) : this._(arg);

  static const userAssigned = FirewallPolicyType._(
    TfArgLiteral('UserAssigned'),
  );
  static const systemAssigned = FirewallPolicyType._(
    TfArgLiteral('SystemAssigned'),
  );
  static const systemAssignedUserAssigned = FirewallPolicyType._(
    TfArgLiteral('SystemAssigned, UserAssigned'),
  );

  static const List<FirewallPolicyType> values = [
    userAssigned,
    systemAssigned,
    systemAssignedUserAssigned,
  ];
}

/// Typed helper for the `insights` block of
/// `azurerm_firewall_policy` (derived from provider schema).
@immutable
final class FirewallPolicyInsights {
  const FirewallPolicyInsights({
    required this.defaultLogAnalyticsWorkspaceId,
    required this.enabled,
    this.retentionInDays,
    this.logAnalyticsWorkspace,
  });

  final RefTo<AzurermLogAnalyticsWorkspace> defaultLogAnalyticsWorkspaceId;

  final TfArg<bool> enabled;

  final TfArg<num>? retentionInDays;

  final List<FirewallPolicyLogAnalyticsWorkspace>? logAnalyticsWorkspace;

  @internal
  Map<String, Object?> encode() => {
    'default_log_analytics_workspace_id': defaultLogAnalyticsWorkspaceId
        .encodeAs('id')
        .toTfJson(),
    'enabled': enabled.toTfJson(),
    'retention_in_days': ?retentionInDays?.toTfJson(),
    if (logAnalyticsWorkspace != null)
      'log_analytics_workspace': [
        for (final e in logAnalyticsWorkspace!) e.encode(),
      ],
  };
}

/// Typed helper for the `insights.log_analytics_workspace` block of
/// `azurerm_firewall_policy` (derived from provider schema).
@immutable
final class FirewallPolicyLogAnalyticsWorkspace {
  const FirewallPolicyLogAnalyticsWorkspace({
    required this.firewallLocation,
    required this.id,
  });

  final TfArg<String> firewallLocation;

  final RefTo<AzurermLogAnalyticsWorkspace> id;

  @internal
  Map<String, Object?> encode() => {
    'firewall_location': firewallLocation.toTfJson(),
    'id': id.encodeAs('id').toTfJson(),
  };
}

/// Typed helper for the `intrusion_detection` block of
/// `azurerm_firewall_policy` (derived from provider schema).
@immutable
final class FirewallPolicyIntrusionDetection {
  const FirewallPolicyIntrusionDetection({
    this.mode,
    this.privateRanges,
    this.signatureOverrides,
    this.trafficBypass,
  });

  final FirewallPolicyMode? mode;

  final TfArg<List<String>>? privateRanges;

  final List<FirewallPolicySignatureOverrides>? signatureOverrides;

  final List<FirewallPolicyTrafficBypass>? trafficBypass;

  @internal
  Map<String, Object?> encode() => {
    'mode': ?mode?.toTfJson(),
    'private_ranges': ?privateRanges?.toTfJson(),
    if (signatureOverrides != null)
      'signature_overrides': [for (final e in signatureOverrides!) e.encode()],
    if (trafficBypass != null)
      'traffic_bypass': [for (final e in trafficBypass!) e.encode()],
  };
}

/// `mode` — derived from the provider schema description.
extension type const FirewallPolicyMode._(TfArg<String> _)
    implements TfArg<String> {
  FirewallPolicyMode.variable(String name) : this._(TfArg.variable(name));
  FirewallPolicyMode.expression(String template)
    : this._(TfArg.expression(template));
  const FirewallPolicyMode.arg(TfArg<String> arg) : this._(arg);

  static const alert = FirewallPolicyMode._(TfArgLiteral('Alert'));
  static const deny = FirewallPolicyMode._(TfArgLiteral('Deny'));
  static const off = FirewallPolicyMode._(TfArgLiteral('Off'));

  static const List<FirewallPolicyMode> values = [alert, deny, off];
}

/// Typed helper for the `intrusion_detection.signature_overrides` block of
/// `azurerm_firewall_policy` (derived from provider schema).
@immutable
final class FirewallPolicySignatureOverrides {
  const FirewallPolicySignatureOverrides({this.id, this.state});

  final TfArg<String>? id;

  final FirewallPolicyState? state;

  @internal
  Map<String, Object?> encode() => {
    'id': ?id?.toTfJson(),
    'state': ?state?.toTfJson(),
  };
}

/// `state` — derived from the provider schema description.
extension type const FirewallPolicyState._(TfArg<String> _)
    implements TfArg<String> {
  FirewallPolicyState.variable(String name) : this._(TfArg.variable(name));
  FirewallPolicyState.expression(String template)
    : this._(TfArg.expression(template));
  const FirewallPolicyState.arg(TfArg<String> arg) : this._(arg);

  static const alert = FirewallPolicyState._(TfArgLiteral('Alert'));
  static const deny = FirewallPolicyState._(TfArgLiteral('Deny'));
  static const off = FirewallPolicyState._(TfArgLiteral('Off'));

  static const List<FirewallPolicyState> values = [alert, deny, off];
}

/// Typed helper for the `intrusion_detection.traffic_bypass` block of
/// `azurerm_firewall_policy` (derived from provider schema).
@immutable
final class FirewallPolicyTrafficBypass {
  const FirewallPolicyTrafficBypass({
    this.description,
    this.destinationAddresses,
    this.destinationIpGroups,
    this.destinationPorts,
    required this.name,
    required this.protocol,
    this.sourceAddresses,
    this.sourceIpGroups,
  });

  final TfArg<String>? description;

  final TfArg<List<String>>? destinationAddresses;

  final TfArg<List<RefTo<AzurermIpGroup>>>? destinationIpGroups;

  final TfArg<List<String>>? destinationPorts;

  final TfArg<String> name;

  final FirewallPolicyProtocol protocol;

  final TfArg<List<String>>? sourceAddresses;

  final TfArg<List<RefTo<AzurermIpGroup>>>? sourceIpGroups;

  @internal
  Map<String, Object?> encode() => {
    'description': ?description?.toTfJson(),
    'destination_addresses': ?destinationAddresses?.toTfJson(),
    'destination_ip_groups': ?destinationIpGroups?.encodeAs('id').toTfJson(),
    'destination_ports': ?destinationPorts?.toTfJson(),
    'name': name.toTfJson(),
    'protocol': protocol.toTfJson(),
    'source_addresses': ?sourceAddresses?.toTfJson(),
    'source_ip_groups': ?sourceIpGroups?.encodeAs('id').toTfJson(),
  };
}

/// `protocol` — derived from the provider schema description.
extension type const FirewallPolicyProtocol._(TfArg<String> _)
    implements TfArg<String> {
  FirewallPolicyProtocol.variable(String name) : this._(TfArg.variable(name));
  FirewallPolicyProtocol.expression(String template)
    : this._(TfArg.expression(template));
  const FirewallPolicyProtocol.arg(TfArg<String> arg) : this._(arg);

  static const any = FirewallPolicyProtocol._(TfArgLiteral('ANY'));
  static const icmp = FirewallPolicyProtocol._(TfArgLiteral('ICMP'));
  static const tcp = FirewallPolicyProtocol._(TfArgLiteral('TCP'));
  static const udp = FirewallPolicyProtocol._(TfArgLiteral('UDP'));

  static const List<FirewallPolicyProtocol> values = [any, icmp, tcp, udp];
}

/// Typed helper for the `threat_intelligence_allowlist` block of
/// `azurerm_firewall_policy` (derived from provider schema).
@immutable
final class FirewallPolicyThreatIntelligenceAllowlist {
  const FirewallPolicyThreatIntelligenceAllowlist({
    this.fqdns,
    this.ipAddresses,
  });

  final TfArg<List<String>>? fqdns;

  final TfArg<List<String>>? ipAddresses;

  @internal
  Map<String, Object?> encode() => {
    'fqdns': ?fqdns?.toTfJson(),
    'ip_addresses': ?ipAddresses?.toTfJson(),
  };
}

/// Typed helper for the `tls_certificate` block of
/// `azurerm_firewall_policy` (derived from provider schema).
@immutable
final class FirewallPolicyTlsCertificate {
  const FirewallPolicyTlsCertificate({
    required this.keyVaultSecretId,
    required this.name,
  });

  final TfArg<String> keyVaultSecretId;

  final TfArg<String> name;

  @internal
  Map<String, Object?> encode() => {
    'key_vault_secret_id': keyVaultSecretId.toTfJson(),
    'name': name.toTfJson(),
  };
}

/// Factory wrapper for `azurerm_firewall_policy`.
///
/// Manages a Firewall Policy.
final class AzurermFirewallPolicy extends Resource {
  AzurermFirewallPolicy(
    super.localName, {
    TfArg<bool>? autoLearnPrivateRangesEnabled,
    TfArg<String>? basePolicyId,
    required TfArg<String> location,
    required TfArg<String> name,
    TfArg<List<String>>? privateIpRanges,
    required RefTo<AzurermResourceGroup> resourceGroupName,
    FirewallPolicySku? sku,
    TfArg<bool>? sqlRedirectAllowed,
    TfArg<Map<String, String>>? tags,
    FirewallPolicyThreatIntelligenceMode? threatIntelligenceMode,
    FirewallPolicyDns? dns,
    FirewallPolicyExplicitProxy? explicitProxy,
    FirewallPolicyIdentity? identity,
    FirewallPolicyInsights? insights,
    FirewallPolicyIntrusionDetection? intrusionDetection,
    FirewallPolicyThreatIntelligenceAllowlist? threatIntelligenceAllowlist,
    FirewallPolicyTlsCertificate? tlsCertificate,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'auto_learn_private_ranges_enabled': ?autoLearnPrivateRangesEnabled,
           'base_policy_id': ?basePolicyId,
           'location': location,
           'name': name,
           'private_ip_ranges': ?privateIpRanges,
           'resource_group_name': resourceGroupName.encodeAs('name'),
           'sku': ?sku,
           'sql_redirect_allowed': ?sqlRedirectAllowed,
           'tags': ?tags,
           'threat_intelligence_mode': ?threatIntelligenceMode,
           if (dns != null) 'dns': TfArg.literal(dns.encode()),
           if (explicitProxy != null)
             'explicit_proxy': TfArg.literal(explicitProxy.encode()),
           if (identity != null) 'identity': TfArg.literal(identity.encode()),
           if (insights != null) 'insights': TfArg.literal(insights.encode()),
           if (intrusionDetection != null)
             'intrusion_detection': TfArg.literal(intrusionDetection.encode()),
           if (threatIntelligenceAllowlist != null)
             'threat_intelligence_allowlist': TfArg.literal(
               threatIntelligenceAllowlist.encode(),
             ),
           if (tlsCertificate != null)
             'tls_certificate': TfArg.literal(tlsCertificate.encode()),
         },
       );

  static const String tfType = 'azurerm_firewall_policy';

  @override
  Set<String> get sensitiveFields => _azurermFirewallPolicySensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermFirewallPolicy>`.
  RefTo<AzurermFirewallPolicy> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `child_policies` attribute.
  TfRef<List<String>> get childPolicies =>
      TfRef.attribute<List<String>>(this, 'child_policies');

  /// Reference to `firewalls` attribute.
  TfRef<List<String>> get firewalls =>
      TfRef.attribute<List<String>>(this, 'firewalls');

  /// Reference to `rule_collection_groups` attribute.
  TfRef<List<String>> get ruleCollectionGroups =>
      TfRef.attribute<List<String>>(this, 'rule_collection_groups');

  /// Reference to `auto_learn_private_ranges_enabled` attribute.
  TfRef<bool> get autoLearnPrivateRangesEnabled =>
      TfRef.attribute<bool>(this, 'auto_learn_private_ranges_enabled');

  /// Reference to `base_policy_id` attribute.
  TfRef<String> get basePolicyId =>
      TfRef.attribute<String>(this, 'base_policy_id');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `private_ip_ranges` attribute.
  TfRef<List<String>> get privateIpRanges =>
      TfRef.attribute<List<String>>(this, 'private_ip_ranges');

  /// Reference to `resource_group_name` attribute.
  TfRef<String> get resourceGroupName =>
      TfRef.attribute<String>(this, 'resource_group_name');

  /// Reference to `sku` attribute.
  TfRef<String> get sku => TfRef.attribute<String>(this, 'sku');

  /// Reference to `sql_redirect_allowed` attribute.
  TfRef<bool> get sqlRedirectAllowed =>
      TfRef.attribute<bool>(this, 'sql_redirect_allowed');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');

  /// Reference to `threat_intelligence_mode` attribute.
  TfRef<String> get threatIntelligenceMode =>
      TfRef.attribute<String>(this, 'threat_intelligence_mode');
}
