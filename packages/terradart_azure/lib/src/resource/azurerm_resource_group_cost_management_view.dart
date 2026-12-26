// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../resource/azurerm_resource_group.dart' show AzurermResourceGroup;

/// Sensitive field paths for `azurerm_resource_group_cost_management_view`.
const Set<String> _azurermResourceGroupCostManagementViewSensitive = <String>{};

/// Resource Group Cost Management View Chart enum for `chart_type`.
extension type const ResourceGroupCostManagementViewChartType._(TfArg<String> _)
    implements TfArg<String> {
  ResourceGroupCostManagementViewChartType.variable(String name)
    : this._(TfArg.variable(name));
  ResourceGroupCostManagementViewChartType.expression(String template)
    : this._(TfArg.expression(template));
  const ResourceGroupCostManagementViewChartType.arg(TfArg<String> arg)
    : this._(arg);

  static const area = ResourceGroupCostManagementViewChartType._(
    TfArgLiteral('Area'),
  );
  static const groupedColumn = ResourceGroupCostManagementViewChartType._(
    TfArgLiteral('GroupedColumn'),
  );
  static const line = ResourceGroupCostManagementViewChartType._(
    TfArgLiteral('Line'),
  );
  static const stackedColumn = ResourceGroupCostManagementViewChartType._(
    TfArgLiteral('StackedColumn'),
  );
  static const table = ResourceGroupCostManagementViewChartType._(
    TfArgLiteral('Table'),
  );

  static const List<ResourceGroupCostManagementViewChartType> values = [
    area,
    groupedColumn,
    line,
    stackedColumn,
    table,
  ];
}

/// Resource Group Cost Management View Report enum for `report_type`.
extension type const ResourceGroupCostManagementViewReportType._(
  TfArg<String> _
)
    implements TfArg<String> {
  ResourceGroupCostManagementViewReportType.variable(String name)
    : this._(TfArg.variable(name));
  ResourceGroupCostManagementViewReportType.expression(String template)
    : this._(TfArg.expression(template));
  const ResourceGroupCostManagementViewReportType.arg(TfArg<String> arg)
    : this._(arg);

  static const usage = ResourceGroupCostManagementViewReportType._(
    TfArgLiteral('Usage'),
  );

  static const List<ResourceGroupCostManagementViewReportType> values = [usage];
}

/// Resource Group Cost Management View enum for `timeframe`.
extension type const ResourceGroupCostManagementViewTimeframe._(TfArg<String> _)
    implements TfArg<String> {
  ResourceGroupCostManagementViewTimeframe.variable(String name)
    : this._(TfArg.variable(name));
  ResourceGroupCostManagementViewTimeframe.expression(String template)
    : this._(TfArg.expression(template));
  const ResourceGroupCostManagementViewTimeframe.arg(TfArg<String> arg)
    : this._(arg);

  static const custom = ResourceGroupCostManagementViewTimeframe._(
    TfArgLiteral('Custom'),
  );
  static const monthToDate = ResourceGroupCostManagementViewTimeframe._(
    TfArgLiteral('MonthToDate'),
  );
  static const weekToDate = ResourceGroupCostManagementViewTimeframe._(
    TfArgLiteral('WeekToDate'),
  );
  static const yearToDate = ResourceGroupCostManagementViewTimeframe._(
    TfArgLiteral('YearToDate'),
  );

  static const List<ResourceGroupCostManagementViewTimeframe> values = [
    custom,
    monthToDate,
    weekToDate,
    yearToDate,
  ];
}

/// Typed helper for the `dataset` block of
/// `azurerm_resource_group_cost_management_view` (derived from provider schema).
@immutable
final class ResourceGroupCostManagementViewDataset {
  const ResourceGroupCostManagementViewDataset({
    required this.granularity,
    required this.aggregation,
    this.grouping,
    this.sorting,
  });

  final ResourceGroupCostManagementViewGranularity granularity;

