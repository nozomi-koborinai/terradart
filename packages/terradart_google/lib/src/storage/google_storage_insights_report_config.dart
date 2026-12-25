// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../storage/google_storage_bucket.dart' show GoogleStorageBucket;

/// Sensitive field paths for `google_storage_insights_report_config`.
const Set<String> _googleStorageInsightsReportConfigSensitive = <String>{};

/// Inventory report file format (MM `exactly_one_of`: `csv_options` /
/// `parquet_options`).
sealed class StorageInsightsReportConfigFormat {
  const StorageInsightsReportConfigFormat();

  /// `csv_options` — CSV inventory reports.
  const factory StorageInsightsReportConfigFormat.csv({
    TfArg<String>? delimiter,
    TfArg<bool>? headerRequired,
    TfArg<String>? recordSeparator,
  }) = StorageInsightsReportConfigCsvFormat;

  /// `parquet_options` — Parquet inventory reports (empty options object).
  const factory StorageInsightsReportConfigFormat.parquet() =
      StorageInsightsReportConfigParquetFormat;

  @internal
  String get blockKey;

  /// Single-element list (`nesting_mode: list, max_items: 1`). Parquet
  /// is an empty object (`allow_empty_object`).
  @internal
  List<Map<String, Object?>> encode();
}

/// `csv_options` — CSV inventory reports.
@immutable
final class StorageInsightsReportConfigCsvFormat
    extends StorageInsightsReportConfigFormat {
  const StorageInsightsReportConfigCsvFormat({
    this.delimiter,
    this.headerRequired,
    this.recordSeparator,
  });

  final TfArg<String>? delimiter;
  final TfArg<bool>? headerRequired;
  final TfArg<String>? recordSeparator;

  @override
  @internal
  String get blockKey => 'csv_options';

  @override
  @internal
  List<Map<String, Object?>> encode() => [
    {
      if (delimiter != null) 'delimiter': delimiter!.toTfJson(),
      if (headerRequired != null) 'header_required': headerRequired!.toTfJson(),
      if (recordSeparator != null)
        'record_separator': recordSeparator!.toTfJson(),
    },
  ];
}

/// `parquet_options` — Parquet inventory reports (empty options object).
@immutable
final class StorageInsightsReportConfigParquetFormat
    extends StorageInsightsReportConfigFormat {
  const StorageInsightsReportConfigParquetFormat();

  @override
  @internal
  String get blockKey => 'parquet_options';

  @override
  @internal
  List<Map<String, Object?>> encode() => [{}];
}

/// Typed helper for the `frequency_options` block of
/// `google_storage_insights_report_config` (derived from provider schema).
@immutable
final class StorageInsightsReportConfigFrequencyOptions {
  const StorageInsightsReportConfigFrequencyOptions({
    required this.frequency,
    required this.endDate,
    required this.startDate,
  });

  final StorageInsightsReportConfigFrequency frequency;

  final StorageInsightsReportConfigEndDate endDate;

  final StorageInsightsReportConfigStartDate startDate;

  @internal
  Map<String, Object?> encode() => {
    'frequency': frequency.toTfJson(),
    'end_date': endDate.encode(),
    'start_date': startDate.encode(),
  };
}

/// `frequency` — derived from the provider schema description.
extension type const StorageInsightsReportConfigFrequency._(TfArg<String> _)
    implements TfArg<String> {
  StorageInsightsReportConfigFrequency.variable(String name)
    : this._(TfArg.variable(name));
  StorageInsightsReportConfigFrequency.expression(String template)
    : this._(TfArg.expression(template));
  const StorageInsightsReportConfigFrequency.arg(TfArg<String> arg)
    : this._(arg);

  static const daily = StorageInsightsReportConfigFrequency._(
    TfArgLiteral('DAILY'),
  );
  static const weekly = StorageInsightsReportConfigFrequency._(
    TfArgLiteral('WEEKLY'),
  );

  static const List<StorageInsightsReportConfigFrequency> values = [
    daily,
    weekly,
  ];
}

