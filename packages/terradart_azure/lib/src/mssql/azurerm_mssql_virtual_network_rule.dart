// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../mssql/azurerm_mssql_server.dart' show AzurermMssqlServer;
import '../subnet/azurerm_subnet.dart' show AzurermSubnet;

/// Sensitive field paths for `azurerm_mssql_virtual_network_rule`.
const Set<String> _azurermMssqlVirtualNetworkRuleSensitive = <String>{};

/// Factory wrapper for `azurerm_mssql_virtual_network_rule`.
///
/// Allows you to manage rules for allowing traffic between an Azure SQL server
/// and a subnet of a Virtual Network.
final class AzurermMssqlVirtualNetworkRule extends Resource {
  AzurermMssqlVirtualNetworkRule(
    super.localName, {
    TfArg<bool>? ignoreMissingVnetServiceEndpoint,
    required TfArg<String> name,
    required RefTo<AzurermMssqlServer> serverId,
    required RefTo<AzurermSubnet> subnetId,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'ignore_missing_vnet_service_endpoint':
               ?ignoreMissingVnetServiceEndpoint,
           'name': name,
           'server_id': serverId.encodeAs('id'),
           'subnet_id': subnetId.encodeAs('id'),
         },
       );

  static const String tfType = 'azurerm_mssql_virtual_network_rule';

  @override
  Set<String> get sensitiveFields => _azurermMssqlVirtualNetworkRuleSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermMssqlVirtualNetworkRule>`.
  RefTo<AzurermMssqlVirtualNetworkRule> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `ignore_missing_vnet_service_endpoint` attribute.
  TfRef<bool> get ignoreMissingVnetServiceEndpoint =>
      TfRef.attribute<bool>(this, 'ignore_missing_vnet_service_endpoint');

  /// Reference to `server_id` attribute.
  TfRef<String> get serverId => TfRef.attribute<String>(this, 'server_id');

  /// Reference to `subnet_id` attribute.
  TfRef<String> get subnetId => TfRef.attribute<String>(this, 'subnet_id');
}
