// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../monitor/azurerm_monitor_action_group.dart'
    show AzurermMonitorActionGroup;

/// Sensitive field paths for `azurerm_consumption_budget_subscription`.
const Set<String> _azurermConsumptionBudgetSubscriptionSensitive = <String>{};

/// Consumption Budget Subscription Time enum for `time_grain`.
extension type const ConsumptionBudgetSubscriptionTimeGrain._(TfArg<String> _)
    implements TfArg<String> {
  ConsumptionBudgetSubscriptionTimeGrain.variable(String name)
    : this._(TfArg.variable(name));
  ConsumptionBudgetSubscriptionTimeGrain.expression(String template)
    : this._(TfArg.expression(template));
  const ConsumptionBudgetSubscriptionTimeGrain.arg(TfArg<String> arg)
    : this._(arg);

  static const annually = ConsumptionBudgetSubscriptionTimeGrain._(
    TfArgLiteral('Annually'),
  );
  static const billingAnnual = ConsumptionBudgetSubscriptionTimeGrain._(
    TfArgLiteral('BillingAnnual'),
  );
  static const billingMonth = ConsumptionBudgetSubscriptionTimeGrain._(
    TfArgLiteral('BillingMonth'),
  );
  static const billingQuarter = ConsumptionBudgetSubscriptionTimeGrain._(
    TfArgLiteral('BillingQuarter'),
  );
  static const monthly = ConsumptionBudgetSubscriptionTimeGrain._(
    TfArgLiteral('Monthly'),
  );
  static const quarterly = ConsumptionBudgetSubscriptionTimeGrain._(
    TfArgLiteral('Quarterly'),
  );

  static const List<ConsumptionBudgetSubscriptionTimeGrain> values = [
    annually,
    billingAnnual,
    billingMonth,
    billingQuarter,
    monthly,
    quarterly,
  ];
}

/// Typed helper for the `filter` block of
/// `azurerm_consumption_budget_subscription` (derived from provider schema).
@immutable
final class ConsumptionBudgetSubscriptionFilter {
  const ConsumptionBudgetSubscriptionFilter({this.dimension, this.tag});

  final List<ConsumptionBudgetSubscriptionDimension>? dimension;

  final List<ConsumptionBudgetSubscriptionTag>? tag;

  @internal
  Map<String, Object?> encode() => {
    if (dimension != null)
      'dimension': [for (final e in dimension!) e.encode()],
    if (tag != null) 'tag': [for (final e in tag!) e.encode()],
  };
}

/// Typed helper for the `filter.dimension` block of
/// `azurerm_consumption_budget_subscription` (derived from provider schema).
@immutable
final class ConsumptionBudgetSubscriptionDimension {
  const ConsumptionBudgetSubscriptionDimension({
    required this.name,
    this.operator,
    required this.values,
  });

  final ConsumptionBudgetSubscriptionDimensionName name;

  final ConsumptionBudgetSubscriptionDimensionOperator? operator;

  final TfArg<List<String>> values;

  @internal
  Map<String, Object?> encode() => {
    'name': name.toTfJson(),
    'operator': ?operator?.toTfJson(),
    'values': values.toTfJson(),
  };
}

