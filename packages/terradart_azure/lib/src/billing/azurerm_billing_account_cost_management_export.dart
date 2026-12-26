// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../storage/azurerm_storage_container.dart' show AzurermStorageContainer;

/// Sensitive field paths for `azurerm_billing_account_cost_management_export`.
const Set<String> _azurermBillingAccountCostManagementExportSensitive =
    <String>{};

/// Billing Account Cost Management Export File enum for `file_format`.
extension type const BillingAccountCostManagementExportFileFormat._(
  TfArg<String> _
)
    implements TfArg<String> {
  BillingAccountCostManagementExportFileFormat.variable(String name)
    : this._(TfArg.variable(name));
  BillingAccountCostManagementExportFileFormat.expression(String template)
    : this._(TfArg.expression(template));
  const BillingAccountCostManagementExportFileFormat.arg(TfArg<String> arg)
    : this._(arg);

  static const csv = BillingAccountCostManagementExportFileFormat._(
    TfArgLiteral('Csv'),
  );
  static const parquet = BillingAccountCostManagementExportFileFormat._(
    TfArgLiteral('Parquet'),
  );

  static const List<BillingAccountCostManagementExportFileFormat> values = [
    csv,
    parquet,
  ];
}

/// Billing Account Cost Management Export Recurrence enum for `recurrence_type`.
extension type const BillingAccountCostManagementExportRecurrenceType._(
  TfArg<String> _
)
    implements TfArg<String> {
  BillingAccountCostManagementExportRecurrenceType.variable(String name)
    : this._(TfArg.variable(name));
  BillingAccountCostManagementExportRecurrenceType.expression(String template)
    : this._(TfArg.expression(template));
  const BillingAccountCostManagementExportRecurrenceType.arg(TfArg<String> arg)
    : this._(arg);

  static const annually = BillingAccountCostManagementExportRecurrenceType._(
    TfArgLiteral('Annually'),
  );
  static const daily = BillingAccountCostManagementExportRecurrenceType._(
    TfArgLiteral('Daily'),
  );
  static const monthly = BillingAccountCostManagementExportRecurrenceType._(
    TfArgLiteral('Monthly'),
  );
  static const weekly = BillingAccountCostManagementExportRecurrenceType._(
    TfArgLiteral('Weekly'),
  );

  static const List<BillingAccountCostManagementExportRecurrenceType> values = [
    annually,
    daily,
    monthly,
    weekly,
  ];
}

/// Typed helper for the `export_data_options` block of
/// `azurerm_billing_account_cost_management_export` (derived from provider schema).
@immutable
final class BillingAccountCostManagementExportDataOptions {
  const BillingAccountCostManagementExportDataOptions({
    required this.timeFrame,
    required this.type,
  });

  final BillingAccountCostManagementExportTimeFrame timeFrame;

  final BillingAccountCostManagementExportType type;

  @internal
  Map<String, Object?> encode() => {
    'time_frame': timeFrame.toTfJson(),
    'type': type.toTfJson(),
  };
}