  final List<ResourceGroupCostManagementViewAggregation> aggregation;

  final List<ResourceGroupCostManagementViewGrouping>? grouping;

  final List<ResourceGroupCostManagementViewSorting>? sorting;

  @internal
  Map<String, Object?> encode() => {
    'granularity': granularity.toTfJson(),
    'aggregation': [for (final e in aggregation) e.encode()],
    if (grouping != null) 'grouping': [for (final e in grouping!) e.encode()],
    if (sorting != null) 'sorting': [for (final e in sorting!) e.encode()],
  };
}

/// `granularity` — derived from the provider schema description.
extension type const ResourceGroupCostManagementViewGranularity._(
  TfArg<String> _
)
    implements TfArg<String> {
  ResourceGroupCostManagementViewGranularity.variable(String name)
    : this._(TfArg.variable(name));
  ResourceGroupCostManagementViewGranularity.expression(String template)
    : this._(TfArg.expression(template));
  const ResourceGroupCostManagementViewGranularity.arg(TfArg<String> arg)
    : this._(arg);

  static const daily = ResourceGroupCostManagementViewGranularity._(
    TfArgLiteral('Daily'),
  );
  static const monthly = ResourceGroupCostManagementViewGranularity._(
    TfArgLiteral('Monthly'),
  );

  static const List<ResourceGroupCostManagementViewGranularity> values = [
    daily,
    monthly,
  ];
}

