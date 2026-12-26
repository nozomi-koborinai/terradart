// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../network/azurerm_public_ip.dart' show AzurermPublicIp;
import '../palo_alto/azurerm_palo_alto_virtual_network_appliance.dart'
    show AzurermPaloAltoVirtualNetworkAppliance;
import '../resource/azurerm_resource_group.dart' show AzurermResourceGroup;
import '../virtual_wan/azurerm_virtual_hub.dart' show AzurermVirtualHub;

/// Sensitive field paths for `azurerm_palo_alto_next_generation_firewall_virtual_hub_panorama`.
const Set<String>
_azurermPaloAltoNextGenerationFirewallVirtualHubPanoramaSensitive = <String>{};

/// Typed helper for the `destination_nat` block of
/// `azurerm_palo_alto_next_generation_firewall_virtual_hub_panorama` (derived from provider schema).
@immutable
final class PaloAltoNextGenerationFirewallVirtualHubPanoramaDestinationNat {
  const PaloAltoNextGenerationFirewallVirtualHubPanoramaDestinationNat({
    required this.name,
    required this.protocol,
    this.backendConfig,
    this.frontendConfig,
  });

  final TfArg<String> name;

  final PaloAltoNextGenerationFirewallVirtualHubPanoramaProtocol protocol;

  final PaloAltoNextGenerationFirewallVirtualHubPanoramaBackendConfig?
  backendConfig;