/// Typed helper for the `frequency_options.end_date` block of
/// `google_storage_insights_report_config` (derived from provider schema).
@immutable
final class StorageInsightsReportConfigEndDate {
  const StorageInsightsReportConfigEndDate({
    required this.day,
    required this.month,
    required this.year,
  });

  final TfArg<num> day;

  final TfArg<num> month;

  final TfArg<num> year;

  @internal
  Map<String, Object?> encode() => {
    'day': day.toTfJson(),
    'month': month.toTfJson(),
    'year': year.toTfJson(),
  };
}

/// Typed helper for the `frequency_options.start_date` block of
/// `google_storage_insights_report_config` (derived from provider schema).
@immutable
final class StorageInsightsReportConfigStartDate {
  const StorageInsightsReportConfigStartDate({
    required this.day,
    required this.month,
    required this.year,
  });

  final TfArg<num> day;

  final TfArg<num> month;

  final TfArg<num> year;

  @internal
  Map<String, Object?> encode() => {
    'day': day.toTfJson(),
    'month': month.toTfJson(),
    'year': year.toTfJson(),
  };
}

/// Typed helper for the `object_metadata_report_options` block of
/// `google_storage_insights_report_config` (derived from provider schema).
@immutable
final class StorageInsightsReportConfigObjectMetadataReportOptions {
  const StorageInsightsReportConfigObjectMetadataReportOptions({
    required this.metadataFields,
    required this.storageDestinationOptions,
    this.storageFilters,
  });

  final TfArg<List<String>> metadataFields;

  final StorageInsightsReportConfigStorageDestinationOptions
  storageDestinationOptions;

  final StorageInsightsReportConfigStorageFilters? storageFilters;

  @internal
  Map<String, Object?> encode() => {
    'metadata_fields': metadataFields.toTfJson(),
    'storage_destination_options': storageDestinationOptions.encode(),
    'storage_filters': ?storageFilters?.encode(),
  };
}

/// Typed helper for the `object_metadata_report_options.storage_destination_options` block of
/// `google_storage_insights_report_config` (derived from provider schema).
@immutable
final class StorageInsightsReportConfigStorageDestinationOptions {
  const StorageInsightsReportConfigStorageDestinationOptions({
    required this.bucket,
    this.destinationPath,
  });

  final RefTo<GoogleStorageBucket> bucket;

  final TfArg<String>? destinationPath;

  @internal
  Map<String, Object?> encode() => {
    'bucket': bucket.encodeAs('name').toTfJson(),
    'destination_path': ?destinationPath?.toTfJson(),
  };
}

/// Typed helper for the `object_metadata_report_options.storage_filters` block of
/// `google_storage_insights_report_config` (derived from provider schema).
@immutable
final class StorageInsightsReportConfigStorageFilters {
  const StorageInsightsReportConfigStorageFilters({this.bucket});

  final RefTo<GoogleStorageBucket>? bucket;

  @internal
  Map<String, Object?> encode() => {
    'bucket': ?bucket?.encodeAs('name').toTfJson(),
  };
}

