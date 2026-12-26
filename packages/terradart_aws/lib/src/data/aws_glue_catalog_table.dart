// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../glue/aws_glue_catalog_database.dart' show AwsGlueCatalogDatabase;
import '../glue/aws_glue_catalog_table.dart';

/// Sensitive field paths for `aws_glue_catalog_table`.
const Set<String> _awsGlueCatalogTableSensitive = <String>{};

/// At most one of `query_as_of_time`, `transaction_id` on `data.aws_glue_catalog_table`: the provider rejects
/// more than one, so each variant sets one of them and a
/// null choice sets none.
///
/// Pick one with a dot shorthand: `.queryAsOfTime(...)`.
sealed class DataGlueCatalogTableSnapshot {
  const DataGlueCatalogTableSnapshot();

  /// Sets `query_as_of_time`.
  const factory DataGlueCatalogTableSnapshot.queryAsOfTime(
    TfArg<String> queryAsOfTime,
  ) = DataGlueCatalogTableSnapshotQueryAsOfTime;

  /// Sets `transaction_id`.
  const factory DataGlueCatalogTableSnapshot.transactionId(
    TfArg<num> transactionId,
  ) = DataGlueCatalogTableSnapshotTransactionId;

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

/// The [DataGlueCatalogTableSnapshot.queryAsOfTime] choice: sets `query_as_of_time`.
final class DataGlueCatalogTableSnapshotQueryAsOfTime
    extends DataGlueCatalogTableSnapshot {
  const DataGlueCatalogTableSnapshotQueryAsOfTime(this.queryAsOfTime);

  final TfArg<String> queryAsOfTime;

  @internal
  @override
  String get blockKey => 'query_as_of_time';

  @internal
  @override
  Map<String, Object?> encode() => {
    'query_as_of_time': queryAsOfTime.toTfJson(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'query_as_of_time': queryAsOfTime};
}

/// The [DataGlueCatalogTableSnapshot.transactionId] choice: sets `transaction_id`.
final class DataGlueCatalogTableSnapshotTransactionId
    extends DataGlueCatalogTableSnapshot {
  const DataGlueCatalogTableSnapshotTransactionId(this.transactionId);

  final TfArg<num> transactionId;

  @internal
  @override
  String get blockKey => 'transaction_id';

  @internal
  @override
  Map<String, Object?> encode() => {'transaction_id': transactionId.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'transaction_id': transactionId};
}

/// Factory wrapper for `aws_glue_catalog_table`.
final class DataAwsGlueCatalogTable extends Data {
  DataAwsGlueCatalogTable(
    super.localName, {
    TfArg<String>? catalogId,
    required RefTo<AwsGlueCatalogDatabase> databaseName,
    required TfArg<String> name,
    DataGlueCatalogTableSnapshot? snapshot,
    TfArg<String>? region,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'catalog_id': ?catalogId,
           'database_name': databaseName.encodeAs('name'),
           'name': name,
           ...?snapshot?.argMap,
           'region': ?region,
         },
       );

  static const String tfType = 'aws_glue_catalog_table';

  @override
  Set<String> get sensitiveFields => _awsGlueCatalogTableSensitive;

  /// A reference to the `aws_glue_catalog_table` this data source reads, for
  /// arguments typed `RefTo<AwsGlueCatalogTable>`.
  RefTo<AwsGlueCatalogTable> get ref => refAs<AwsGlueCatalogTable>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `owner` attribute.
  TfRef<String> get owner => TfRef.attribute<String>(this, 'owner');

  /// Reference to `parameters` attribute.
  TfRef<Map<String, String>> get parameters =>
      TfRef.attribute<Map<String, String>>(this, 'parameters');

  /// Reference to `partition_index` attribute.
  TfRef<List<Map<String, Object?>>> get partitionIndex =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'partition_index');

  /// Reference to `partition_keys` attribute.
  TfRef<List<Map<String, Object?>>> get partitionKeys =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'partition_keys');

  /// Reference to `retention` attribute.
  TfRef<num> get retention => TfRef.attribute<num>(this, 'retention');

  /// Reference to `storage_descriptor` attribute.
  TfRef<List<Map<String, Object?>>> get storageDescriptor =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'storage_descriptor');

  /// Reference to `table_type` attribute.
  TfRef<String> get tableType => TfRef.attribute<String>(this, 'table_type');

  /// Reference to `target_table` attribute.
  TfRef<List<Map<String, Object?>>> get targetTable =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'target_table');

  /// Reference to `view_expanded_text` attribute.
  TfRef<String> get viewExpandedText =>
      TfRef.attribute<String>(this, 'view_expanded_text');

  /// Reference to `view_original_text` attribute.
  TfRef<String> get viewOriginalText =>
      TfRef.attribute<String>(this, 'view_original_text');

  /// Reference to `catalog_id` attribute.
  TfRef<String> get catalogId => TfRef.attribute<String>(this, 'catalog_id');

  /// Reference to `database_name` attribute.
  TfRef<String> get databaseName =>
      TfRef.attribute<String>(this, 'database_name');

  /// Reference to `query_as_of_time` attribute.
  TfRef<String> get queryAsOfTime =>
      TfRef.attribute<String>(this, 'query_as_of_time');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `transaction_id` attribute.
  TfRef<num> get transactionId => TfRef.attribute<num>(this, 'transaction_id');
}
