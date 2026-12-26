// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

/// Sensitive field paths for `azurerm_subscription_cost_management_view`.
const Set<String> _azurermSubscriptionCostManagementViewSensitive = <String>{};

/// Subscription Cost Management View Chart enum for `chart_type`.
extension type const SubscriptionCostManagementViewChartType._(TfArg<String> _)
    implements TfArg<String> {
  SubscriptionCostManagementViewChartType.variable(String name)
    : this._(TfArg.variable(name));
  SubscriptionCostManagementViewChartType.expression(String template)
    : this._(TfArg.expression(template));
  const SubscriptionCostManagementViewChartType.arg(TfArg<String> arg)
    : this._(arg);

  static const area = SubscriptionCostManagementViewChartType._(
    TfArgLiteral('Area'),
  );
  static const groupedColumn = SubscriptionCostManagementViewChartType._(
    TfArgLiteral('GroupedColumn'),
  );
  static const line = SubscriptionCostManagementViewChartType._(
    TfArgLiteral('Line'),
  );
  static const stackedColumn = SubscriptionCostManagementViewChartType._(
    TfArgLiteral('StackedColumn'),
  );
  static const table = SubscriptionCostManagementViewChartType._(
    TfArgLiteral('Table'),
  );

  static const List<SubscriptionCostManagementViewChartType> values = [
    area,
    groupedColumn,
    line,
    stackedColumn,
    table,
  ];
}

/// Subscription Cost Management View Report enum for `report_type`.
extension type const SubscriptionCostManagementViewReportType._(TfArg<String> _)
    implements TfArg<String> {
  SubscriptionCostManagementViewReportType.variable(String name)
    : this._(TfArg.variable(name));
  SubscriptionCostManagementViewReportType.expression(String template)
    : this._(TfArg.expression(template));
  const SubscriptionCostManagementViewReportType.arg(TfArg<String> arg)
    : this._(arg);

  static const usage = SubscriptionCostManagementViewReportType._(
    TfArgLiteral('Usage'),
  );

  static const List<SubscriptionCostManagementViewReportType> values = [usage];
}

/// Subscription Cost Management View enum for `timeframe`.
extension type const SubscriptionCostManagementViewTimeframe._(TfArg<String> _)
    implements TfArg<String> {
  SubscriptionCostManagementViewTimeframe.variable(String name)
    : this._(TfArg.variable(name));
  SubscriptionCostManagementViewTimeframe.expression(String template)
    : this._(TfArg.expression(template));
  const SubscriptionCostManagementViewTimeframe.arg(TfArg<String> arg)
    : this._(arg);

  static const custom = SubscriptionCostManagementViewTimeframe._(
    TfArgLiteral('Custom'),
  );
  static const monthToDate = SubscriptionCostManagementViewTimeframe._(
    TfArgLiteral('MonthToDate'),
  );
  static const weekToDate = SubscriptionCostManagementViewTimeframe._(
    TfArgLiteral('WeekToDate'),
  );
  static const yearToDate = SubscriptionCostManagementViewTimeframe._(
    TfArgLiteral('YearToDate'),
  );

  static const List<SubscriptionCostManagementViewTimeframe> values = [
    custom,
    monthToDate,
    weekToDate,
    yearToDate,
  ];
}

/// Typed helper for the `dataset` block of
/// `azurerm_subscription_cost_management_view` (derived from provider schema).
@immutable
final class SubscriptionCostManagementViewDataset {
  const SubscriptionCostManagementViewDataset({
    required this.granularity,
    required this.aggregation,
    this.grouping,
    this.sorting,
  });

  final SubscriptionCostManagementViewGranularity granularity;

  final List<SubscriptionCostManagementViewAggregation> aggregation;

  final List<SubscriptionCostManagementViewGrouping>? grouping;

  final List<SubscriptionCostManagementViewSorting>? sorting;

  @internal
  Map<String, Object?> encode() => {
    'granularity': granularity.toTfJson(),
    'aggregation': [for (final e in aggregation) e.encode()],
    if (grouping != null) 'grouping': [for (final e in grouping!) e.encode()],
    if (sorting != null) 'sorting': [for (final e in sorting!) e.encode()],
  };
}

