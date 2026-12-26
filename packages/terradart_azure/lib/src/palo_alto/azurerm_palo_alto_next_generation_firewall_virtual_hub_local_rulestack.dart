// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../network/azurerm_public_ip.dart' show AzurermPublicIp;
import '../palo_alto/azurerm_palo_alto_local_rulestack.dart'
    show AzurermPaloAltoLocalRulestack;
import '../palo_alto/azurerm_palo_alto_virtual_network_appliance.dart'
    show AzurermPaloAltoVirtualNetworkAppliance;
import '../resource/azurerm_resource_group.dart' show AzurermResourceGroup;
import '../virtual_wan/azurerm_virtual_hub.dart' show AzurermVirtualHub;

/// Sensitive field paths for `azurerm_palo_alto_next_generation_firewall_virtual_hub_local_rulestack`.
const Set<String>
_azurermPaloAltoNextGenerationFirewallVirtualHubLocalRulestackSensitive =
    <String>{};

/// Typed helper for the `destination_nat` block of
/// `azurerm_palo_alto_next_generation_firewall_virtual_hub_local_rulestack` (derived from provider schema).
@immutable
final class PaloAltoNextGenerationFirewallVirtualHubLocalRulestackDestinationNat {
  const PaloAltoNextGenerationFirewallVirtualHubLocalRulestackDestinationNat({
    required this.name,
    required this.protocol,
    this.backendConfig,
    this.frontendConfig,
  });

  final TfArg<String> name;

  final PaloAltoNextGenerationFirewallVirtualHubLocalRulestackProtocol protocol;

  final PaloAltoNextGenerationFirewallVirtualHubLocalRulestackBackendConfig?
  backendConfig;

  final PaloAltoNextGenerationFirewallVirtualHubLocalRulestackFrontendConfig?
  frontendConfig;

  @internal
  Map<String, Object?> encode() => {
    'name': name.toTfJson(),
    'protocol': protocol.toTfJson(),
    'backend_config': ?backendConfig?.encode(),
    'frontend_config': ?frontendConfig?.encode(),
  };
}

/// `protocol` — derived from the provider schema description.
extension type const PaloAltoNextGenerationFirewallVirtualHubLocalRulestackProtocol._(
  TfArg<String> _
)
    implements TfArg<String> {
  PaloAltoNextGenerationFirewallVirtualHubLocalRulestackProtocol.variable(
    String name,
  ) : this._(TfArg.variable(name));
  PaloAltoNextGenerationFirewallVirtualHubLocalRulestackProtocol.expression(
    String template,
  ) : this._(TfArg.expression(template));
  const PaloAltoNextGenerationFirewallVirtualHubLocalRulestackProtocol.arg(
    TfArg<String> arg,
  ) : this._(arg);

  static const tcp =
      PaloAltoNextGenerationFirewallVirtualHubLocalRulestackProtocol._(
        TfArgLiteral('TCP'),
      );
  static const udp =
      PaloAltoNextGenerationFirewallVirtualHubLocalRulestackProtocol._(
        TfArgLiteral('UDP'),
      );

  static const List<
    PaloAltoNextGenerationFirewallVirtualHubLocalRulestackProtocol
  >
  values = [tcp, udp];
}

/// Typed helper for the `destination_nat.backend_config` block of
/// `azurerm_palo_alto_next_generation_firewall_virtual_hub_local_rulestack` (derived from provider schema).
@immutable
final class PaloAltoNextGenerationFirewallVirtualHubLocalRulestackBackendConfig {
  const PaloAltoNextGenerationFirewallVirtualHubLocalRulestackBackendConfig({
    required this.port,
    required this.publicIpAddress,
  });

  final TfArg<num> port;

  final TfArg<String> publicIpAddress;

  @internal
  Map<String, Object?> encode() => {
    'port': port.toTfJson(),
    'public_ip_address': publicIpAddress.toTfJson(),
  };
}

