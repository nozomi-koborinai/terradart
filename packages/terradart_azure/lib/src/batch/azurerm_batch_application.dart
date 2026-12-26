// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../batch/azurerm_batch_account.dart' show AzurermBatchAccount;
import '../resource/azurerm_resource_group.dart' show AzurermResourceGroup;

/// Sensitive field paths for `azurerm_batch_application`.
const Set<String> _azurermBatchApplicationSensitive = <String>{};

/// Factory wrapper for `azurerm_batch_application`.
///
/// Manages Azure Batch Application instance.
final class AzurermBatchApplication extends Resource {
  AzurermBatchApplication(
    super.localName, {
    required RefTo<AzurermBatchAccount> accountName,
    TfArg<bool>? allowUpdates,
    TfArg<String>? defaultVersion,
    TfArg<String>? displayName,
    required TfArg<String> name,
    required RefTo<AzurermResourceGroup> resourceGroupName,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'account_name': accountName.encodeAs('name'),
           'allow_updates': ?allowUpdates,
           'default_version': ?defaultVersion,
           'display_name': ?displayName,
           'name': name,
           'resource_group_name': resourceGroupName.encodeAs('name'),
         },
       );

  static const String tfType = 'azurerm_batch_application';

  @override
  Set<String> get sensitiveFields => _azurermBatchApplicationSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermBatchApplication>`.
  RefTo<AzurermBatchApplication> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `account_name` attribute.
  TfRef<String> get accountName =>
      TfRef.attribute<String>(this, 'account_name');

  /// Reference to `allow_updates` attribute.
  TfRef<bool> get allowUpdates => TfRef.attribute<bool>(this, 'allow_updates');

  /// Reference to `default_version` attribute.
  TfRef<String> get defaultVersion =>
      TfRef.attribute<String>(this, 'default_version');

  /// Reference to `display_name` attribute.
  TfRef<String> get displayName =>
      TfRef.attribute<String>(this, 'display_name');

  /// Reference to `resource_group_name` attribute.
  TfRef<String> get resourceGroupName =>
      TfRef.attribute<String>(this, 'resource_group_name');
}
