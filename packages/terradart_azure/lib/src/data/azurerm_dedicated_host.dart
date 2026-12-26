// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../compute/azurerm_dedicated_host.dart';
import '../compute/azurerm_dedicated_host_group.dart'
    show AzurermDedicatedHostGroup;
import '../resource/azurerm_resource_group.dart' show AzurermResourceGroup;

/// Sensitive field paths for `azurerm_dedicated_host`.
const Set<String> _azurermDedicatedHostSensitive = <String>{};

/// Factory wrapper for `azurerm_dedicated_host`.
///
/// Use this data source to access information about an existing Dedicated Host.
final class DataAzurermDedicatedHost extends Data {
  DataAzurermDedicatedHost(
    super.localName, {
    required RefTo<AzurermDedicatedHostGroup> dedicatedHostGroupName,
    required TfArg<String> name,
    required RefTo<AzurermResourceGroup> resourceGroupName,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'dedicated_host_group_name': dedicatedHostGroupName.encodeAs('name'),
           'name': name,
           'resource_group_name': resourceGroupName.encodeAs('name'),
         },
       );

  static const String tfType = 'azurerm_dedicated_host';

  @override
  Set<String> get sensitiveFields => _azurermDedicatedHostSensitive;

  /// A reference to the `azurerm_dedicated_host` this data source reads, for
  /// arguments typed `RefTo<AzurermDedicatedHost>`.
  RefTo<AzurermDedicatedHost> get ref => refAs<AzurermDedicatedHost>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');

  /// Reference to `dedicated_host_group_name` attribute.
  TfRef<String> get dedicatedHostGroupName =>
      TfRef.attribute<String>(this, 'dedicated_host_group_name');

  /// Reference to `resource_group_name` attribute.
  TfRef<String> get resourceGroupName =>
      TfRef.attribute<String>(this, 'resource_group_name');
}
