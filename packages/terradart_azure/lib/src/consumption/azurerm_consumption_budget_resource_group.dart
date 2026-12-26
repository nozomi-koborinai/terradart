// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../monitor/azurerm_monitor_action_group.dart'
    show AzurermMonitorActionGroup;
import '../resource/azurerm_resource_group.dart' show AzurermResourceGroup;

/// Sensitive field paths for `azurerm_consumption_budget_resource_group`.
const Set<String> _azurermConsumptionBudgetResourceGroupSensitive = <String>{};

/// Consumption Budget Resource Group Time enum for `time_grain`.
extension type const ConsumptionBudgetResourceGroupTimeGrain._(TfArg<String> _)
    implements TfArg<String> {
  ConsumptionBudgetResourceGroupTimeGrain.variable(String name)
    : this._(TfArg.variable(name));
  ConsumptionBudgetResourceGroupTimeGrain.expression(String template)
    : this._(TfArg.expression(template));
  const ConsumptionBudgetResourceGroupTimeGrain.arg(TfArg<String> arg)
    : this._(arg);

  static const annually = ConsumptionBudgetResourceGroupTimeGrain._(
    TfArgLiteral('Annually'),
  );
  static const billingAnnual = ConsumptionBudgetResourceGroupTimeGrain._(
    TfArgLiteral('BillingAnnual'),
  );
  static const billingMonth = ConsumptionBudgetResourceGroupTimeGrain._(
    TfArgLiteral('BillingMonth'),
  );
  static const billingQuarter = ConsumptionBudgetResourceGroupTimeGrain._(
    TfArgLiteral('BillingQuarter'),
  );
  static const monthly = ConsumptionBudgetResourceGroupTimeGrain._(
    TfArgLiteral('Monthly'),
  );
  static const quarterly = ConsumptionBudgetResourceGroupTimeGrain._(
    TfArgLiteral('Quarterly'),
  );

  static const List<ConsumptionBudgetResourceGroupTimeGrain> values = [
    annually,
    billingAnnual,
    billingMonth,
    billingQuarter,
    monthly,
    quarterly,
  ];
}

/// Typed helper for the `filter` block of
/// `azurerm_consumption_budget_resource_group` (derived from provider schema).
@immutable
final class ConsumptionBudgetResourceGroupFilter {
  const ConsumptionBudgetResourceGroupFilter({this.dimension, this.tag});

  final List<ConsumptionBudgetResourceGroupDimension>? dimension;

  final List<ConsumptionBudgetResourceGroupTag>? tag;

  @internal
  Map<String, Object?> encode() => {
    if (dimension != null)
      'dimension': [for (final e in dimension!) e.encode()],
    if (tag != null) 'tag': [for (final e in tag!) e.encode()],
  };
}

/// Typed helper for the `filter.dimension` block of
/// `azurerm_consumption_budget_resource_group` (derived from provider schema).
@immutable
final class ConsumptionBudgetResourceGroupDimension {
  const ConsumptionBudgetResourceGroupDimension({
    required this.name,
    this.operator,
    required this.values,
  });

  final ConsumptionBudgetResourceGroupDimensionName name;

  final ConsumptionBudgetResourceGroupDimensionOperator? operator;

  final TfArg<List<String>> values;

  @internal
  Map<String, Object?> encode() => {
    'name': name.toTfJson(),
    'operator': ?operator?.toTfJson(),
    'values': values.toTfJson(),
  };
}