/// Typed helper for the `destination_nat.frontend_config` block of
/// `azurerm_palo_alto_next_generation_firewall_virtual_hub_local_rulestack` (derived from provider schema).
@immutable
final class PaloAltoNextGenerationFirewallVirtualHubLocalRulestackFrontendConfig {
  const PaloAltoNextGenerationFirewallVirtualHubLocalRulestackFrontendConfig({
    required this.port,
    required this.publicIpAddressId,
  });

  final TfArg<num> port;

  final RefTo<AzurermPublicIp> publicIpAddressId;

  @internal
  Map<String, Object?> encode() => {
    'port': port.toTfJson(),
    'public_ip_address_id': publicIpAddressId.encodeAs('id').toTfJson(),
  };
}

/// At most one of `dns_servers`, `use_azure_dns` on the `dns_settings` block of `azurerm_palo_alto_next_generation_firewall_virtual_hub_local_rulestack`: the provider rejects
/// more than one, so each variant sets one of them and a
/// null choice sets none.
///
/// Pick one with a dot shorthand: `.dnsServers(...)`.
sealed class PaloAltoNextGenerationFirewallVirtualHubLocalRulestackDnsSettings {
  const PaloAltoNextGenerationFirewallVirtualHubLocalRulestackDnsSettings();

  /// Sets `dns_servers`.
  const factory PaloAltoNextGenerationFirewallVirtualHubLocalRulestackDnsSettings.dnsServers(
    TfArg<List<String>> dnsServers,
  ) = PaloAltoNextGenerationFirewallVirtualHubLocalRulestackDnsSettingsDnsServers;

  /// Sets `use_azure_dns`.
  const factory PaloAltoNextGenerationFirewallVirtualHubLocalRulestackDnsSettings.useAzureDns(
    TfArg<bool> useAzureDns,
  ) = PaloAltoNextGenerationFirewallVirtualHubLocalRulestackDnsSettingsUseAzureDns;

  /// The Terraform argument this choice sets.
  @internal
  String get blockKey;

  @internal
  Map<String, Object?> encode();
}

/// The [PaloAltoNextGenerationFirewallVirtualHubLocalRulestackDnsSettings.dnsServers] choice: sets `dns_servers`.
final class PaloAltoNextGenerationFirewallVirtualHubLocalRulestackDnsSettingsDnsServers
    extends PaloAltoNextGenerationFirewallVirtualHubLocalRulestackDnsSettings {
  const PaloAltoNextGenerationFirewallVirtualHubLocalRulestackDnsSettingsDnsServers(
    this.dnsServers,
  );

  final TfArg<List<String>> dnsServers;

  @internal
  @override
  String get blockKey => 'dns_servers';

  @internal
  @override
  Map<String, Object?> encode() => {'dns_servers': dnsServers.toTfJson()};
}

/// The [PaloAltoNextGenerationFirewallVirtualHubLocalRulestackDnsSettings.useAzureDns] choice: sets `use_azure_dns`.
final class PaloAltoNextGenerationFirewallVirtualHubLocalRulestackDnsSettingsUseAzureDns
    extends PaloAltoNextGenerationFirewallVirtualHubLocalRulestackDnsSettings {
  const PaloAltoNextGenerationFirewallVirtualHubLocalRulestackDnsSettingsUseAzureDns(
    this.useAzureDns,
  );

  final TfArg<bool> useAzureDns;

  @internal
  @override
  String get blockKey => 'use_azure_dns';

  @internal
  @override
  Map<String, Object?> encode() => {'use_azure_dns': useAzureDns.toTfJson()};
}

/// Typed helper for the `network_profile` block of
/// `azurerm_palo_alto_next_generation_firewall_virtual_hub_local_rulestack` (derived from provider schema).
@immutable
final class PaloAltoNextGenerationFirewallVirtualHubLocalRulestackNetworkProfile {
  const PaloAltoNextGenerationFirewallVirtualHubLocalRulestackNetworkProfile({
    this.egressNatIpAddressIds,
    required this.networkVirtualApplianceId,
    required this.publicIpAddressIds,
    this.trustedAddressRanges,
    required this.virtualHubId,
  });

