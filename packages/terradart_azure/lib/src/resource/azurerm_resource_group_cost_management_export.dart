// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../resource/azurerm_resource_group.dart' show AzurermResourceGroup;
import '../storage/azurerm_storage_container.dart' show AzurermStorageContainer;

/// Sensitive field paths for `azurerm_resource_group_cost_management_export`.
const Set<String> _azurermResourceGroupCostManagementExportSensitive =
    <String>{};

/// Typed helper for the `export_data_options` block of
/// `azurerm_resource_group_cost_management_export` (derived from provider schema).
@immutable
final class ResourceGroupCostManagementExportDataOptions {
  const ResourceGroupCostManagementExportDataOptions({
    required this.timeFrame,
    required this.type,
  });

  final TfArg<String> timeFrame;

  final TfArg<String> type;

  @internal
  Map<String, Object?> encode() => {
    'time_frame': timeFrame.toTfJson(),
    'type': type.toTfJson(),
  };
}

/// Typed helper for the `export_data_storage_location` block of
/// `azurerm_resource_group_cost_management_export` (derived from provider schema).
@immutable
final class ResourceGroupCostManagementExportDataStorageLocation {
  const ResourceGroupCostManagementExportDataStorageLocation({
    required this.containerId,
    required this.rootFolderPath,
  });

  final RefTo<AzurermStorageContainer> containerId;

  final TfArg<String> rootFolderPath;

  @internal
  Map<String, Object?> encode() => {
    'container_id': containerId.encodeAs('id').toTfJson(),
    'root_folder_path': rootFolderPath.toTfJson(),
  };
}

/// Factory wrapper for `azurerm_resource_group_cost_management_export`.
final class AzurermResourceGroupCostManagementExport extends Resource {
  AzurermResourceGroupCostManagementExport(
    super.localName, {
    TfArg<bool>? active,
    TfArg<String>? fileFormat,
    required TfArg<String> name,
    required TfArg<String> recurrencePeriodEndDate,
    required TfArg<String> recurrencePeriodStartDate,
    required TfArg<String> recurrenceType,
    required RefTo<AzurermResourceGroup> resourceGroupId,
    required ResourceGroupCostManagementExportDataOptions exportDataOptions,
    required ResourceGroupCostManagementExportDataStorageLocation
    exportDataStorageLocation,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'active': ?active,
           'file_format': ?fileFormat,
           'name': name,
           'recurrence_period_end_date': recurrencePeriodEndDate,
           'recurrence_period_start_date': recurrencePeriodStartDate,
           'recurrence_type': recurrenceType,
           'resource_group_id': resourceGroupId.encodeAs('id'),
           'export_data_options': TfArg.literal(exportDataOptions.encode()),
           'export_data_storage_location': TfArg.literal(
             exportDataStorageLocation.encode(),
           ),
         },
       );

  static const String tfType = 'azurerm_resource_group_cost_management_export';

  @override
  Set<String> get sensitiveFields =>
      _azurermResourceGroupCostManagementExportSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermResourceGroupCostManagementExport>`.
  RefTo<AzurermResourceGroupCostManagementExport> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `active` attribute.
  TfRef<bool> get active => TfRef.attribute<bool>(this, 'active');

  /// Reference to `file_format` attribute.
  TfRef<String> get fileFormat => TfRef.attribute<String>(this, 'file_format');

  /// Reference to `recurrence_period_end_date` attribute.
  TfRef<String> get recurrencePeriodEndDate =>
      TfRef.attribute<String>(this, 'recurrence_period_end_date');

  /// Reference to `recurrence_period_start_date` attribute.
  TfRef<String> get recurrencePeriodStartDate =>
      TfRef.attribute<String>(this, 'recurrence_period_start_date');

  /// Reference to `recurrence_type` attribute.
  TfRef<String> get recurrenceType =>
      TfRef.attribute<String>(this, 'recurrence_type');

  /// Reference to `resource_group_id` attribute.
  TfRef<String> get resourceGroupId =>
      TfRef.attribute<String>(this, 'resource_group_id');
}
