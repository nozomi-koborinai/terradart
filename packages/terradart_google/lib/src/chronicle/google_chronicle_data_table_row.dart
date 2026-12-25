// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../chronicle/google_chronicle_data_table.dart'
    show GoogleChronicleDataTable;

/// Sensitive field paths for `google_chronicle_data_table_row`.
const Set<String> _googleChronicleDataTableRowSensitive = <String>{};

/// Factory wrapper for `google_chronicle_data_table_row`.
///
/// Represents a single row in a data table.
///
/// Chronicle (Google SecOps) **data table row** — one row in a
/// [GoogleChronicleDataTable].
///
/// **Cost / apply:** gcp-cost: Chronicle `144D-4907-2A21` Bytes of data
/// ingested in US for the Enterprise Plus package SKU `0310-AEE4-5DC1`
/// **$6.58/GBy** (plus dollar-based SecOps commitments). billing-behavior:
/// rows populate entitlement-gated Chronicle tables used by detection.
/// Not applyable on `terradart-validate`. **Never** wire into apply-smoke.
///
/// Enable `chronicle.googleapis.com` before apply. [values] is required.
final class GoogleChronicleDataTableRow extends Resource {
  GoogleChronicleDataTableRow(
    super.localName, {
    required RefTo<GoogleChronicleDataTable> dataTableId,
    required TfArg<List<String>> values,
    required TfArg<String> location,
    required TfArg<String> instance,
    TfArg<String>? rowTimeToLive,
    TfArg<String>? deletionPolicy,
    TfArg<String>? project,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'data_table_id': dataTableId.encodeAs('data_table_id'),
           'values': values,
           'location': location,
           'instance': instance,
           'row_time_to_live': ?rowTimeToLive,
           'deletion_policy': ?deletionPolicy,
           'project': ?project,
         },
       );

  static const String tfType = 'google_chronicle_data_table_row';

  @override
  Set<String> get sensitiveFields => _googleChronicleDataTableRowSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleChronicleDataTableRow>`.
  RefTo<GoogleChronicleDataTableRow> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `create_time` attribute.
  TfRef<String> get createTime => TfRef.attribute<String>(this, 'create_time');

  /// Reference to `data_table_row` attribute.
  TfRef<String> get dataTableRow =>
      TfRef.attribute<String>(this, 'data_table_row');

  /// Reference to `update_time` attribute.
  TfRef<String> get updateTime => TfRef.attribute<String>(this, 'update_time');

  /// Reference to `data_table_id` attribute.
  TfRef<String> get dataTableId =>
      TfRef.attribute<String>(this, 'data_table_id');

  /// Reference to `deletion_policy` attribute.
  TfRef<String> get deletionPolicy =>
      TfRef.attribute<String>(this, 'deletion_policy');

  /// Reference to `instance` attribute.
  TfRef<String> get instance => TfRef.attribute<String>(this, 'instance');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');

  /// Reference to `row_time_to_live` attribute.
  TfRef<String> get rowTimeToLive =>
      TfRef.attribute<String>(this, 'row_time_to_live');

  /// Reference to `values` attribute.
  TfRef<List<String>> get values =>
      TfRef.attribute<List<String>>(this, 'values');
}
