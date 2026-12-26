// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../storage/azurerm_storage_container.dart' show AzurermStorageContainer;

/// Sensitive field paths for `azurerm_subscription_cost_management_export`.
const Set<String> _azurermSubscriptionCostManagementExportSensitive =
    <String>{};

/// Subscription Cost Management Export File enum for `file_format`.
extension type const SubscriptionCostManagementExportFileFormat._(
  TfArg<String> _
)
    implements TfArg<String> {
  SubscriptionCostManagementExportFileFormat.variable(String name)
    : this._(TfArg.variable(name));
  SubscriptionCostManagementExportFileFormat.expression(String template)
    : this._(TfArg.expression(template));
  const SubscriptionCostManagementExportFileFormat.arg(TfArg<String> arg)
    : this._(arg);

  static const csv = SubscriptionCostManagementExportFileFormat._(
    TfArgLiteral('Csv'),
  );
  static const parquet = SubscriptionCostManagementExportFileFormat._(
    TfArgLiteral('Parquet'),
  );

  static const List<SubscriptionCostManagementExportFileFormat> values = [
    csv,
    parquet,
  ];
}

/// Subscription Cost Management Export Recurrence enum for `recurrence_type`.
extension type const SubscriptionCostManagementExportRecurrenceType._(
  TfArg<String> _
)
    implements TfArg<String> {
  SubscriptionCostManagementExportRecurrenceType.variable(String name)
    : this._(TfArg.variable(name));
  SubscriptionCostManagementExportRecurrenceType.expression(String template)
    : this._(TfArg.expression(template));
  const SubscriptionCostManagementExportRecurrenceType.arg(TfArg<String> arg)
    : this._(arg);

  static const annually = SubscriptionCostManagementExportRecurrenceType._(
    TfArgLiteral('Annually'),
  );
  static const daily = SubscriptionCostManagementExportRecurrenceType._(
    TfArgLiteral('Daily'),
  );
  static const monthly = SubscriptionCostManagementExportRecurrenceType._(
    TfArgLiteral('Monthly'),
  );
  static const weekly = SubscriptionCostManagementExportRecurrenceType._(
    TfArgLiteral('Weekly'),
  );

  static const List<SubscriptionCostManagementExportRecurrenceType> values = [
    annually,
    daily,
    monthly,
    weekly,
  ];
}

/// Typed helper for the `export_data_options` block of
/// `azurerm_subscription_cost_management_export` (derived from provider schema).
@immutable
final class SubscriptionCostManagementExportDataOptions {
  const SubscriptionCostManagementExportDataOptions({
    required this.timeFrame,
    required this.type,
  });

  final SubscriptionCostManagementExportTimeFrame timeFrame;

  final SubscriptionCostManagementExportType type;

  @internal
  Map<String, Object?> encode() => {
    'time_frame': timeFrame.toTfJson(),
    'type': type.toTfJson(),
  };
}

/// `time_frame` — derived from the provider schema description.
extension type const SubscriptionCostManagementExportTimeFrame._(
  TfArg<String> _
)
    implements TfArg<String> {
  SubscriptionCostManagementExportTimeFrame.variable(String name)
    : this._(TfArg.variable(name));
  SubscriptionCostManagementExportTimeFrame.expression(String template)
    : this._(TfArg.expression(template));
  const SubscriptionCostManagementExportTimeFrame.arg(TfArg<String> arg)
    : this._(arg);

  static const custom = SubscriptionCostManagementExportTimeFrame._(
    TfArgLiteral('Custom'),
  );
  static const billingMonthToDate = SubscriptionCostManagementExportTimeFrame._(
    TfArgLiteral('BillingMonthToDate'),
  );
  static const theLastBillingMonth =
      SubscriptionCostManagementExportTimeFrame._(
        TfArgLiteral('TheLastBillingMonth'),
      );
  static const theLastMonth = SubscriptionCostManagementExportTimeFrame._(
    TfArgLiteral('TheLastMonth'),
  );
  static const weekToDate = SubscriptionCostManagementExportTimeFrame._(
    TfArgLiteral('WeekToDate'),
  );
  static const monthToDate = SubscriptionCostManagementExportTimeFrame._(
    TfArgLiteral('MonthToDate'),
  );
  static const theLast7days = SubscriptionCostManagementExportTimeFrame._(
    TfArgLiteral('TheLast7Days'),
  );

  static const List<SubscriptionCostManagementExportTimeFrame> values = [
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
extension type const SubscriptionCostManagementExportType._(TfArg<String> _)
    implements TfArg<String> {
  SubscriptionCostManagementExportType.variable(String name)
    : this._(TfArg.variable(name));
  SubscriptionCostManagementExportType.expression(String template)
    : this._(TfArg.expression(template));
  const SubscriptionCostManagementExportType.arg(TfArg<String> arg)
    : this._(arg);

  static const actualCost = SubscriptionCostManagementExportType._(
    TfArgLiteral('ActualCost'),
  );
  static const amortizedCost = SubscriptionCostManagementExportType._(
    TfArgLiteral('AmortizedCost'),
  );
  static const focusCost = SubscriptionCostManagementExportType._(
    TfArgLiteral('FocusCost'),
  );
  static const priceSheet = SubscriptionCostManagementExportType._(
    TfArgLiteral('PriceSheet'),
  );
  static const reservationDetails = SubscriptionCostManagementExportType._(
    TfArgLiteral('ReservationDetails'),
  );
  static const reservationRecommendations =
      SubscriptionCostManagementExportType._(
        TfArgLiteral('ReservationRecommendations'),
      );
  static const reservationTransactions = SubscriptionCostManagementExportType._(
    TfArgLiteral('ReservationTransactions'),
  );
  static const usage = SubscriptionCostManagementExportType._(
    TfArgLiteral('Usage'),
  );

  static const List<SubscriptionCostManagementExportType> values = [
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
/// `azurerm_subscription_cost_management_export` (derived from provider schema).
@immutable
final class SubscriptionCostManagementExportDataStorageLocation {
  const SubscriptionCostManagementExportDataStorageLocation({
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

/// Factory wrapper for `azurerm_subscription_cost_management_export`.
final class AzurermSubscriptionCostManagementExport extends Resource {
  AzurermSubscriptionCostManagementExport(
    super.localName, {
    TfArg<bool>? active,
    SubscriptionCostManagementExportFileFormat? fileFormat,
    required TfArg<String> name,
    required TfArg<String> recurrencePeriodEndDate,
    required TfArg<String> recurrencePeriodStartDate,
    required SubscriptionCostManagementExportRecurrenceType recurrenceType,
    required TfArg<String> subscriptionId,
    required SubscriptionCostManagementExportDataOptions exportDataOptions,
    required SubscriptionCostManagementExportDataStorageLocation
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
           'subscription_id': subscriptionId,
           'export_data_options': TfArg.literal(exportDataOptions.encode()),
           'export_data_storage_location': TfArg.literal(
             exportDataStorageLocation.encode(),
           ),
         },
       );

  static const String tfType = 'azurerm_subscription_cost_management_export';

  @override
  Set<String> get sensitiveFields =>
      _azurermSubscriptionCostManagementExportSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermSubscriptionCostManagementExport>`.
  RefTo<AzurermSubscriptionCostManagementExport> get ref => RefTo.of(this);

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

  /// Reference to `subscription_id` attribute.
  TfRef<String> get subscriptionId =>
      TfRef.attribute<String>(this, 'subscription_id');
}
