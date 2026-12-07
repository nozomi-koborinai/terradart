// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
// ignore_for_file: prefer_relative_imports
import 'package:terradart_core/terradart_core.dart';
import '../site_recovery/azurerm_site_recovery_fabric.dart';
import '../resource/azurerm_resource_group.dart' show AzurermResourceGroup;

/// Sensitive field paths for `azurerm_site_recovery_fabric`.
const Set<String> _azurermSiteRecoveryFabricSensitive = <String>{};

/// Factory wrapper for `azurerm_site_recovery_fabric`.
///
/// Use this data source to access information about an existing Site Recovery
/// Replication Fabric.
final class DataAzurermSiteRecoveryFabric extends Data {
  static const String tfType = 'azurerm_site_recovery_fabric';

  DataAzurermSiteRecoveryFabric(
    super.localName, {
    required TfArg<String> name,
    required TfArg<String> recoveryVaultName,
    required RefTo<AzurermResourceGroup> resourceGroupName,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'name': name,
           'recovery_vault_name': recoveryVaultName,
           'resource_group_name': resourceGroupName.encodeAs('name'),
         },
       );

  @override
  Set<String> get sensitiveFields => _azurermSiteRecoveryFabricSensitive;

  /// A reference to the `azurerm_site_recovery_fabric` this data source reads, for
  /// arguments typed `RefTo<AzurermSiteRecoveryFabric>`.
  RefTo<AzurermSiteRecoveryFabric> get ref =>
      RefTo.read(this); // ignore: invalid_use_of_internal_member

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `recovery_vault_name` attribute.
  TfRef<String> get recoveryVaultName =>
      TfRef.attribute<String>(this, 'recovery_vault_name');

  /// Reference to `resource_group_name` attribute.
  TfRef<String> get resourceGroupName =>
      TfRef.attribute<String>(this, 'resource_group_name');
}
