// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
// ignore_for_file: prefer_relative_imports
import 'package:terradart_core/terradart_core.dart';
import '../vpn/azurerm_vpn_gateway.dart';
import '../resource/azurerm_resource_group.dart' show AzurermResourceGroup;

/// Sensitive field paths for `azurerm_vpn_gateway`.
const Set<String> _azurermVpnGatewaySensitive = <String>{};

/// Factory wrapper for `azurerm_vpn_gateway`.
///
/// Use this data source to access information about an existing VPN Gateway
/// within a Virtual Hub.
final class DataAzurermVpnGateway extends Data {
  static const String tfType = 'azurerm_vpn_gateway';

  DataAzurermVpnGateway(
    super.localName, {
    required TfArg<String> name,
    required RefTo<AzurermResourceGroup> resourceGroupName,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'name': name,
           'resource_group_name': resourceGroupName.encodeAs('name'),
         },
       );

  @override
  Set<String> get sensitiveFields => _azurermVpnGatewaySensitive;

  /// A reference to the `azurerm_vpn_gateway` this data source reads, for
  /// arguments typed `RefTo<AzurermVpnGateway>`.
  RefTo<AzurermVpnGateway> get ref =>
      RefTo.read(this); // ignore: invalid_use_of_internal_member

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `bgp_settings` attribute.
  TfRef<List<Map<String, Object?>>> get bgpSettings =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'bgp_settings');

  /// Reference to `ip_configuration` attribute.
  TfRef<List<Map<String, Object?>>> get ipConfiguration =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'ip_configuration');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `scale_unit` attribute.
  TfRef<num> get scaleUnit => TfRef.attribute<num>(this, 'scale_unit');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');

  /// Reference to `virtual_hub_id` attribute.
  TfRef<String> get virtualHubId =>
      TfRef.attribute<String>(this, 'virtual_hub_id');

  /// Reference to `resource_group_name` attribute.
  TfRef<String> get resourceGroupName =>
      TfRef.attribute<String>(this, 'resource_group_name');
}
