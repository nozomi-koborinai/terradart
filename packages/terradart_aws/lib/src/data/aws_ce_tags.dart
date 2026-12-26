// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

/// Sensitive field paths for `aws_ce_tags`.
const Set<String> _awsCeTagsSensitive = <String>{};

/// At most one of `search_string`, `sort_by` on `data.aws_ce_tags`: the provider rejects
/// more than one, so each variant sets one of them and a
/// null choice sets none.
///
/// Pick one with a dot shorthand: `.searchString(...)`.
sealed class DataCeTagsQuery {
  const DataCeTagsQuery();

  /// Sets `search_string`.
  const factory DataCeTagsQuery.searchString(TfArg<String> searchString) =
      DataCeTagsQuerySearchString;

  /// Sets `sort_by`.
  const factory DataCeTagsQuery.sortBy(List<DataCeTagsSortBy> sortBy) =
      DataCeTagsQuerySortBy;

  /// The Terraform argument this choice sets.
  @internal
  String get blockKey;

  @internal
  Map<String, Object?> encode();

  /// The resource arguments behind [encode], as the caller's
  /// [TfArg]s.
  @internal
  Map<String, TfArg<Object?>> get argMap;
}

/// The [DataCeTagsQuery.searchString] choice: sets `search_string`.
final class DataCeTagsQuerySearchString extends DataCeTagsQuery {
  const DataCeTagsQuerySearchString(this.searchString);

  final TfArg<String> searchString;

  @internal
  @override
  String get blockKey => 'search_string';

  @internal
  @override
  Map<String, Object?> encode() => {'search_string': searchString.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'search_string': searchString};
}

/// The [DataCeTagsQuery.sortBy] choice: sets `sort_by`.
final class DataCeTagsQuerySortBy extends DataCeTagsQuery {
  const DataCeTagsQuerySortBy(this.sortBy);

  final List<DataCeTagsSortBy> sortBy;

  @internal
  @override
  String get blockKey => 'sort_by';

  @internal
  @override
  Map<String, Object?> encode() => {
    'sort_by': [for (final e in sortBy) e.encode()],
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'sort_by': TfArg.literal([for (final e in sortBy) e.encode()]),
  };
}

/// Typed helper for the `filter` block of
/// `aws_ce_tags` (derived from provider schema).
@immutable
final class DataCeTagsFilter {
  const DataCeTagsFilter({
    this.and,
    this.costCategory,
    this.dimension,
    this.not,
    this.or,
    this.tags,
  });

  final List<DataCeTagsAnd>? and;

  final DataCeTagsCostCategory? costCategory;

  final DataCeTagsDimension? dimension;

  final DataCeTagsNot? not;

  final List<DataCeTagsOr>? or;

  final DataCeTagsFilterTags? tags;

  @internal
  Map<String, Object?> encode() => {
    if (and != null) 'and': [for (final e in and!) e.encode()],
    'cost_category': ?costCategory?.encode(),
    'dimension': ?dimension?.encode(),
    'not': ?not?.encode(),
    if (or != null) 'or': [for (final e in or!) e.encode()],
    'tags': ?tags?.encode(),
  };
}

/// Typed helper for the `filter.and` block of
/// `aws_ce_tags` (derived from provider schema).
@immutable
final class DataCeTagsAnd {
  const DataCeTagsAnd({this.costCategory, this.dimension, this.tags});

  final DataCeTagsCostCategory? costCategory;

  final DataCeTagsDimension? dimension;

  final DataCeTagsFilterTags? tags;

  @internal
  Map<String, Object?> encode() => {
    'cost_category': ?costCategory?.encode(),
    'dimension': ?dimension?.encode(),
    'tags': ?tags?.encode(),
  };
}

/// Typed helper for the `filter.cost_category` block of
/// `aws_ce_tags` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class DataCeTagsCostCategory {
  const DataCeTagsCostCategory({this.key, this.matchOptions, this.values});

  final TfArg<String>? key;

  final List<DataCeTagsMatchOptions>? matchOptions;

  final TfArg<List<String>>? values;

  @internal
  Map<String, Object?> encode() => {
    'key': ?key?.toTfJson(),
    'match_options': ?matchOptions?.toTfJson(),
    'values': ?values?.toTfJson(),
  };
}