/// Factory wrapper for `google_storage_insights_report_config`.
///
/// Represents an inventory report configuration.
///
/// Cloud Storage **inventory report** config — periodic CSV or Parquet
/// object-metadata dumps into a destination bucket. Pick exactly one
/// [StorageInsightsReportConfigFormat].
///
/// **Cost:** gcp-cost: Cloud Storage `95FF-2EF5-5EA1` list_skus
/// keyword=inventory → 0; Class A ops `4DBF-185F-A415` **$0.005/count
/// after 5k**. billing-behavior: the config is free metadata; report
/// objects (if generated) are usage-metered Standard Storage + Class A.
/// Use a future [frequencyOptions] start date in smoke so no files land.
/// Set [forceDestroy] so Terraform can delete leftover report objects.
///
/// Example:
/// ```dart
/// final reports = add(GoogleStorageBucket(
///   'reports',
///   name: .literal('reports'),
///   location: .literal('US'),
/// ));
/// final source = add(GoogleStorageBucket(
///   'source',
///   name: .literal('source'),
///   location: .literal('US'),
/// ));
/// GoogleStorageInsightsReportConfig(
///   'inventory',
///   location: TfArg.literal('asia-northeast1'),
///   displayName: TfArg.literal('terradart-inventory'),
///   forceDestroy: TfArg.literal(true),
///   format: const StorageInsightsReportConfigCsvFormat(),
///   frequencyOptions: StorageInsightsReportConfigFrequencyOptions(
///     frequency: StorageInsightsReportConfigFrequency.weekly,
///     startDate: .new(
///       year: TfArg.literal(2099),
///       month: TfArg.literal(1),
///       day: TfArg.literal(1),
///     ),
///     endDate: .new(
///       year: TfArg.literal(2099),
///       month: TfArg.literal(12),
///       day: TfArg.literal(31),
///     ),
///   ),
///   objectMetadataReportOptions:
///       StorageInsightsReportConfigObjectMetadataReportOptions(
///     metadataFields: TfArg.literal(['name', 'size']),
///     storageDestinationOptions: .new(
///       bucket: reports.ref,
///     ),
///     storageFilters: .new(
///       bucket: source.ref,
///     ),
///   ),
/// );
/// ```
final class GoogleStorageInsightsReportConfig extends Resource {
  GoogleStorageInsightsReportConfig(
    super.localName, {
    required TfArg<String> location,
    TfArg<String>? displayName,
    required StorageInsightsReportConfigFormat format,
    StorageInsightsReportConfigFrequencyOptions? frequencyOptions,
    StorageInsightsReportConfigObjectMetadataReportOptions?
    objectMetadataReportOptions,
    TfArg<bool>? forceDestroy,
    TfArg<Map<String, String>>? labels,
    TfArg<String>? deletionPolicy,
    TfArg<String>? project,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'location': location,
           'display_name': ?displayName,
           if (frequencyOptions != null)
             'frequency_options': TfArg.literal(frequencyOptions.encode()),
           if (objectMetadataReportOptions != null)
             'object_metadata_report_options': TfArg.literal(
               objectMetadataReportOptions.encode(),
             ),
           'force_destroy': ?forceDestroy,
           'labels': ?labels,
           'deletion_policy': ?deletionPolicy,
           'project': ?project,
           format.blockKey: TfArg.literal(format.encode()),
         },
       );

  static const String tfType = 'google_storage_insights_report_config';

  @override
  Set<String> get sensitiveFields =>
      _googleStorageInsightsReportConfigSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleStorageInsightsReportConfig>`.
  RefTo<GoogleStorageInsightsReportConfig> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `effective_labels` attribute.
  TfRef<Map<String, String>> get effectiveLabels =>
      TfRef.attribute<Map<String, String>>(this, 'effective_labels');

  /// Reference to `terraform_labels` attribute.
  TfRef<Map<String, String>> get terraformLabels =>
      TfRef.attribute<Map<String, String>>(this, 'terraform_labels');

  /// Reference to `deletion_policy` attribute.
  TfRef<String> get deletionPolicy =>
      TfRef.attribute<String>(this, 'deletion_policy');

  /// Reference to `display_name` attribute.
  TfRef<String> get displayName =>
      TfRef.attribute<String>(this, 'display_name');

  /// Reference to `force_destroy` attribute.
  TfRef<bool> get forceDestroy => TfRef.attribute<bool>(this, 'force_destroy');

  /// Reference to `labels` attribute.
  TfRef<Map<String, String>> get labels =>
      TfRef.attribute<Map<String, String>>(this, 'labels');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');
}
