// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../management/azurerm_management_group.dart'
    show AzurermManagementGroup;

/// Sensitive field paths for `azurerm_consumption_budget_management_group`.
const Set<String> _azurermConsumptionBudgetManagementGroupSensitive =
    <String>{};

/// Consumption Budget Management Group Time enum for `time_grain`.
extension type const ConsumptionBudgetManagementGroupTimeGrain._(
  TfArg<String> _
)
    implements TfArg<String> {
  ConsumptionBudgetManagementGroupTimeGrain.variable(String name)
    : this._(TfArg.variable(name));
  ConsumptionBudgetManagementGroupTimeGrain.expression(String template)
    : this._(TfArg.expression(template));
  const ConsumptionBudgetManagementGroupTimeGrain.arg(TfArg<String> arg)
    : this._(arg);

  static const annually = ConsumptionBudgetManagementGroupTimeGrain._(
    TfArgLiteral('Annually'),
  );
  static const billingAnnual = ConsumptionBudgetManagementGroupTimeGrain._(
    TfArgLiteral('BillingAnnual'),
  );
  static const billingMonth = ConsumptionBudgetManagementGroupTimeGrain._(
    TfArgLiteral('BillingMonth'),
  );
  static const billingQuarter = ConsumptionBudgetManagementGroupTimeGrain._(
    TfArgLiteral('BillingQuarter'),
  );
  static const monthly = ConsumptionBudgetManagementGroupTimeGrain._(
    TfArgLiteral('Monthly'),
  );
  static const quarterly = ConsumptionBudgetManagementGroupTimeGrain._(
    TfArgLiteral('Quarterly'),
  );

  static const List<ConsumptionBudgetManagementGroupTimeGrain> values = [
    annually,
    billingAnnual,
    billingMonth,
    billingQuarter,
    monthly,
    quarterly,
  ];
}

/// Typed helper for the `filter` block of
/// `azurerm_consumption_budget_management_group` (derived from provider schema).
@immutable
final class ConsumptionBudgetManagementGroupFilter {
  const ConsumptionBudgetManagementGroupFilter({this.dimension, this.tag});

  final List<ConsumptionBudgetManagementGroupDimension>? dimension;

  final List<ConsumptionBudgetManagementGroupTag>? tag;

  @internal
  Map<String, Object?> encode() => {
    if (dimension != null)
      'dimension': [for (final e in dimension!) e.encode()],
    if (tag != null) 'tag': [for (final e in tag!) e.encode()],
  };
}

/// Typed helper for the `filter.dimension` block of
/// `azurerm_consumption_budget_management_group` (derived from provider schema).
@immutable
final class ConsumptionBudgetManagementGroupDimension {
  const ConsumptionBudgetManagementGroupDimension({
    required this.name,
    this.operator,
    required this.values,
  });

  final ConsumptionBudgetManagementGroupDimensionName name;

  final ConsumptionBudgetManagementGroupDimensionOperator? operator;

  final TfArg<List<String>> values;

  @internal
  Map<String, Object?> encode() => {
    'name': name.toTfJson(),
    'operator': ?operator?.toTfJson(),
    'values': values.toTfJson(),
  };
}