/// `match_options` — derived from the provider schema description.
extension type const DataCeTagsMatchOptions._(TfArg<String> _)
    implements TfArg<String> {
  DataCeTagsMatchOptions.variable(String name) : this._(TfArg.variable(name));
  DataCeTagsMatchOptions.expression(String template)
    : this._(TfArg.expression(template));
  const DataCeTagsMatchOptions.arg(TfArg<String> arg) : this._(arg);
  DataCeTagsMatchOptions.allOf(TfArg<List<String>> whole)
    : this._(TfArgAll(whole));

  static const equals = DataCeTagsMatchOptions._(TfArgLiteral('EQUALS'));
  static const absent = DataCeTagsMatchOptions._(TfArgLiteral('ABSENT'));
  static const startsWith = DataCeTagsMatchOptions._(
    TfArgLiteral('STARTS_WITH'),
  );
  static const endsWith = DataCeTagsMatchOptions._(TfArgLiteral('ENDS_WITH'));
  static const contains = DataCeTagsMatchOptions._(TfArgLiteral('CONTAINS'));
  static const caseSensitive = DataCeTagsMatchOptions._(
    TfArgLiteral('CASE_SENSITIVE'),
  );
  static const caseInsensitive = DataCeTagsMatchOptions._(
    TfArgLiteral('CASE_INSENSITIVE'),
  );
  static const greaterThanOrEqual = DataCeTagsMatchOptions._(
    TfArgLiteral('GREATER_THAN_OR_EQUAL'),
  );

  static const List<DataCeTagsMatchOptions> values = [
    equals,
    absent,
    startsWith,
    endsWith,
    contains,
    caseSensitive,
    caseInsensitive,
    greaterThanOrEqual,
  ];
}

/// Typed helper for the `filter.dimension` block of
/// `aws_ce_tags` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class DataCeTagsDimension {
  const DataCeTagsDimension({this.key, this.matchOptions, this.values});

  final DataCeTagsKey? key;

  final List<DataCeTagsMatchOptions>? matchOptions;

  final TfArg<List<String>>? values;

  @internal
  Map<String, Object?> encode() => {
    'key': ?key?.toTfJson(),
    'match_options': ?matchOptions?.toTfJson(),
    'values': ?values?.toTfJson(),
  };
}

/// `key` — derived from the provider schema description.
extension type const DataCeTagsKey._(TfArg<String> _) implements TfArg<String> {
  DataCeTagsKey.variable(String name) : this._(TfArg.variable(name));
  DataCeTagsKey.expression(String template)
    : this._(TfArg.expression(template));
  const DataCeTagsKey.arg(TfArg<String> arg) : this._(arg);