/// Typed helper for the `dataset.aggregation` block of
/// `azurerm_resource_group_cost_management_view` (derived from provider schema).
@immutable
final class ResourceGroupCostManagementViewAggregation {
  const ResourceGroupCostManagementViewAggregation({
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
/// `azurerm_resource_group_cost_management_view` (derived from provider schema).
@immutable
final class ResourceGroupCostManagementViewGrouping {
  const ResourceGroupCostManagementViewGrouping({
    required this.name,
    required this.type,
  });

  final TfArg<String> name;

  final ResourceGroupCostManagementViewPivotType type;

  @internal
  Map<String, Object?> encode() => {
    'name': name.toTfJson(),
    'type': type.toTfJson(),
  };
}

/// `type` — derived from the provider schema description.
extension type const ResourceGroupCostManagementViewPivotType._(TfArg<String> _)
    implements TfArg<String> {
  ResourceGroupCostManagementViewPivotType.variable(String name)
    : this._(TfArg.variable(name));
  ResourceGroupCostManagementViewPivotType.expression(String template)
    : this._(TfArg.expression(template));
  const ResourceGroupCostManagementViewPivotType.arg(TfArg<String> arg)
    : this._(arg);

  static const dimension = ResourceGroupCostManagementViewPivotType._(
    TfArgLiteral('Dimension'),
  );
  static const tagKey = ResourceGroupCostManagementViewPivotType._(
    TfArgLiteral('TagKey'),
  );

  static const List<ResourceGroupCostManagementViewPivotType> values = [
    dimension,
    tagKey,
  ];
}

/// Typed helper for the `dataset.sorting` block of
/// `azurerm_resource_group_cost_management_view` (derived from provider schema).
@immutable
final class ResourceGroupCostManagementViewSorting {
  const ResourceGroupCostManagementViewSorting({
    required this.direction,
    required this.name,
  });

  final ResourceGroupCostManagementViewDirection direction;

  final TfArg<String> name;

  @internal
  Map<String, Object?> encode() => {
    'direction': direction.toTfJson(),
    'name': name.toTfJson(),
  };
}

/// `direction` — derived from the provider schema description.
extension type const ResourceGroupCostManagementViewDirection._(TfArg<String> _)
    implements TfArg<String> {
  ResourceGroupCostManagementViewDirection.variable(String name)
    : this._(TfArg.variable(name));
  ResourceGroupCostManagementViewDirection.expression(String template)
    : this._(TfArg.expression(template));
  const ResourceGroupCostManagementViewDirection.arg(TfArg<String> arg)
    : this._(arg);

  static const ascending = ResourceGroupCostManagementViewDirection._(
    TfArgLiteral('Ascending'),
  );
  static const descending = ResourceGroupCostManagementViewDirection._(
    TfArgLiteral('Descending'),
  );

  static const List<ResourceGroupCostManagementViewDirection> values = [
    ascending,
    descending,
  ];
}

/// Typed helper for the `kpi` block of
/// `azurerm_resource_group_cost_management_view` (derived from provider schema).
@immutable
final class ResourceGroupCostManagementViewKpi {
  const ResourceGroupCostManagementViewKpi({required this.type});

  final ResourceGroupCostManagementViewKpiType type;

  @internal
  Map<String, Object?> encode() => {'type': type.toTfJson()};
}

/// `type` — derived from the provider schema description.
extension type const ResourceGroupCostManagementViewKpiType._(TfArg<String> _)
    implements TfArg<String> {
  ResourceGroupCostManagementViewKpiType.variable(String name)
    : this._(TfArg.variable(name));
  ResourceGroupCostManagementViewKpiType.expression(String template)
    : this._(TfArg.expression(template));
  const ResourceGroupCostManagementViewKpiType.arg(TfArg<String> arg)
    : this._(arg);

  static const budget = ResourceGroupCostManagementViewKpiType._(
    TfArgLiteral('Budget'),
  );
  static const forecast = ResourceGroupCostManagementViewKpiType._(
    TfArgLiteral('Forecast'),
  );

  static const List<ResourceGroupCostManagementViewKpiType> values = [
    budget,
    forecast,
  ];
}

/// Typed helper for the `pivot` block of
/// `azurerm_resource_group_cost_management_view` (derived from provider schema).
@immutable
final class ResourceGroupCostManagementViewPivot {
  const ResourceGroupCostManagementViewPivot({
    required this.name,
    required this.type,
  });

  final TfArg<String> name;

  final ResourceGroupCostManagementViewPivotType type;

  @internal
  Map<String, Object?> encode() => {
    'name': name.toTfJson(),
    'type': type.toTfJson(),
  };
}

/// Factory wrapper for `azurerm_resource_group_cost_management_view`.
final class AzurermResourceGroupCostManagementView extends Resource {
  AzurermResourceGroupCostManagementView(
    super.localName, {
    required TfArg<bool> accumulated,
    required ResourceGroupCostManagementViewChartType chartType,
    required TfArg<String> displayName,
    required TfArg<String> name,
    required ResourceGroupCostManagementViewReportType reportType,
    required RefTo<AzurermResourceGroup> resourceGroupId,
    required ResourceGroupCostManagementViewTimeframe timeframe,
    required ResourceGroupCostManagementViewDataset dataset,
    List<ResourceGroupCostManagementViewKpi>? kpi,
    List<ResourceGroupCostManagementViewPivot>? pivot,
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
           'resource_group_id': resourceGroupId.encodeAs('id'),
           'timeframe': timeframe,
           'dataset': TfArg.literal(dataset.encode()),
           if (kpi != null)
             'kpi': TfArg.literal([for (final e in kpi) e.encode()]),
           if (pivot != null)
             'pivot': TfArg.literal([for (final e in pivot) e.encode()]),
         },
       );

  static const String tfType = 'azurerm_resource_group_cost_management_view';

  @override
  Set<String> get sensitiveFields =>
      _azurermResourceGroupCostManagementViewSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermResourceGroupCostManagementView>`.
  RefTo<AzurermResourceGroupCostManagementView> get ref => RefTo.of(this);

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

  /// Reference to `resource_group_id` attribute.
  TfRef<String> get resourceGroupId =>
      TfRef.attribute<String>(this, 'resource_group_id');

  /// Reference to `timeframe` attribute.
  TfRef<String> get timeframe => TfRef.attribute<String>(this, 'timeframe');
}