/// `time_frame` — derived from the provider schema description.
extension type const BillingAccountCostManagementExportTimeFrame._(
  TfArg<String> _
)
    implements TfArg<String> {
  BillingAccountCostManagementExportTimeFrame.variable(String name)
    : this._(TfArg.variable(name));
  BillingAccountCostManagementExportTimeFrame.expression(String template)
    : this._(TfArg.expression(template));
  const BillingAccountCostManagementExportTimeFrame.arg(TfArg<String> arg)
    : this._(arg);

  static const custom = BillingAccountCostManagementExportTimeFrame._(
    TfArgLiteral('Custom'),
  );
  static const billingMonthToDate =
      BillingAccountCostManagementExportTimeFrame._(
        TfArgLiteral('BillingMonthToDate'),
      );
  static const theLastBillingMonth =
      BillingAccountCostManagementExportTimeFrame._(
        TfArgLiteral('TheLastBillingMonth'),
      );
  static const theLastMonth = BillingAccountCostManagementExportTimeFrame._(
    TfArgLiteral('TheLastMonth'),
  );
  static const weekToDate = BillingAccountCostManagementExportTimeFrame._(
    TfArgLiteral('WeekToDate'),
  );
  static const monthToDate = BillingAccountCostManagementExportTimeFrame._(
    TfArgLiteral('MonthToDate'),
  );
  static const theLast7days = BillingAccountCostManagementExportTimeFrame._(
    TfArgLiteral('TheLast7Days'),
  );

  static const List<BillingAccountCostManagementExportTimeFrame> values = [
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
extension type const BillingAccountCostManagementExportType._(TfArg<String> _)
    implements TfArg<String> {
  BillingAccountCostManagementExportType.variable(String name)
    : this._(TfArg.variable(name));
  BillingAccountCostManagementExportType.expression(String template)
    : this._(TfArg.expression(template));
  const BillingAccountCostManagementExportType.arg(TfArg<String> arg)
    : this._(arg);

  static const actualCost = BillingAccountCostManagementExportType._(
    TfArgLiteral('ActualCost'),
  );
  static const amortizedCost = BillingAccountCostManagementExportType._(
    TfArgLiteral('AmortizedCost'),
  );
  static const focusCost = BillingAccountCostManagementExportType._(
    TfArgLiteral('FocusCost'),
  );
  static const priceSheet = BillingAccountCostManagementExportType._(
    TfArgLiteral('PriceSheet'),
  );
  static const reservationDetails = BillingAccountCostManagementExportType._(
    TfArgLiteral('ReservationDetails'),
  );
  static const reservationRecommendations =
      BillingAccountCostManagementExportType._(
        TfArgLiteral('ReservationRecommendations'),
      );
  static const reservationTransactions =
      BillingAccountCostManagementExportType._(
        TfArgLiteral('ReservationTransactions'),
      );
  static const usage = BillingAccountCostManagementExportType._(
    TfArgLiteral('Usage'),
  );

  static const List<BillingAccountCostManagementExportType> values = [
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
/// `azurerm_billing_account_cost_management_export` (derived from provider schema).
@immutable
final class BillingAccountCostManagementExportDataStorageLocation {
  const BillingAccountCostManagementExportDataStorageLocation({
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

/// Factory wrapper for `azurerm_billing_account_cost_management_export`.
final class AzurermBillingAccountCostManagementExport extends Resource {
  AzurermBillingAccountCostManagementExport(
    super.localName, {
    TfArg<bool>? active,
    required TfArg<String> billingAccountId,
    BillingAccountCostManagementExportFileFormat? fileFormat,
    required TfArg<String> name,
    required TfArg<String> recurrencePeriodEndDate,
    required TfArg<String> recurrencePeriodStartDate,
    required BillingAccountCostManagementExportRecurrenceType recurrenceType,
    required BillingAccountCostManagementExportDataOptions exportDataOptions,
    required BillingAccountCostManagementExportDataStorageLocation
    exportDataStorageLocation,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'active': ?active,
           'billing_account_id': billingAccountId,
           'file_format': ?fileFormat,
           'name': name,
           'recurrence_period_end_date': recurrencePeriodEndDate,
           'recurrence_period_start_date': recurrencePeriodStartDate,
           'recurrence_type': recurrenceType,
           'export_data_options': TfArg.literal(exportDataOptions.encode()),
           'export_data_storage_location': TfArg.literal(
             exportDataStorageLocation.encode(),
           ),
         },
       );

  static const String tfType = 'azurerm_billing_account_cost_management_export';

  @override
  Set<String> get sensitiveFields =>
      _azurermBillingAccountCostManagementExportSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermBillingAccountCostManagementExport>`.
  RefTo<AzurermBillingAccountCostManagementExport> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `active` attribute.
  TfRef<bool> get active => TfRef.attribute<bool>(this, 'active');

  /// Reference to `billing_account_id` attribute.
  TfRef<String> get billingAccountId =>
      TfRef.attribute<String>(this, 'billing_account_id');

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
}
