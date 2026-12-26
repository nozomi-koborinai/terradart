// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../resource/azurerm_resource_group.dart' show AzurermResourceGroup;
import '../storage/azurerm_storage_container.dart' show AzurermStorageContainer;

/// Sensitive field paths for `azurerm_resource_group_cost_management_export`.
const Set<String> _azurermResourceGroupCostManagementExportSensitive =
    <String>{};

/// Resource Group Cost Management Export File enum for `file_format`.
extension type const ResourceGroupCostManagementExportFileFormat._(
  TfArg<String> _
)
    implements TfArg<String> {
  ResourceGroupCostManagementExportFileFormat.variable(String name)
    : this._(TfArg.variable(name));
  ResourceGroupCostManagementExportFileFormat.expression(String template)
    : this._(TfArg.expression(template));
  const ResourceGroupCostManagementExportFileFormat.arg(TfArg<String> arg)
    : this._(arg);

  static const csv = ResourceGroupCostManagementExportFileFormat._(
    TfArgLiteral('Csv'),
  );
  static const parquet = ResourceGroupCostManagementExportFileFormat._(
    TfArgLiteral('Parquet'),
  );

  static const List<ResourceGroupCostManagementExportFileFormat> values = [
    csv,
    parquet,
  ];
}

/// Resource Group Cost Management Export Recurrence enum for `recurrence_type`.
extension type const ResourceGroupCostManagementExportRecurrenceType._(
  TfArg<String> _
)
    implements TfArg<String> {
  ResourceGroupCostManagementExportRecurrenceType.variable(String name)
    : this._(TfArg.variable(name));
  ResourceGroupCostManagementExportRecurrenceType.expression(String template)
    : this._(TfArg.expression(template));
  const ResourceGroupCostManagementExportRecurrenceType.arg(TfArg<String> arg)
    : this._(arg);

  static const annually = ResourceGroupCostManagementExportRecurrenceType._(
    TfArgLiteral('Annually'),
  );
  static const daily = ResourceGroupCostManagementExportRecurrenceType._(
    TfArgLiteral('Daily'),
  );
  static const monthly = ResourceGroupCostManagementExportRecurrenceType._(
    TfArgLiteral('Monthly'),
  );
  static const weekly = ResourceGroupCostManagementExportRecurrenceType._(
    TfArgLiteral('Weekly'),
  );

  static const List<ResourceGroupCostManagementExportRecurrenceType> values = [
    annually,
    daily,
    monthly,
    weekly,
  ];
}

/// Typed helper for the `export_data_options` block of
/// `azurerm_resource_group_cost_management_export` (derived from provider schema).
@immutable
final class ResourceGroupCostManagementExportDataOptions {
  const ResourceGroupCostManagementExportDataOptions({
    required this.timeFrame,
    required this.type,
  });

  final ResourceGroupCostManagementExportTimeFrame timeFrame;

  final ResourceGroupCostManagementExportType type;

  @internal
  Map<String, Object?> encode() => {
    'time_frame': timeFrame.toTfJson(),
    'type': type.toTfJson(),
  };
}

/// `time_frame` — derived from the provider schema description.
extension type const ResourceGroupCostManagementExportTimeFrame._(
  TfArg<String> _
)
    implements TfArg<String> {
  ResourceGroupCostManagementExportTimeFrame.variable(String name)
    : this._(TfArg.variable(name));
  ResourceGroupCostManagementExportTimeFrame.expression(String template)
    : this._(TfArg.expression(template));
  const ResourceGroupCostManagementExportTimeFrame.arg(TfArg<String> arg)
    : this._(arg);

  static const custom = ResourceGroupCostManagementExportTimeFrame._(
    TfArgLiteral('Custom'),
  );
  static const billingMonthToDate =
      ResourceGroupCostManagementExportTimeFrame._(
        TfArgLiteral('BillingMonthToDate'),
      );
  static const theLastBillingMonth =
      ResourceGroupCostManagementExportTimeFrame._(
        TfArgLiteral('TheLastBillingMonth'),
      );
  static const theLastMonth = ResourceGroupCostManagementExportTimeFrame._(
    TfArgLiteral('TheLastMonth'),
  );
  static const weekToDate = ResourceGroupCostManagementExportTimeFrame._(
    TfArgLiteral('WeekToDate'),
  );
  static const monthToDate = ResourceGroupCostManagementExportTimeFrame._(
    TfArgLiteral('MonthToDate'),
  );
  static const theLast7days = ResourceGroupCostManagementExportTimeFrame._(
    TfArgLiteral('TheLast7Days'),
  );

  static const List<ResourceGroupCostManagementExportTimeFrame> values = [
    custom,
    billingMonthToDate,
    theLastBillingMonth,
    theLastMonth,
    weekToDate,
    monthToDate,
    theLast7days,
  ];
}

/// `type` — derived from the provider schema description.
extension type const ResourceGroupCostManagementExportType._(TfArg<String> _)
    implements TfArg<String> {
  ResourceGroupCostManagementExportType.variable(String name)
    : this._(TfArg.variable(name));
  ResourceGroupCostManagementExportType.expression(String template)
    : this._(TfArg.expression(template));
  const ResourceGroupCostManagementExportType.arg(TfArg<String> arg)
    : this._(arg);

  static const actualCost = ResourceGroupCostManagementExportType._(
    TfArgLiteral('ActualCost'),
  );
  static const amortizedCost = ResourceGroupCostManagementExportType._(
    TfArgLiteral('AmortizedCost'),
  );
  static const focusCost = ResourceGroupCostManagementExportType._(
    TfArgLiteral('FocusCost'),
  );
  static const priceSheet = ResourceGroupCostManagementExportType._(
    TfArgLiteral('PriceSheet'),
  );
  static const reservationDetails = ResourceGroupCostManagementExportType._(
    TfArgLiteral('ReservationDetails'),
  );
  static const reservationRecommendations =
      ResourceGroupCostManagementExportType._(
        TfArgLiteral('ReservationRecommendations'),
      );
  static const reservationTransactions =
      ResourceGroupCostManagementExportType._(
        TfArgLiteral('ReservationTransactions'),
      );
  static const usage = ResourceGroupCostManagementExportType._(
    TfArgLiteral('Usage'),
  );

  static const List<ResourceGroupCostManagementExportType> values = [
    actualCost,
    amortizedCost,
    focusCost,
    priceSheet,
    reservationDetails,
    reservationRecommendations,
    reservationTransactions,
    usage,
  ];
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
    ResourceGroupCostManagementExportFileFormat? fileFormat,
    required TfArg<String> name,
    required TfArg<String> recurrencePeriodEndDate,
    required TfArg<String> recurrencePeriodStartDate,
    required ResourceGroupCostManagementExportRecurrenceType recurrenceType,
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
