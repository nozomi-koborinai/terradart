// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../glue/aws_glue_catalog_table.dart' show AwsGlueCatalogTable;

/// Sensitive field paths for `aws_cleanrooms_configured_table`.
const Set<String> _awsCleanroomsConfiguredTableSensitive = <String>{};

/// Typed helper for the `table_reference` block of
/// `aws_cleanrooms_configured_table` (derived from provider schema).
@immutable
final class CleanroomsConfiguredTableReference {
  const CleanroomsConfiguredTableReference({
    required this.databaseName,
    required this.tableName,
  });

  final TfArg<String> databaseName;

  final RefTo<AwsGlueCatalogTable> tableName;

  @internal
  Map<String, Object?> encode() => {
    'database_name': databaseName.toTfJson(),
    'table_name': tableName.encodeAs('name').toTfJson(),
  };
}

/// Factory wrapper for `aws_cleanrooms_configured_table`.
final class AwsCleanroomsConfiguredTable extends Resource {
  AwsCleanroomsConfiguredTable(
    super.localName, {
    required TfArg<List<String>> allowedColumns,
    required TfArg<String> analysisMethod,
    TfArg<String>? description,
    required TfArg<String> name,
    TfArg<String>? region,
    TfArg<Map<String, String>>? tags,
    required CleanroomsConfiguredTableReference tableReference,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'allowed_columns': allowedColumns,
           'analysis_method': analysisMethod,
           'description': ?description,
           'name': name,
           'region': ?region,
           'tags': ?tags,
           'table_reference': TfArg.literal(tableReference.encode()),
         },
       );

  static const String tfType = 'aws_cleanrooms_configured_table';

  @override
  Set<String> get sensitiveFields => _awsCleanroomsConfiguredTableSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsCleanroomsConfiguredTable>`.
  RefTo<AwsCleanroomsConfiguredTable> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `create_time` attribute.
  TfRef<String> get createTime => TfRef.attribute<String>(this, 'create_time');

  /// Reference to `update_time` attribute.
  TfRef<String> get updateTime => TfRef.attribute<String>(this, 'update_time');

  /// Reference to `allowed_columns` attribute.
  TfRef<List<String>> get allowedColumns =>
      TfRef.attribute<List<String>>(this, 'allowed_columns');

  /// Reference to `analysis_method` attribute.
  TfRef<String> get analysisMethod =>
      TfRef.attribute<String>(this, 'analysis_method');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');
}