/// `name` — derived from the provider schema description.
extension type const ConsumptionBudgetResourceGroupDimensionName._(
  TfArg<String> _
)
    implements TfArg<String> {
  ConsumptionBudgetResourceGroupDimensionName.variable(String name)
    : this._(TfArg.variable(name));
  ConsumptionBudgetResourceGroupDimensionName.expression(String template)
    : this._(TfArg.expression(template));
  const ConsumptionBudgetResourceGroupDimensionName.arg(TfArg<String> arg)
    : this._(arg);

  static const chargeType = ConsumptionBudgetResourceGroupDimensionName._(
    TfArgLiteral('ChargeType'),
  );
  static const frequency = ConsumptionBudgetResourceGroupDimensionName._(
    TfArgLiteral('Frequency'),
  );
  static const invoiceId = ConsumptionBudgetResourceGroupDimensionName._(
    TfArgLiteral('InvoiceId'),
  );
  static const meter = ConsumptionBudgetResourceGroupDimensionName._(
    TfArgLiteral('Meter'),
  );
  static const meterCategory = ConsumptionBudgetResourceGroupDimensionName._(
    TfArgLiteral('MeterCategory'),
  );
  static const meterSubCategory = ConsumptionBudgetResourceGroupDimensionName._(
    TfArgLiteral('MeterSubCategory'),
  );
  static const partNumber = ConsumptionBudgetResourceGroupDimensionName._(
    TfArgLiteral('PartNumber'),
  );
  static const pricingModel = ConsumptionBudgetResourceGroupDimensionName._(
    TfArgLiteral('PricingModel'),
  );
  static const product = ConsumptionBudgetResourceGroupDimensionName._(
    TfArgLiteral('Product'),
  );
  static const productOrderId = ConsumptionBudgetResourceGroupDimensionName._(
    TfArgLiteral('ProductOrderId'),
  );
  static const productOrderName = ConsumptionBudgetResourceGroupDimensionName._(
    TfArgLiteral('ProductOrderName'),
  );
  static const publisherType = ConsumptionBudgetResourceGroupDimensionName._(
    TfArgLiteral('PublisherType'),
  );
  static const reservationId = ConsumptionBudgetResourceGroupDimensionName._(
    TfArgLiteral('ReservationId'),
  );
  static const reservationName = ConsumptionBudgetResourceGroupDimensionName._(
    TfArgLiteral('ReservationName'),
  );
  static const resourceGroupName =
      ConsumptionBudgetResourceGroupDimensionName._(
        TfArgLiteral('ResourceGroupName'),
      );
  static const resourceGuid = ConsumptionBudgetResourceGroupDimensionName._(
    TfArgLiteral('ResourceGuid'),
  );
  static const resourceId = ConsumptionBudgetResourceGroupDimensionName._(
    TfArgLiteral('ResourceId'),
  );
  static const resourceLocation = ConsumptionBudgetResourceGroupDimensionName._(
    TfArgLiteral('ResourceLocation'),
  );
  static const resourceType = ConsumptionBudgetResourceGroupDimensionName._(
    TfArgLiteral('ResourceType'),
  );
  static const serviceFamily = ConsumptionBudgetResourceGroupDimensionName._(
    TfArgLiteral('ServiceFamily'),
  );
  static const serviceName = ConsumptionBudgetResourceGroupDimensionName._(
    TfArgLiteral('ServiceName'),
  );
  static const subscriptionId = ConsumptionBudgetResourceGroupDimensionName._(
    TfArgLiteral('SubscriptionID'),
  );
  static const subscriptionName = ConsumptionBudgetResourceGroupDimensionName._(
    TfArgLiteral('SubscriptionName'),
  );
  static const unitOfMeasure = ConsumptionBudgetResourceGroupDimensionName._(
    TfArgLiteral('UnitOfMeasure'),
  );

  static const List<ConsumptionBudgetResourceGroupDimensionName> values = [
    chargeType,
    frequency,
    invoiceId,
    meter,
    meterCategory,
    meterSubCategory,
    partNumber,
    pricingModel,
    product,
    productOrderId,
    productOrderName,
    publisherType,
    reservationId,
    reservationName,
    resourceGroupName,
    resourceGuid,
    resourceId,
    resourceLocation,
    resourceType,
    serviceFamily,
    serviceName,
    subscriptionId,
    subscriptionName,
    unitOfMeasure,
  ];
}

/// `operator` — derived from the provider schema description.
extension type const ConsumptionBudgetResourceGroupDimensionOperator._(
  TfArg<String> _
)
    implements TfArg<String> {
  ConsumptionBudgetResourceGroupDimensionOperator.variable(String name)
    : this._(TfArg.variable(name));
  ConsumptionBudgetResourceGroupDimensionOperator.expression(String template)
    : this._(TfArg.expression(template));
  const ConsumptionBudgetResourceGroupDimensionOperator.arg(TfArg<String> arg)
    : this._(arg);

  static const inCase = ConsumptionBudgetResourceGroupDimensionOperator._(
    TfArgLiteral('In'),
  );

  static const List<ConsumptionBudgetResourceGroupDimensionOperator> values = [
    inCase,
  ];
}

/// Typed helper for the `filter.tag` block of
/// `azurerm_consumption_budget_resource_group` (derived from provider schema).
@immutable
final class ConsumptionBudgetResourceGroupTag {
  const ConsumptionBudgetResourceGroupTag({
    required this.name,
    this.operator,
    required this.values,
  });

  final TfArg<String> name;

  final ConsumptionBudgetResourceGroupDimensionOperator? operator;

  final TfArg<List<String>> values;

  @internal
  Map<String, Object?> encode() => {
    'name': name.toTfJson(),
    'operator': ?operator?.toTfJson(),
    'values': values.toTfJson(),
  };
}

/// Typed helper for the `notification` block of
/// `azurerm_consumption_budget_resource_group` (derived from provider schema).
@immutable
final class ConsumptionBudgetResourceGroupNotification {
  const ConsumptionBudgetResourceGroupNotification({
    this.contactEmails,
    this.contactGroups,
    this.contactRoles,
    this.enabled,
    required this.operator,
    required this.threshold,
    this.thresholdType,
  });

  final TfArg<List<String>>? contactEmails;

  final TfArg<List<RefTo<AzurermMonitorActionGroup>>>? contactGroups;

  final TfArg<List<String>>? contactRoles;

  final TfArg<bool>? enabled;

  final ConsumptionBudgetResourceGroupOperator operator;

  final TfArg<num> threshold;

