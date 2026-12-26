// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../glue/aws_glue_catalog_database.dart' show AwsGlueCatalogDatabase;
import '../glue/aws_glue_catalog_table.dart' show AwsGlueCatalogTable;
import '../lakeformation/aws_lakeformation_lf_tag.dart'
    show AwsLakeformationLfTag;
import '../lakeformation/aws_lakeformation_permissions.dart';

/// Sensitive field paths for `aws_lakeformation_permissions`.
const Set<String> _awsLakeformationPermissionsSensitive = <String>{};

/// Typed helper for the `data_cells_filter` block of
/// `aws_lakeformation_permissions` (derived from provider schema).
@immutable
final class DataLakeformationPermissionsDataCellsFilter {
  const DataLakeformationPermissionsDataCellsFilter({
    required this.databaseName,
    required this.name,
    required this.tableCatalogId,
    required this.tableName,
  });

  final TfArg<String> databaseName;

  final TfArg<String> name;

  final TfArg<String> tableCatalogId;

  final TfArg<String> tableName;

  @internal
  Map<String, Object?> encode() => {
    'database_name': databaseName.toTfJson(),
    'name': name.toTfJson(),
    'table_catalog_id': tableCatalogId.toTfJson(),
    'table_name': tableName.toTfJson(),
  };
}

/// Typed helper for the `data_location` block of
/// `aws_lakeformation_permissions` (derived from provider schema).
@immutable
final class DataLakeformationPermissionsDataLocation {
  const DataLakeformationPermissionsDataLocation({
    required this.arn,
    this.catalogId,
  });

  final TfArg<String> arn;

  final TfArg<String>? catalogId;

  @internal
  Map<String, Object?> encode() => {
    'arn': arn.toTfJson(),
    'catalog_id': ?catalogId?.toTfJson(),
  };
}

/// Typed helper for the `database` block of
/// `aws_lakeformation_permissions` (derived from provider schema).
@immutable
final class DataLakeformationPermissionsDatabase {
  const DataLakeformationPermissionsDatabase({
    this.catalogId,
    required this.name,
  });

  final TfArg<String>? catalogId;

  final RefTo<AwsGlueCatalogDatabase> name;

  @internal
  Map<String, Object?> encode() => {
    'catalog_id': ?catalogId?.toTfJson(),
    'name': name.encodeAs('name').toTfJson(),
  };
}

/// Typed helper for the `lf_tag` block of
/// `aws_lakeformation_permissions` (derived from provider schema).
@immutable
final class DataLakeformationPermissionsLfTag {
  const DataLakeformationPermissionsLfTag({
    this.catalogId,
    required this.key,
    required this.values,
  });

  final TfArg<String>? catalogId;

  final RefTo<AwsLakeformationLfTag> key;

  final TfArg<List<String>> values;

  @internal
  Map<String, Object?> encode() => {
    'catalog_id': ?catalogId?.toTfJson(),
    'key': key.encodeAs('key').toTfJson(),
    'values': values.toTfJson(),
  };
}

/// Typed helper for the `lf_tag_policy` block of
/// `aws_lakeformation_permissions` (derived from provider schema).
@immutable
final class DataLakeformationPermissionsLfTagPolicy {
  const DataLakeformationPermissionsLfTagPolicy({
    this.catalogId,
    required this.resourceType,
    required this.expression,
  });

  final TfArg<String>? catalogId;

  final DataLakeformationPermissionsResourceType resourceType;

  final List<DataLakeformationPermissionsExpression> expression;

  @internal
  Map<String, Object?> encode() => {
    'catalog_id': ?catalogId?.toTfJson(),
    'resource_type': resourceType.toTfJson(),
    'expression': [for (final e in expression) e.encode()],
  };
}

/// `resource_type` — derived from the provider schema description.
extension type const DataLakeformationPermissionsResourceType._(TfArg<String> _)
    implements TfArg<String> {
  DataLakeformationPermissionsResourceType.variable(String name)
    : this._(TfArg.variable(name));
  DataLakeformationPermissionsResourceType.expression(String template)
    : this._(TfArg.expression(template));
  const DataLakeformationPermissionsResourceType.arg(TfArg<String> arg)
    : this._(arg);

  static const database = DataLakeformationPermissionsResourceType._(
    TfArgLiteral('DATABASE'),
  );
  static const table = DataLakeformationPermissionsResourceType._(
    TfArgLiteral('TABLE'),
  );

  static const List<DataLakeformationPermissionsResourceType> values = [
    database,
    table,
  ];
}

/// Typed helper for the `lf_tag_policy.expression` block of
/// `aws_lakeformation_permissions` (derived from provider schema).
@immutable
final class DataLakeformationPermissionsExpression {
  const DataLakeformationPermissionsExpression({
    required this.key,
    required this.values,
  });

  final RefTo<AwsLakeformationLfTag> key;

  final TfArg<List<String>> values;