/// `granularity` — derived from the provider schema description.
extension type const SubscriptionCostManagementViewGranularity._(
  TfArg<String> _
)
    implements TfArg<String> {
  SubscriptionCostManagementViewGranularity.variable(String name)
    : this._(TfArg.variable(name));
  SubscriptionCostManagementViewGranularity.expression(String template)
    : this._(TfArg.expression(template));
  const SubscriptionCostManagementViewGranularity.arg(TfArg<String> arg)
    : this._(arg);

  static const daily = SubscriptionCostManagementViewGranularity._(
    TfArgLiteral('Daily'),
  );
  static const monthly = SubscriptionCostManagementViewGranularity._(
    TfArgLiteral('Monthly'),
  );

  static const List<SubscriptionCostManagementViewGranularity> values = [
    daily,
    monthly,
  ];
}

/// Typed helper for the `dataset.aggregation` block of
/// `azurerm_subscription_cost_management_view` (derived from provider schema).
@immutable
final class SubscriptionCostManagementViewAggregation {
  const SubscriptionCostManagementViewAggregation({
    required this.columnName,
    required this.name,
  });

  final TfArg<String> columnName;

  final TfArg<String> name;

  @internal
  Map<String, Object?> encode() => {
    'column_name': columnName.toTfJson(),
    'name': name.toTfJson(),
  };
}

/// Typed helper for the `dataset.grouping` block of
/// `azurerm_subscription_cost_management_view` (derived from provider schema).
@immutable
final class SubscriptionCostManagementViewGrouping {
  const SubscriptionCostManagementViewGrouping({
    required this.name,
    required this.type,
  });

  final TfArg<String> name;

  final SubscriptionCostManagementViewPivotType type;

  @internal
  Map<String, Object?> encode() => {
    'name': name.toTfJson(),
    'type': type.toTfJson(),
  };
}

/// `type` — derived from the provider schema description.
extension type const SubscriptionCostManagementViewPivotType._(TfArg<String> _)
    implements TfArg<String> {
  SubscriptionCostManagementViewPivotType.variable(String name)
    : this._(TfArg.variable(name));
  SubscriptionCostManagementViewPivotType.expression(String template)
    : this._(TfArg.expression(template));
  const SubscriptionCostManagementViewPivotType.arg(TfArg<String> arg)
    : this._(arg);

  static const dimension = SubscriptionCostManagementViewPivotType._(
    TfArgLiteral('Dimension'),
  );
  static const tagKey = SubscriptionCostManagementViewPivotType._(
    TfArgLiteral('TagKey'),
  );

  static const List<SubscriptionCostManagementViewPivotType> values = [
    dimension,
    tagKey,
  ];
}

/// Typed helper for the `dataset.sorting` block of
/// `azurerm_subscription_cost_management_view` (derived from provider schema).
@immutable
final class SubscriptionCostManagementViewSorting {
  const SubscriptionCostManagementViewSorting({
    required this.direction,
    required this.name,
  });

  final SubscriptionCostManagementViewDirection direction;

  final TfArg<String> name;

  @internal
  Map<String, Object?> encode() => {
    'direction': direction.toTfJson(),
    'name': name.toTfJson(),
  };
}

/// `direction` — derived from the provider schema description.
extension type const SubscriptionCostManagementViewDirection._(TfArg<String> _)
    implements TfArg<String> {
  SubscriptionCostManagementViewDirection.variable(String name)
    : this._(TfArg.variable(name));
  SubscriptionCostManagementViewDirection.expression(String template)
    : this._(TfArg.expression(template));
  const SubscriptionCostManagementViewDirection.arg(TfArg<String> arg)
    : this._(arg);

  static const ascending = SubscriptionCostManagementViewDirection._(
    TfArgLiteral('Ascending'),
  );
  static const descending = SubscriptionCostManagementViewDirection._(
    TfArgLiteral('Descending'),
  );

  static const List<SubscriptionCostManagementViewDirection> values = [
    ascending,
    descending,
  ];
}