  final ConsumptionBudgetResourceGroupThresholdType? thresholdType;

  @internal
  Map<String, Object?> encode() => {
    'contact_emails': ?contactEmails?.toTfJson(),
    'contact_groups': ?contactGroups?.encodeAs('id').toTfJson(),
    'contact_roles': ?contactRoles?.toTfJson(),
    'enabled': ?enabled?.toTfJson(),
    'operator': operator.toTfJson(),
    'threshold': threshold.toTfJson(),
    'threshold_type': ?thresholdType?.toTfJson(),
  };
}

/// `operator` — derived from the provider schema description.
extension type const ConsumptionBudgetResourceGroupOperator._(TfArg<String> _)
    implements TfArg<String> {
  ConsumptionBudgetResourceGroupOperator.variable(String name)
    : this._(TfArg.variable(name));
  ConsumptionBudgetResourceGroupOperator.expression(String template)
    : this._(TfArg.expression(template));
  const ConsumptionBudgetResourceGroupOperator.arg(TfArg<String> arg)
    : this._(arg);

  static const equalTo = ConsumptionBudgetResourceGroupOperator._(
    TfArgLiteral('EqualTo'),
  );
  static const greaterThan = ConsumptionBudgetResourceGroupOperator._(
    TfArgLiteral('GreaterThan'),
  );
  static const greaterThanOrEqualTo = ConsumptionBudgetResourceGroupOperator._(
    TfArgLiteral('GreaterThanOrEqualTo'),
  );

  static const List<ConsumptionBudgetResourceGroupOperator> values = [
    equalTo,
    greaterThan,
    greaterThanOrEqualTo,
  ];
}

/// `threshold_type` — derived from the provider schema description.
extension type const ConsumptionBudgetResourceGroupThresholdType._(
  TfArg<String> _
)
    implements TfArg<String> {
  ConsumptionBudgetResourceGroupThresholdType.variable(String name)
    : this._(TfArg.variable(name));
  ConsumptionBudgetResourceGroupThresholdType.expression(String template)
    : this._(TfArg.expression(template));
  const ConsumptionBudgetResourceGroupThresholdType.arg(TfArg<String> arg)
    : this._(arg);

  static const actual = ConsumptionBudgetResourceGroupThresholdType._(
    TfArgLiteral('Actual'),
  );
  static const forecasted = ConsumptionBudgetResourceGroupThresholdType._(
    TfArgLiteral('Forecasted'),
  );

  static const List<ConsumptionBudgetResourceGroupThresholdType> values = [
    actual,
    forecasted,
  ];
}

/// Typed helper for the `time_period` block of
/// `azurerm_consumption_budget_resource_group` (derived from provider schema).
@immutable
final class ConsumptionBudgetResourceGroupTimePeriod {
  const ConsumptionBudgetResourceGroupTimePeriod({
    this.endDate,
    required this.startDate,
  });

  final TfArg<String>? endDate;

  final TfArg<String> startDate;

  @internal
  Map<String, Object?> encode() => {
    'end_date': ?endDate?.toTfJson(),
    'start_date': startDate.toTfJson(),
  };
}

/// Factory wrapper for `azurerm_consumption_budget_resource_group`.
final class AzurermConsumptionBudgetResourceGroup extends Resource {
  AzurermConsumptionBudgetResourceGroup(
    super.localName, {
    required TfArg<num> amount,
    TfArg<String>? etag,
    required TfArg<String> name,
    required RefTo<AzurermResourceGroup> resourceGroupId,
    ConsumptionBudgetResourceGroupTimeGrain? timeGrain,
    ConsumptionBudgetResourceGroupFilter? filter,
    required List<ConsumptionBudgetResourceGroupNotification> notification,
    required ConsumptionBudgetResourceGroupTimePeriod timePeriod,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'amount': amount,
           'etag': ?etag,
           'name': name,
           'resource_group_id': resourceGroupId.encodeAs('id'),
           'time_grain': ?timeGrain,
           if (filter != null) 'filter': TfArg.literal(filter.encode()),
           'notification': TfArg.literal([
             for (final e in notification) e.encode(),
           ]),
           'time_period': TfArg.literal(timePeriod.encode()),
         },
       );

  static const String tfType = 'azurerm_consumption_budget_resource_group';

  @override
  Set<String> get sensitiveFields =>
      _azurermConsumptionBudgetResourceGroupSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermConsumptionBudgetResourceGroup>`.
  RefTo<AzurermConsumptionBudgetResourceGroup> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `amount` attribute.
  TfRef<num> get amount => TfRef.attribute<num>(this, 'amount');

  /// Reference to `etag` attribute.
  TfRef<String> get etag => TfRef.attribute<String>(this, 'etag');

  /// Reference to `resource_group_id` attribute.
  TfRef<String> get resourceGroupId =>
      TfRef.attribute<String>(this, 'resource_group_id');

  /// Reference to `time_grain` attribute.
  TfRef<String> get timeGrain => TfRef.attribute<String>(this, 'time_grain');
}