  @internal
  Map<String, Object?> encode() => {
    'key': key.encodeAs('key').toTfJson(),
    'values': values.toTfJson(),
  };
}

/// Typed helper for the `table` block of
/// `aws_lakeformation_permissions` (derived from provider schema).
@immutable
final class DataLakeformationPermissionsTable {
  const DataLakeformationPermissionsTable({
    this.catalogId,
    required this.databaseName,
    this.name,
    this.wildcard,
  });

  final TfArg<String>? catalogId;

  final RefTo<AwsGlueCatalogDatabase> databaseName;

  final RefTo<AwsGlueCatalogTable>? name;

  final TfArg<bool>? wildcard;

  @internal
  Map<String, Object?> encode() => {
    'catalog_id': ?catalogId?.toTfJson(),
    'database_name': databaseName.encodeAs('name').toTfJson(),
    'name': ?name?.encodeAs('name').toTfJson(),
    'wildcard': ?wildcard?.toTfJson(),
  };
}

/// Typed helper for the `table_with_columns` block of
/// `aws_lakeformation_permissions` (derived from provider schema).
@immutable
final class DataLakeformationPermissionsTableWithColumns {
  const DataLakeformationPermissionsTableWithColumns({
    this.catalogId,
    this.columnNames,
    required this.databaseName,
    this.excludedColumnNames,
    required this.name,
    this.wildcard,
  });

  final TfArg<String>? catalogId;

  final TfArg<List<String>>? columnNames;

  final RefTo<AwsGlueCatalogDatabase> databaseName;

  final TfArg<List<String>>? excludedColumnNames;

  final RefTo<AwsGlueCatalogTable> name;

  final TfArg<bool>? wildcard;

  @internal
  Map<String, Object?> encode() => {
    'catalog_id': ?catalogId?.toTfJson(),
    'column_names': ?columnNames?.toTfJson(),
    'database_name': databaseName.encodeAs('name').toTfJson(),
    'excluded_column_names': ?excludedColumnNames?.toTfJson(),
    'name': name.encodeAs('name').toTfJson(),
    'wildcard': ?wildcard?.toTfJson(),
  };
}

/// Factory wrapper for `aws_lakeformation_permissions`.
final class DataAwsLakeformationPermissions extends Data {
  DataAwsLakeformationPermissions(
    super.localName, {
    TfArg<String>? catalogId,
    TfArg<bool>? catalogResource,
    required TfArg<String> principal,
    TfArg<String>? region,
    DataLakeformationPermissionsDataCellsFilter? dataCellsFilter,
    DataLakeformationPermissionsDataLocation? dataLocation,
    DataLakeformationPermissionsDatabase? database,
    DataLakeformationPermissionsLfTag? lfTag,
    DataLakeformationPermissionsLfTagPolicy? lfTagPolicy,
    DataLakeformationPermissionsTable? table,
    DataLakeformationPermissionsTableWithColumns? tableWithColumns,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'catalog_id': ?catalogId,
           'catalog_resource': ?catalogResource,
           'principal': principal,
           'region': ?region,
           if (dataCellsFilter != null)
             'data_cells_filter': TfArg.literal(dataCellsFilter.encode()),
           if (dataLocation != null)
             'data_location': TfArg.literal(dataLocation.encode()),
           if (database != null) 'database': TfArg.literal(database.encode()),
           if (lfTag != null) 'lf_tag': TfArg.literal(lfTag.encode()),
           if (lfTagPolicy != null)
             'lf_tag_policy': TfArg.literal(lfTagPolicy.encode()),
           if (table != null) 'table': TfArg.literal(table.encode()),
           if (tableWithColumns != null)
             'table_with_columns': TfArg.literal(tableWithColumns.encode()),
         },
       );

  static const String tfType = 'aws_lakeformation_permissions';

  @override
  Set<String> get sensitiveFields => _awsLakeformationPermissionsSensitive;

  /// A reference to the `aws_lakeformation_permissions` this data source reads, for
  /// arguments typed `RefTo<AwsLakeformationPermissions>`.
  RefTo<AwsLakeformationPermissions> get ref =>
      refAs<AwsLakeformationPermissions>();

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `permissions` attribute.
  TfRef<List<String>> get permissions =>
      TfRef.attribute<List<String>>(this, 'permissions');

  /// Reference to `permissions_with_grant_option` attribute.
  TfRef<List<String>> get permissionsWithGrantOption =>
      TfRef.attribute<List<String>>(this, 'permissions_with_grant_option');

  /// Reference to `catalog_id` attribute.
  TfRef<String> get catalogId => TfRef.attribute<String>(this, 'catalog_id');

  /// Reference to `catalog_resource` attribute.
  TfRef<bool> get catalogResource =>
      TfRef.attribute<bool>(this, 'catalog_resource');

  /// Reference to `principal` attribute.
  TfRef<String> get principal => TfRef.attribute<String>(this, 'principal');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