/// Typed helper for the `kpi` block of
/// `azurerm_subscription_cost_management_view` (derived from provider schema).
@immutable
final class SubscriptionCostManagementViewKpi {
  const SubscriptionCostManagementViewKpi({required this.type});

  final SubscriptionCostManagementViewKpiType type;

  @internal
  Map<String, Object?> encode() => {'type': type.toTfJson()};
}

/// `type` — derived from the provider schema description.
extension type const SubscriptionCostManagementViewKpiType._(TfArg<String> _)
    implements TfArg<String> {
  SubscriptionCostManagementViewKpiType.variable(String name)
    : this._(TfArg.variable(name));
  SubscriptionCostManagementViewKpiType.expression(String template)
    : this._(TfArg.expression(template));
  const SubscriptionCostManagementViewKpiType.arg(TfArg<String> arg)
    : this._(arg);

  static const budget = SubscriptionCostManagementViewKpiType._(
    TfArgLiteral('Budget'),
  );
  static const forecast = SubscriptionCostManagementViewKpiType._(
    TfArgLiteral('Forecast'),
  );

  static const List<SubscriptionCostManagementViewKpiType> values = [
    budget,
    forecast,
  ];
}

/// Typed helper for the `pivot` block of
/// `azurerm_subscription_cost_management_view` (derived from provider schema).
@immutable
final class SubscriptionCostManagementViewPivot {
  const SubscriptionCostManagementViewPivot({
    required this.name,
    required this.type,
  });

  final TfArg<String> name;

  final SubscriptionCostManagementViewPivotType type;

  @internal
  Map<String, Object?> encode() => {
    'name': name.toTfJson(),
    'type': type.toTfJson(),
  };
}

/// Factory wrapper for `azurerm_subscription_cost_management_view`.
final class AzurermSubscriptionCostManagementView extends Resource {
  AzurermSubscriptionCostManagementView(
    super.localName, {
    required TfArg<bool> accumulated,
    required SubscriptionCostManagementViewChartType chartType,
    required TfArg<String> displayName,
    required TfArg<String> name,
    required SubscriptionCostManagementViewReportType reportType,
    required TfArg<String> subscriptionId,
    required SubscriptionCostManagementViewTimeframe timeframe,
    required SubscriptionCostManagementViewDataset dataset,
    List<SubscriptionCostManagementViewKpi>? kpi,
    List<SubscriptionCostManagementViewPivot>? pivot,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'accumulated': accumulated,
           'chart_type': chartType,
           'display_name': displayName,
           'name': name,
           'report_type': reportType,
           'subscription_id': subscriptionId,
           'timeframe': timeframe,
           'dataset': TfArg.literal(dataset.encode()),
           if (kpi != null)
             'kpi': TfArg.literal([for (final e in kpi) e.encode()]),
           if (pivot != null)
             'pivot': TfArg.literal([for (final e in pivot) e.encode()]),
         },
       );

  static const String tfType = 'azurerm_subscription_cost_management_view';

  @override
  Set<String> get sensitiveFields =>
      _azurermSubscriptionCostManagementViewSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermSubscriptionCostManagementView>`.
  RefTo<AzurermSubscriptionCostManagementView> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `accumulated` attribute.
  TfRef<bool> get accumulated => TfRef.attribute<bool>(this, 'accumulated');

  /// Reference to `chart_type` attribute.
  TfRef<String> get chartType => TfRef.attribute<String>(this, 'chart_type');

  /// Reference to `display_name` attribute.
  TfRef<String> get displayName =>
      TfRef.attribute<String>(this, 'display_name');

  /// Reference to `report_type` attribute.
  TfRef<String> get reportType => TfRef.attribute<String>(this, 'report_type');

  /// Reference to `subscription_id` attribute.
  TfRef<String> get subscriptionId =>
      TfRef.attribute<String>(this, 'subscription_id');

  /// Reference to `timeframe` attribute.
  TfRef<String> get timeframe => TfRef.attribute<String>(this, 'timeframe');
}
