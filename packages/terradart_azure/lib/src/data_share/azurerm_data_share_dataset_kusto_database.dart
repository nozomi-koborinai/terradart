// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../data_share/azurerm_data_share.dart' show AzurermDataShare;
import '../kusto/azurerm_kusto_database.dart' show AzurermKustoDatabase;

/// Sensitive field paths for `azurerm_data_share_dataset_kusto_database`.
const Set<String> _azurermDataShareDatasetKustoDatabaseSensitive = <String>{};

/// Factory wrapper for `azurerm_data_share_dataset_kusto_database`.
///
/// Manages a Data Share Kusto Database Dataset.
final class AzurermDataShareDatasetKustoDatabase extends Resource {
  AzurermDataShareDatasetKustoDatabase(
    super.localName, {
    required RefTo<AzurermKustoDatabase> kustoDatabaseId,
    required TfArg<String> name,
    required RefTo<AzurermDataShare> shareId,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'kusto_database_id': kustoDatabaseId.encodeAs('id'),
           'name': name,
           'share_id': shareId.encodeAs('id'),
         },
       );

  static const String tfType = 'azurerm_data_share_dataset_kusto_database';

  @override
  Set<String> get sensitiveFields =>
      _azurermDataShareDatasetKustoDatabaseSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermDataShareDatasetKustoDatabase>`.
  RefTo<AzurermDataShareDatasetKustoDatabase> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `display_name` attribute.
  TfRef<String> get displayName =>
      TfRef.attribute<String>(this, 'display_name');

  /// Reference to `kusto_cluster_location` attribute.
  TfRef<String> get kustoClusterLocation =>
      TfRef.attribute<String>(this, 'kusto_cluster_location');

  /// Reference to `kusto_database_id` attribute.
  TfRef<String> get kustoDatabaseId =>
      TfRef.attribute<String>(this, 'kusto_database_id');

  /// Reference to `share_id` attribute.
  TfRef<String> get shareId => TfRef.attribute<String>(this, 'share_id');
}