  final PaloAltoNextGenerationFirewallVirtualHubPanoramaFrontendConfig?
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
extension type const PaloAltoNextGenerationFirewallVirtualHubPanoramaProtocol._(
  TfArg<String> _
)
    implements TfArg<String> {
  PaloAltoNextGenerationFirewallVirtualHubPanoramaProtocol.variable(String name)
    : this._(TfArg.variable(name));
  PaloAltoNextGenerationFirewallVirtualHubPanoramaProtocol.expression(
    String template,
  ) : this._(TfArg.expression(template));
  const PaloAltoNextGenerationFirewallVirtualHubPanoramaProtocol.arg(
    TfArg<String> arg,
  ) : this._(arg);

  static const tcp = PaloAltoNextGenerationFirewallVirtualHubPanoramaProtocol._(
    TfArgLiteral('TCP'),
  );
  static const udp = PaloAltoNextGenerationFirewallVirtualHubPanoramaProtocol._(
    TfArgLiteral('UDP'),
  );

  static const List<PaloAltoNextGenerationFirewallVirtualHubPanoramaProtocol>
  values = [tcp, udp];
}

/// Typed helper for the `destination_nat.backend_config` block of
/// `azurerm_palo_alto_next_generation_firewall_virtual_hub_panorama` (derived from provider schema).
@immutable
final class PaloAltoNextGenerationFirewallVirtualHubPanoramaBackendConfig {
  const PaloAltoNextGenerationFirewallVirtualHubPanoramaBackendConfig({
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
/// `azurerm_palo_alto_next_generation_firewall_virtual_hub_panorama` (derived from provider schema).
@immutable
final class PaloAltoNextGenerationFirewallVirtualHubPanoramaFrontendConfig {
  const PaloAltoNextGenerationFirewallVirtualHubPanoramaFrontendConfig({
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

/// At most one of `dns_servers`, `use_azure_dns` on the `dns_settings` block of `azurerm_palo_alto_next_generation_firewall_virtual_hub_panorama`: the provider rejects
/// more than one, so each variant sets one of them and a
/// null choice sets none.
///
/// Pick one with a dot shorthand: `.dnsServers(...)`.
sealed class PaloAltoNextGenerationFirewallVirtualHubPanoramaDnsSettings {
  const PaloAltoNextGenerationFirewallVirtualHubPanoramaDnsSettings();

  /// Sets `dns_servers`.
  const factory PaloAltoNextGenerationFirewallVirtualHubPanoramaDnsSettings.dnsServers(
    TfArg<List<String>> dnsServers,
  ) = PaloAltoNextGenerationFirewallVirtualHubPanoramaDnsSettingsDnsServers;

  /// Sets `use_azure_dns`.
  const factory PaloAltoNextGenerationFirewallVirtualHubPanoramaDnsSettings.useAzureDns(
    TfArg<bool> useAzureDns,
  ) = PaloAltoNextGenerationFirewallVirtualHubPanoramaDnsSettingsUseAzureDns;

  /// The Terraform argument this choice sets.
  @internal
  String get blockKey;

  @internal
  Map<String, Object?> encode();
}

/// The [PaloAltoNextGenerationFirewallVirtualHubPanoramaDnsSettings.dnsServers] choice: sets `dns_servers`.
final class PaloAltoNextGenerationFirewallVirtualHubPanoramaDnsSettingsDnsServers
    extends PaloAltoNextGenerationFirewallVirtualHubPanoramaDnsSettings {
  const PaloAltoNextGenerationFirewallVirtualHubPanoramaDnsSettingsDnsServers(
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

/// The [PaloAltoNextGenerationFirewallVirtualHubPanoramaDnsSettings.useAzureDns] choice: sets `use_azure_dns`.
final class PaloAltoNextGenerationFirewallVirtualHubPanoramaDnsSettingsUseAzureDns
    extends PaloAltoNextGenerationFirewallVirtualHubPanoramaDnsSettings {
  const PaloAltoNextGenerationFirewallVirtualHubPanoramaDnsSettingsUseAzureDns(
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
/// `azurerm_palo_alto_next_generation_firewall_virtual_hub_panorama` (derived from provider schema).
@immutable
final class PaloAltoNextGenerationFirewallVirtualHubPanoramaNetworkProfile {
  const PaloAltoNextGenerationFirewallVirtualHubPanoramaNetworkProfile({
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

/// Factory wrapper for `azurerm_palo_alto_next_generation_firewall_virtual_hub_panorama`.
final class AzurermPaloAltoNextGenerationFirewallVirtualHubPanorama
    extends Resource {
  AzurermPaloAltoNextGenerationFirewallVirtualHubPanorama(
    super.localName, {
    required TfArg<String> location,
    TfArg<String>? marketplaceOfferId,
    required TfArg<String> name,
    required TfArg<String> panoramaBase64Config,
    TfArg<String>? planId,
    required RefTo<AzurermResourceGroup> resourceGroupName,
    TfArg<Map<String, String>>? tags,
    List<PaloAltoNextGenerationFirewallVirtualHubPanoramaDestinationNat>?
    destinationNat,
    PaloAltoNextGenerationFirewallVirtualHubPanoramaDnsSettings? dnsSettings,
    required PaloAltoNextGenerationFirewallVirtualHubPanoramaNetworkProfile
    networkProfile,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'location': location,
           'marketplace_offer_id': ?marketplaceOfferId,
           'name': name,
           'panorama_base64_config': panoramaBase64Config,
           'plan_id': ?planId,
           'resource_group_name': resourceGroupName.encodeAs('name'),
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
      'azurerm_palo_alto_next_generation_firewall_virtual_hub_panorama';

  @override
  Set<String> get sensitiveFields =>
      _azurermPaloAltoNextGenerationFirewallVirtualHubPanoramaSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermPaloAltoNextGenerationFirewallVirtualHubPanorama>`.
  RefTo<AzurermPaloAltoNextGenerationFirewallVirtualHubPanorama> get ref =>
      RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `panorama` attribute.
  TfRef<List<Map<String, Object?>>> get panorama =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'panorama');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `marketplace_offer_id` attribute.
  TfRef<String> get marketplaceOfferId =>
      TfRef.attribute<String>(this, 'marketplace_offer_id');

  /// Reference to `panorama_base64_config` attribute.
  TfRef<String> get panoramaBase64Config =>
      TfRef.attribute<String>(this, 'panorama_base64_config');

  /// Reference to `plan_id` attribute.
  TfRef<String> get planId => TfRef.attribute<String>(this, 'plan_id');

  /// Reference to `resource_group_name` attribute.
  TfRef<String> get resourceGroupName =>
      TfRef.attribute<String>(this, 'resource_group_name');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');
}