  static const az = DataCeTagsKey._(TfArgLiteral('AZ'));
  static const instanceType = DataCeTagsKey._(TfArgLiteral('INSTANCE_TYPE'));
  static const linkedAccount = DataCeTagsKey._(TfArgLiteral('LINKED_ACCOUNT'));
  static const payerAccount = DataCeTagsKey._(TfArgLiteral('PAYER_ACCOUNT'));
  static const linkedAccountName = DataCeTagsKey._(
    TfArgLiteral('LINKED_ACCOUNT_NAME'),
  );
  static const operation = DataCeTagsKey._(TfArgLiteral('OPERATION'));
  static const purchaseType = DataCeTagsKey._(TfArgLiteral('PURCHASE_TYPE'));
  static const region = DataCeTagsKey._(TfArgLiteral('REGION'));
  static const service = DataCeTagsKey._(TfArgLiteral('SERVICE'));
  static const serviceCode = DataCeTagsKey._(TfArgLiteral('SERVICE_CODE'));
  static const usageType = DataCeTagsKey._(TfArgLiteral('USAGE_TYPE'));
  static const usageTypeGroup = DataCeTagsKey._(
    TfArgLiteral('USAGE_TYPE_GROUP'),
  );
  static const recordType = DataCeTagsKey._(TfArgLiteral('RECORD_TYPE'));
  static const operatingSystem = DataCeTagsKey._(
    TfArgLiteral('OPERATING_SYSTEM'),
  );
  static const tenancy = DataCeTagsKey._(TfArgLiteral('TENANCY'));
  static const scope = DataCeTagsKey._(TfArgLiteral('SCOPE'));
  static const platform = DataCeTagsKey._(TfArgLiteral('PLATFORM'));
  static const subscriptionId = DataCeTagsKey._(
    TfArgLiteral('SUBSCRIPTION_ID'),
  );
  static const legalEntityName = DataCeTagsKey._(
    TfArgLiteral('LEGAL_ENTITY_NAME'),
  );
  static const deploymentOption = DataCeTagsKey._(
    TfArgLiteral('DEPLOYMENT_OPTION'),
  );
  static const databaseEngine = DataCeTagsKey._(
    TfArgLiteral('DATABASE_ENGINE'),
  );
  static const cacheEngine = DataCeTagsKey._(TfArgLiteral('CACHE_ENGINE'));
  static const instanceTypeFamily = DataCeTagsKey._(
    TfArgLiteral('INSTANCE_TYPE_FAMILY'),
  );
  static const billingEntity = DataCeTagsKey._(TfArgLiteral('BILLING_ENTITY'));
  static const reservationId = DataCeTagsKey._(TfArgLiteral('RESERVATION_ID'));
  static const resourceId = DataCeTagsKey._(TfArgLiteral('RESOURCE_ID'));
  static const rightsizingType = DataCeTagsKey._(
    TfArgLiteral('RIGHTSIZING_TYPE'),
  );
  static const savingsPlansType = DataCeTagsKey._(
    TfArgLiteral('SAVINGS_PLANS_TYPE'),
  );
  static const savingsPlanArn = DataCeTagsKey._(
    TfArgLiteral('SAVINGS_PLAN_ARN'),
  );
  static const paymentOption = DataCeTagsKey._(TfArgLiteral('PAYMENT_OPTION'));
  static const agreementEndDateTimeAfter = DataCeTagsKey._(
    TfArgLiteral('AGREEMENT_END_DATE_TIME_AFTER'),
  );
  static const agreementEndDateTimeBefore = DataCeTagsKey._(
    TfArgLiteral('AGREEMENT_END_DATE_TIME_BEFORE'),
  );
  static const invoicingEntity = DataCeTagsKey._(
    TfArgLiteral('INVOICING_ENTITY'),
  );
  static const anomalyTotalImpactAbsolute = DataCeTagsKey._(
    TfArgLiteral('ANOMALY_TOTAL_IMPACT_ABSOLUTE'),
  );
  static const anomalyTotalImpactPercentage = DataCeTagsKey._(
    TfArgLiteral('ANOMALY_TOTAL_IMPACT_PERCENTAGE'),
  );
  static const productAttribute = DataCeTagsKey._(
    TfArgLiteral('PRODUCT_ATTRIBUTE'),
  );

  static const List<DataCeTagsKey> values = [
    az,
    instanceType,
    linkedAccount,
    payerAccount,
    linkedAccountName,
    operation,
    purchaseType,
    region,
    service,
    serviceCode,
    usageType,
    usageTypeGroup,
    recordType,
    operatingSystem,
    tenancy,
    scope,
    platform,
    subscriptionId,
    legalEntityName,
    deploymentOption,
    databaseEngine,
    cacheEngine,
    instanceTypeFamily,
    billingEntity,
    reservationId,
    resourceId,
    rightsizingType,
    savingsPlansType,
    savingsPlanArn,
    paymentOption,
    agreementEndDateTimeAfter,
    agreementEndDateTimeBefore,
    invoicingEntity,
    anomalyTotalImpactAbsolute,
    anomalyTotalImpactPercentage,
    productAttribute,
  ];
}