  final TfArg<List<RefTo<AzurermPublicIp>>>? egressNatIpAddressIds;

  final RefTo<AzurermPaloAltoVirtualNetworkAppliance> networkVirtualApplianceId;

  final TfArg<List<RefTo<AzurermPublicIp>>> publicIpAddressIds;

  final TfArg<List<String>>? trustedAddressRanges;

  final RefTo<AzurermVirtualHub> virtualHubId;

  @internal
  Map<String, Object?> encode() => {
    'egress_nat_ip_address_ids': ?egressNatIpAddressIds
        ?.encodeAs('id')
        .toTfJson(),
    'network_virtual_appliance_id': networkVirtualApplianceId
        .encodeAs('id')
        .toTfJson(),
    'public_ip_address_ids': publicIpAddressIds.encodeAs('id').toTfJson(),
    'trusted_address_ranges': ?trustedAddressRanges?.toTfJson(),
    'virtual_hub_id': virtualHubId.encodeAs('id').toTfJson(),
  };
}

/// Factory wrapper for `azurerm_palo_alto_next_generation_firewall_virtual_hub_local_rulestack`.
final class AzurermPaloAltoNextGenerationFirewallVirtualHubLocalRulestack
    extends Resource {
  AzurermPaloAltoNextGenerationFirewallVirtualHubLocalRulestack(
    super.localName, {
    TfArg<String>? marketplaceOfferId,
    required TfArg<String> name,
    TfArg<String>? planId,
    required RefTo<AzurermResourceGroup> resourceGroupName,
    required RefTo<AzurermPaloAltoLocalRulestack> rulestackId,
    TfArg<Map<String, String>>? tags,
    List<PaloAltoNextGenerationFirewallVirtualHubLocalRulestackDestinationNat>?
    destinationNat,
    PaloAltoNextGenerationFirewallVirtualHubLocalRulestackDnsSettings?
    dnsSettings,
    required PaloAltoNextGenerationFirewallVirtualHubLocalRulestackNetworkProfile
    networkProfile,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'marketplace_offer_id': ?marketplaceOfferId,
           'name': name,
           'plan_id': ?planId,
           'resource_group_name': resourceGroupName.encodeAs('name'),
           'rulestack_id': rulestackId.encodeAs('id'),
           'tags': ?tags,
           if (destinationNat != null)
             'destination_nat': TfArg.literal([
               for (final e in destinationNat) e.encode(),
             ]),
           if (dnsSettings != null)
             'dns_settings': TfArg.literal(dnsSettings.encode()),
           'network_profile': TfArg.literal(networkProfile.encode()),
         },
       );

  static const String tfType =
      'azurerm_palo_alto_next_generation_firewall_virtual_hub_local_rulestack';

  @override
  Set<String> get sensitiveFields =>
      _azurermPaloAltoNextGenerationFirewallVirtualHubLocalRulestackSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermPaloAltoNextGenerationFirewallVirtualHubLocalRulestack>`.
  RefTo<AzurermPaloAltoNextGenerationFirewallVirtualHubLocalRulestack>
  get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `marketplace_offer_id` attribute.
  TfRef<String> get marketplaceOfferId =>
      TfRef.attribute<String>(this, 'marketplace_offer_id');

  /// Reference to `plan_id` attribute.
  TfRef<String> get planId => TfRef.attribute<String>(this, 'plan_id');

  /// Reference to `resource_group_name` attribute.
  TfRef<String> get resourceGroupName =>
      TfRef.attribute<String>(this, 'resource_group_name');

  /// Reference to `rulestack_id` attribute.
  TfRef<String> get rulestackId =>
      TfRef.attribute<String>(this, 'rulestack_id');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');
}