/// `name` — derived from the provider schema description.
extension type const ConsumptionBudgetManagementGroupDimensionName._(
  TfArg<String> _
)
    implements TfArg<String> {
  ConsumptionBudgetManagementGroupDimensionName.variable(String name)
    : this._(TfArg.variable(name));
  ConsumptionBudgetManagementGroupDimensionName.expression(String template)
    : this._(TfArg.expression(template));
  const ConsumptionBudgetManagementGroupDimensionName.arg(TfArg<String> arg)
    : this._(arg);

  static const chargeType = ConsumptionBudgetManagementGroupDimensionName._(
    TfArgLiteral('ChargeType'),
  );
  static const frequency = ConsumptionBudgetManagementGroupDimensionName._(
    TfArgLiteral('Frequency'),
  );
  static const invoiceId = ConsumptionBudgetManagementGroupDimensionName._(
    TfArgLiteral('InvoiceId'),
  );
  static const meter = ConsumptionBudgetManagementGroupDimensionName._(
    TfArgLiteral('Meter'),
  );
  static const meterCategory = ConsumptionBudgetManagementGroupDimensionName._(
    TfArgLiteral('MeterCategory'),
  );
  static const meterSubCategory =
      ConsumptionBudgetManagementGroupDimensionName._(
        TfArgLiteral('MeterSubCategory'),
      );
  static const partNumber = ConsumptionBudgetManagementGroupDimensionName._(
    TfArgLiteral('PartNumber'),
  );
  static const pricingModel = ConsumptionBudgetManagementGroupDimensionName._(
    TfArgLiteral('PricingModel'),
  );
  static const product = ConsumptionBudgetManagementGroupDimensionName._(
    TfArgLiteral('Product'),
  );
  static const productOrderId = ConsumptionBudgetManagementGroupDimensionName._(
    TfArgLiteral('ProductOrderId'),
  );
  static const productOrderName =
      ConsumptionBudgetManagementGroupDimensionName._(
        TfArgLiteral('ProductOrderName'),
      );
  static const publisherType = ConsumptionBudgetManagementGroupDimensionName._(
    TfArgLiteral('PublisherType'),
  );
  static const reservationId = ConsumptionBudgetManagementGroupDimensionName._(
    TfArgLiteral('ReservationId'),
  );
  static const reservationName =
      ConsumptionBudgetManagementGroupDimensionName._(
        TfArgLiteral('ReservationName'),
      );
  static const resourceGroupName =
      ConsumptionBudgetManagementGroupDimensionName._(
        TfArgLiteral('ResourceGroupName'),
      );
  static const resourceGuid = ConsumptionBudgetManagementGroupDimensionName._(
    TfArgLiteral('ResourceGuid'),
  );
  static const resourceId = ConsumptionBudgetManagementGroupDimensionName._(
    TfArgLiteral('ResourceId'),
  );
  static const resourceLocation =
      ConsumptionBudgetManagementGroupDimensionName._(
        TfArgLiteral('ResourceLocation'),
      );
  static const resourceType = ConsumptionBudgetManagementGroupDimensionName._(
    TfArgLiteral('ResourceType'),
  );
  static const serviceFamily = ConsumptionBudgetManagementGroupDimensionName._(
    TfArgLiteral('ServiceFamily'),
  );
  static const serviceName = ConsumptionBudgetManagementGroupDimensionName._(
    TfArgLiteral('ServiceName'),
  );
  static const subscriptionId = ConsumptionBudgetManagementGroupDimensionName._(
    TfArgLiteral('SubscriptionID'),
  );
  static const subscriptionName =
      ConsumptionBudgetManagementGroupDimensionName._(
        TfArgLiteral('SubscriptionName'),
      );
  static const unitOfMeasure = ConsumptionBudgetManagementGroupDimensionName._(
    TfArgLiteral('UnitOfMeasure'),
  );

  static const List<ConsumptionBudgetManagementGroupDimensionName> values = [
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
extension type const ConsumptionBudgetManagementGroupDimensionOperator._(
  TfArg<String> _
)
    implements TfArg<String> {
  ConsumptionBudgetManagementGroupDimensionOperator.variable(String name)
    : this._(TfArg.variable(name));
  ConsumptionBudgetManagementGroupDimensionOperator.expression(String template)
    : this._(TfArg.expression(template));
  const ConsumptionBudgetManagementGroupDimensionOperator.arg(TfArg<String> arg)
    : this._(arg);

  static const inCase = ConsumptionBudgetManagementGroupDimensionOperator._(
    TfArgLiteral('In'),
  );

  static const List<ConsumptionBudgetManagementGroupDimensionOperator> values =
      [inCase];
}

/// Typed helper for the `filter.tag` block of
/// `azurerm_consumption_budget_management_group` (derived from provider schema).
@immutable
final class ConsumptionBudgetManagementGroupTag {
  const ConsumptionBudgetManagementGroupTag({
    required this.name,
    this.operator,
    required this.values,
  });

  final TfArg<String> name;

  final ConsumptionBudgetManagementGroupDimensionOperator? operator;

  final TfArg<List<String>> values;

  @internal
  Map<String, Object?> encode() => {
    'name': name.toTfJson(),
    'operator': ?operator?.toTfJson(),
    'values': values.toTfJson(),
  };
}

/// Typed helper for the `notification` block of
/// `azurerm_consumption_budget_management_group` (derived from provider schema).
@immutable
final class ConsumptionBudgetManagementGroupNotification {
  const ConsumptionBudgetManagementGroupNotification({
    required this.contactEmails,
    this.enabled,
    required this.operator,
    required this.threshold,
    this.thresholdType,
  });

  final TfArg<List<String>> contactEmails;

  final TfArg<bool>? enabled;

  final ConsumptionBudgetManagementGroupOperator operator;

  final TfArg<num> threshold;

  final ConsumptionBudgetManagementGroupThresholdType? thresholdType;

  @internal
  Map<String, Object?> encode() => {
    'contact_emails': contactEmails.toTfJson(),
    'enabled': ?enabled?.toTfJson(),
    'operator': operator.toTfJson(),
    'threshold': threshold.toTfJson(),
    'threshold_type': ?thresholdType?.toTfJson(),
  };
}

/// `operator` — derived from the provider schema description.
extension type const ConsumptionBudgetManagementGroupOperator._(TfArg<String> _)
    implements TfArg<String> {
  ConsumptionBudgetManagementGroupOperator.variable(String name)
    : this._(TfArg.variable(name));
  ConsumptionBudgetManagementGroupOperator.expression(String template)
    : this._(TfArg.expression(template));
  const ConsumptionBudgetManagementGroupOperator.arg(TfArg<String> arg)
    : this._(arg);

  static const equalTo = ConsumptionBudgetManagementGroupOperator._(
    TfArgLiteral('EqualTo'),
  );
  static const greaterThan = ConsumptionBudgetManagementGroupOperator._(
    TfArgLiteral('GreaterThan'),
  );
  static const greaterThanOrEqualTo =
      ConsumptionBudgetManagementGroupOperator._(
        TfArgLiteral('GreaterThanOrEqualTo'),
      );

  static const List<ConsumptionBudgetManagementGroupOperator> values = [
    equalTo,
    greaterThan,
    greaterThanOrEqualTo,
  ];
}

/// `threshold_type` — derived from the provider schema description.
extension type const ConsumptionBudgetManagementGroupThresholdType._(
  TfArg<String> _
)
    implements TfArg<String> {
  ConsumptionBudgetManagementGroupThresholdType.variable(String name)
    : this._(TfArg.variable(name));
  ConsumptionBudgetManagementGroupThresholdType.expression(String template)
    : this._(TfArg.expression(template));
  const ConsumptionBudgetManagementGroupThresholdType.arg(TfArg<String> arg)
    : this._(arg);

  static const actual = ConsumptionBudgetManagementGroupThresholdType._(
    TfArgLiteral('Actual'),
  );
  static const forecasted = ConsumptionBudgetManagementGroupThresholdType._(
    TfArgLiteral('Forecasted'),
  );

  static const List<ConsumptionBudgetManagementGroupThresholdType> values = [
    actual,
    forecasted,
  ];
}

/// Typed helper for the `time_period` block of
/// `azurerm_consumption_budget_management_group` (derived from provider schema).
@immutable
final class ConsumptionBudgetManagementGroupTimePeriod {
  const ConsumptionBudgetManagementGroupTimePeriod({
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

/// Factory wrapper for `azurerm_consumption_budget_management_group`.
final class AzurermConsumptionBudgetManagementGroup extends Resource {
  AzurermConsumptionBudgetManagementGroup(
    super.localName, {
    required TfArg<num> amount,
    TfArg<String>? etag,
    required RefTo<AzurermManagementGroup> managementGroupId,
    required TfArg<String> name,
    ConsumptionBudgetManagementGroupTimeGrain? timeGrain,
    ConsumptionBudgetManagementGroupFilter? filter,
    required List<ConsumptionBudgetManagementGroupNotification> notification,
    required ConsumptionBudgetManagementGroupTimePeriod timePeriod,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'amount': amount,
           'etag': ?etag,
           'management_group_id': managementGroupId.encodeAs('id'),
           'name': name,
           'time_grain': ?timeGrain,
           if (filter != null) 'filter': TfArg.literal(filter.encode()),
           'notification': TfArg.literal([
             for (final e in notification) e.encode(),
           ]),
           'time_period': TfArg.literal(timePeriod.encode()),
         },
       );

  static const String tfType = 'azurerm_consumption_budget_management_group';

  @override
  Set<String> get sensitiveFields =>
      _azurermConsumptionBudgetManagementGroupSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermConsumptionBudgetManagementGroup>`.
  RefTo<AzurermConsumptionBudgetManagementGroup> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `amount` attribute.
  TfRef<num> get amount => TfRef.attribute<num>(this, 'amount');

  /// Reference to `etag` attribute.
  TfRef<String> get etag => TfRef.attribute<String>(this, 'etag');

  /// Reference to `management_group_id` attribute.
  TfRef<String> get managementGroupId =>
      TfRef.attribute<String>(this, 'management_group_id');

  /// Reference to `time_grain` attribute.
  TfRef<String> get timeGrain => TfRef.attribute<String>(this, 'time_grain');
}
