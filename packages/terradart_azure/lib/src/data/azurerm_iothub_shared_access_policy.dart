// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../iothub/azurerm_iothub.dart' show AzurermIothub;
import '../iothub/azurerm_iothub_shared_access_policy.dart';
import '../resource/azurerm_resource_group.dart' show AzurermResourceGroup;

/// Sensitive field paths for `azurerm_iothub_shared_access_policy`.
const Set<String> _azurermIothubSharedAccessPolicySensitive = <String>{
  'primary_connection_string',
  'primary_key',
  'secondary_connection_string',
  'secondary_key',
};

/// Factory wrapper for `azurerm_iothub_shared_access_policy`.
///
/// Use this data source to access information about an existing IotHub Shared
/// Access Policy.
final class DataAzurermIothubSharedAccessPolicy extends Data {
  DataAzurermIothubSharedAccessPolicy(
    super.localName, {
    required RefTo<AzurermIothub> iothubName,
    required TfArg<String> name,
    required RefTo<AzurermResourceGroup> resourceGroupName,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'iothub_name': iothubName.encodeAs('name'),
           'name': name,
           'resource_group_name': resourceGroupName.encodeAs('name'),
         },
       );

  static const String tfType = 'azurerm_iothub_shared_access_policy';

  @override
  Set<String> get sensitiveFields => _azurermIothubSharedAccessPolicySensitive;

  /// A reference to the `azurerm_iothub_shared_access_policy` this data source reads, for
  /// arguments typed `RefTo<AzurermIothubSharedAccessPolicy>`.
  RefTo<AzurermIothubSharedAccessPolicy> get ref =>
      refAs<AzurermIothubSharedAccessPolicy>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `primary_connection_string` attribute.
  TfRef<String> get primaryConnectionString =>
      TfRef.attribute<String>(this, 'primary_connection_string');

  /// Reference to `primary_key` attribute.
  TfRef<String> get primaryKey => TfRef.attribute<String>(this, 'primary_key');

  /// Reference to `secondary_connection_string` attribute.
  TfRef<String> get secondaryConnectionString =>
      TfRef.attribute<String>(this, 'secondary_connection_string');

  /// Reference to `secondary_key` attribute.
  TfRef<String> get secondaryKey =>
      TfRef.attribute<String>(this, 'secondary_key');

  /// Reference to `iothub_name` attribute.
  TfRef<String> get iothubName => TfRef.attribute<String>(this, 'iothub_name');

  /// Reference to `resource_group_name` attribute.
  TfRef<String> get resourceGroupName =>
      TfRef.attribute<String>(this, 'resource_group_name');
}