/// Typed helper for the `filter.tags` block of
/// `aws_ce_tags` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class DataCeTagsFilterTags {
  const DataCeTagsFilterTags({this.key, this.matchOptions, this.values});

  final TfArg<String>? key;

  final List<DataCeTagsMatchOptions>? matchOptions;

  final TfArg<List<String>>? values;

  @internal
  Map<String, Object?> encode() => {
    'key': ?key?.toTfJson(),
    'match_options': ?matchOptions?.toTfJson(),
    'values': ?values?.toTfJson(),
  };
}

/// Typed helper for the `filter.not` block of
/// `aws_ce_tags` (derived from provider schema).
@immutable
final class DataCeTagsNot {
  const DataCeTagsNot({this.costCategory, this.dimension, this.tags});

  final DataCeTagsCostCategory? costCategory;

  final DataCeTagsDimension? dimension;

  final DataCeTagsFilterTags? tags;

  @internal
  Map<String, Object?> encode() => {
    'cost_category': ?costCategory?.encode(),
    'dimension': ?dimension?.encode(),
    'tags': ?tags?.encode(),
  };
}

/// Typed helper for the `filter.or` block of
/// `aws_ce_tags` (derived from provider schema).
@immutable
final class DataCeTagsOr {
  const DataCeTagsOr({this.costCategory, this.dimension, this.tags});

  final DataCeTagsCostCategory? costCategory;

  final DataCeTagsDimension? dimension;

  final DataCeTagsFilterTags? tags;

  @internal
  Map<String, Object?> encode() => {
    'cost_category': ?costCategory?.encode(),
    'dimension': ?dimension?.encode(),
    'tags': ?tags?.encode(),
  };
}

/// Typed helper for the `sort_by` block of
/// `aws_ce_tags` (derived from provider schema).
@immutable
final class DataCeTagsSortBy {
  const DataCeTagsSortBy({this.key, this.sortOrder});

  final TfArg<String>? key;

  final DataCeTagsSortOrder? sortOrder;

  @internal
  Map<String, Object?> encode() => {
    'key': ?key?.toTfJson(),
    'sort_order': ?sortOrder?.toTfJson(),
  };
}

/// `sort_order` — derived from the provider schema description.
extension type const DataCeTagsSortOrder._(TfArg<String> _)
    implements TfArg<String> {
  DataCeTagsSortOrder.variable(String name) : this._(TfArg.variable(name));
  DataCeTagsSortOrder.expression(String template)
    : this._(TfArg.expression(template));
  const DataCeTagsSortOrder.arg(TfArg<String> arg) : this._(arg);

  static const ascending = DataCeTagsSortOrder._(TfArgLiteral('ASCENDING'));
  static const descending = DataCeTagsSortOrder._(TfArgLiteral('DESCENDING'));

  static const List<DataCeTagsSortOrder> values = [ascending, descending];
}

/// Typed helper for the `time_period` block of
/// `aws_ce_tags` (derived from provider schema).
@immutable
final class DataCeTagsTimePeriod {
  const DataCeTagsTimePeriod({required this.end, required this.start});

  final TfArg<String> end;

  final TfArg<String> start;

  @internal
  Map<String, Object?> encode() => {
    'end': end.toTfJson(),
    'start': start.toTfJson(),
  };
}

/// Factory wrapper for `aws_ce_tags`.
final class DataAwsCeTags extends Data {
  DataAwsCeTags(
    super.localName, {
    DataCeTagsQuery? query,
    TfArg<String>? tagKey,
    DataCeTagsFilter? filter,
    required DataCeTagsTimePeriod timePeriod,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           ...?query?.argMap,
           'tag_key': ?tagKey,
           if (filter != null) 'filter': TfArg.literal(filter.encode()),
           'time_period': TfArg.literal(timePeriod.encode()),
         },
       );

  static const String tfType = 'aws_ce_tags';

  @override
  Set<String> get sensitiveFields => _awsCeTagsSensitive;

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `tags` attribute.
  TfRef<List<String>> get tags => TfRef.attribute<List<String>>(this, 'tags');

  /// Reference to `search_string` attribute.
  TfRef<String> get searchString =>
      TfRef.attribute<String>(this, 'search_string');

  /// Reference to `tag_key` attribute.
  TfRef<String> get tagKey => TfRef.attribute<String>(this, 'tag_key');
}