/// `name` — derived from the provider schema description.
extension type const ConsumptionBudgetSubscriptionDimensionName._(
  TfArg<String> _
)
    implements TfArg<String> {
  ConsumptionBudgetSubscriptionDimensionName.variable(String name)
    : this._(TfArg.variable(name));
  ConsumptionBudgetSubscriptionDimensionName.expression(String template)
    : this._(TfArg.expression(template));
  const ConsumptionBudgetSubscriptionDimensionName.arg(TfArg<String> arg)
    : this._(arg);

  static const chargeType = ConsumptionBudgetSubscriptionDimensionName._(
    TfArgLiteral('ChargeType'),
  );
  static const frequency = ConsumptionBudgetSubscriptionDimensionName._(
    TfArgLiteral('Frequency'),
  );
  static const invoiceId = ConsumptionBudgetSubscriptionDimensionName._(
    TfArgLiteral('InvoiceId'),
  );
  static const meter = ConsumptionBudgetSubscriptionDimensionName._(
    TfArgLiteral('Meter'),
  );
  static const meterCategory = ConsumptionBudgetSubscriptionDimensionName._(
    TfArgLiteral('MeterCategory'),
  );
  static const meterSubCategory = ConsumptionBudgetSubscriptionDimensionName._(
    TfArgLiteral('MeterSubCategory'),
  );
  static const partNumber = ConsumptionBudgetSubscriptionDimensionName._(
    TfArgLiteral('PartNumber'),
  );
  static const pricingModel = ConsumptionBudgetSubscriptionDimensionName._(
    TfArgLiteral('PricingModel'),
  );
  static const product = ConsumptionBudgetSubscriptionDimensionName._(
    TfArgLiteral('Product'),
  );
  static const productOrderId = ConsumptionBudgetSubscriptionDimensionName._(
    TfArgLiteral('ProductOrderId'),
  );
  static const productOrderName = ConsumptionBudgetSubscriptionDimensionName._(
    TfArgLiteral('ProductOrderName'),
  );
  static const publisherType = ConsumptionBudgetSubscriptionDimensionName._(
    TfArgLiteral('PublisherType'),
  );
  static const reservationId = ConsumptionBudgetSubscriptionDimensionName._(
    TfArgLiteral('ReservationId'),
  );
  static const reservationName = ConsumptionBudgetSubscriptionDimensionName._(
    TfArgLiteral('ReservationName'),
  );
  static const resourceGroupName = ConsumptionBudgetSubscriptionDimensionName._(
    TfArgLiteral('ResourceGroupName'),
  );
  static const resourceGuid = ConsumptionBudgetSubscriptionDimensionName._(
    TfArgLiteral('ResourceGuid'),
  );
  static const resourceId = ConsumptionBudgetSubscriptionDimensionName._(
    TfArgLiteral('ResourceId'),
  );
  static const resourceLocation = ConsumptionBudgetSubscriptionDimensionName._(
    TfArgLiteral('ResourceLocation'),
  );
  static const resourceType = ConsumptionBudgetSubscriptionDimensionName._(
    TfArgLiteral('ResourceType'),
  );
  static const serviceFamily = ConsumptionBudgetSubscriptionDimensionName._(
    TfArgLiteral('ServiceFamily'),
  );
  static const serviceName = ConsumptionBudgetSubscriptionDimensionName._(
    TfArgLiteral('ServiceName'),
  );
  static const subscriptionId = ConsumptionBudgetSubscriptionDimensionName._(
    TfArgLiteral('SubscriptionID'),
  );
  static const subscriptionName = ConsumptionBudgetSubscriptionDimensionName._(
    TfArgLiteral('SubscriptionName'),
  );
  static const unitOfMeasure = ConsumptionBudgetSubscriptionDimensionName._(
    TfArgLiteral('UnitOfMeasure'),
  );

  static const List<ConsumptionBudgetSubscriptionDimensionName> values = [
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
extension type const ConsumptionBudgetSubscriptionDimensionOperator._(
  TfArg<String> _
)
    implements TfArg<String> {
  ConsumptionBudgetSubscriptionDimensionOperator.variable(String name)
    : this._(TfArg.variable(name));
  ConsumptionBudgetSubscriptionDimensionOperator.expression(String template)
    : this._(TfArg.expression(template));
  const ConsumptionBudgetSubscriptionDimensionOperator.arg(TfArg<String> arg)
    : this._(arg);

  static const inCase = ConsumptionBudgetSubscriptionDimensionOperator._(
    TfArgLiteral('In'),
  );

  static const List<ConsumptionBudgetSubscriptionDimensionOperator> values = [
    inCase,
  ];
}

/// Typed helper for the `filter.tag` block of
/// `azurerm_consumption_budget_subscription` (derived from provider schema).
@immutable
final class ConsumptionBudgetSubscriptionTag {
  const ConsumptionBudgetSubscriptionTag({
    required this.name,
    this.operator,
    required this.values,
  });

  final TfArg<String> name;

  final ConsumptionBudgetSubscriptionDimensionOperator? operator;

  final TfArg<List<String>> values;

  @internal
  Map<String, Object?> encode() => {
    'name': name.toTfJson(),
    'operator': ?operator?.toTfJson(),
    'values': values.toTfJson(),
  };
}

/// Typed helper for the `notification` block of
/// `azurerm_consumption_budget_subscription` (derived from provider schema).
@immutable
final class ConsumptionBudgetSubscriptionNotification {
  const ConsumptionBudgetSubscriptionNotification({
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

  final ConsumptionBudgetSubscriptionOperator operator;

  final TfArg<num> threshold;

  final ConsumptionBudgetSubscriptionThresholdType? thresholdType;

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
extension type const ConsumptionBudgetSubscriptionOperator._(TfArg<String> _)
    implements TfArg<String> {
  ConsumptionBudgetSubscriptionOperator.variable(String name)
    : this._(TfArg.variable(name));
  ConsumptionBudgetSubscriptionOperator.expression(String template)
    : this._(TfArg.expression(template));
  const ConsumptionBudgetSubscriptionOperator.arg(TfArg<String> arg)
    : this._(arg);

  static const equalTo = ConsumptionBudgetSubscriptionOperator._(
    TfArgLiteral('EqualTo'),
  );
  static const greaterThan = ConsumptionBudgetSubscriptionOperator._(
    TfArgLiteral('GreaterThan'),
  );
  static const greaterThanOrEqualTo = ConsumptionBudgetSubscriptionOperator._(
    TfArgLiteral('GreaterThanOrEqualTo'),
  );

  static const List<ConsumptionBudgetSubscriptionOperator> values = [
    equalTo,
    greaterThan,
    greaterThanOrEqualTo,
  ];
}

/// `threshold_type` — derived from the provider schema description.
extension type const ConsumptionBudgetSubscriptionThresholdType._(
  TfArg<String> _
)
    implements TfArg<String> {
  ConsumptionBudgetSubscriptionThresholdType.variable(String name)
    : this._(TfArg.variable(name));
  ConsumptionBudgetSubscriptionThresholdType.expression(String template)
    : this._(TfArg.expression(template));
  const ConsumptionBudgetSubscriptionThresholdType.arg(TfArg<String> arg)
    : this._(arg);

  static const actual = ConsumptionBudgetSubscriptionThresholdType._(
    TfArgLiteral('Actual'),
  );
  static const forecasted = ConsumptionBudgetSubscriptionThresholdType._(
    TfArgLiteral('Forecasted'),
  );

  static const List<ConsumptionBudgetSubscriptionThresholdType> values = [
    actual,
    forecasted,
  ];
}

/// Typed helper for the `time_period` block of
/// `azurerm_consumption_budget_subscription` (derived from provider schema).
@immutable
final class ConsumptionBudgetSubscriptionTimePeriod {
  const ConsumptionBudgetSubscriptionTimePeriod({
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

/// Factory wrapper for `azurerm_consumption_budget_subscription`.
final class AzurermConsumptionBudgetSubscription extends Resource {
  AzurermConsumptionBudgetSubscription(
    super.localName, {
    required TfArg<num> amount,
    TfArg<String>? etag,
    required TfArg<String> name,
    required TfArg<String> subscriptionId,
    ConsumptionBudgetSubscriptionTimeGrain? timeGrain,
    ConsumptionBudgetSubscriptionFilter? filter,
    required List<ConsumptionBudgetSubscriptionNotification> notification,
    required ConsumptionBudgetSubscriptionTimePeriod timePeriod,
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
           'subscription_id': subscriptionId,
           'time_grain': ?timeGrain,
           if (filter != null) 'filter': TfArg.literal(filter.encode()),
           'notification': TfArg.literal([
             for (final e in notification) e.encode(),
           ]),
           'time_period': TfArg.literal(timePeriod.encode()),
         },
       );

  static const String tfType = 'azurerm_consumption_budget_subscription';

  @override
  Set<String> get sensitiveFields =>
      _azurermConsumptionBudgetSubscriptionSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermConsumptionBudgetSubscription>`.
  RefTo<AzurermConsumptionBudgetSubscription> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `amount` attribute.
  TfRef<num> get amount => TfRef.attribute<num>(this, 'amount');

  /// Reference to `etag` attribute.
  TfRef<String> get etag => TfRef.attribute<String>(this, 'etag');

  /// Reference to `subscription_id` attribute.
  TfRef<String> get subscriptionId =>
      TfRef.attribute<String>(this, 'subscription_id');

  /// Reference to `time_grain` attribute.
  TfRef<String> get timeGrain => TfRef.attribute<String>(this, 'time_grain');
}
