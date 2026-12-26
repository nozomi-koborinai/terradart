// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../key_vault/azurerm_key_vault_key.dart' show AzurermKeyVaultKey;
import '../search/azurerm_search_service.dart' show AzurermSearchService;
import '../storage/azurerm_storage_container.dart' show AzurermStorageContainer;

/// Sensitive field paths for `azurerm_search_service_datasource_blob`.
const Set<String> _azurermSearchServiceDatasourceBlobSensitive = <String>{
  'connection_string_wo',
  'encryption_key.client_secret',
};

/// Typed helper for the `encryption_key` block of
/// `azurerm_search_service_datasource_blob` (derived from provider schema).
@immutable
final class SearchServiceDatasourceBlobEncryptionKey {
  const SearchServiceDatasourceBlobEncryptionKey({
    this.clientId,
    this.clientSecret,
    required this.keyVaultKeyId,
  });

  final TfArg<String>? clientId;

  final Sensitive<String>? clientSecret;

  final RefTo<AzurermKeyVaultKey> keyVaultKeyId;

  @internal
  Map<String, Object?> encode() => {
    'client_id': ?clientId?.toTfJson(),
    'client_secret': ?clientSecret?.toTfJson(),
    'key_vault_key_id': keyVaultKeyId.encodeAs('id').toTfJson(),
  };
}

/// Factory wrapper for `azurerm_search_service_datasource_blob`.
///
/// A blob container that an Azure AI Search indexer reads. The connection
/// string is write-only: raise [connectionStringWoVersion] to apply a new one.
///
/// [softDeleteMarkerValue] needs [softDeleteColumnName]. In [encryptionKey], set
/// the client ID and the client secret together, or neither to use the search
/// service's system-assigned identity.
final class AzurermSearchServiceDatasourceBlob extends Resource {
  AzurermSearchServiceDatasourceBlob(
    super.localName, {
    required Sensitive<String> connectionStringWo,
    required TfArg<num> connectionStringWoVersion,
    required RefTo<AzurermStorageContainer> containerName,
    TfArg<String>? containerQuery,
    TfArg<String>? description,
    required TfArg<String> name,
    required RefTo<AzurermSearchService> searchServiceEndpoint,
    TfArg<String>? softDeleteColumnName,
    TfArg<String>? softDeleteMarkerValue,
    SearchServiceDatasourceBlobEncryptionKey? encryptionKey,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'connection_string_wo': connectionStringWo,
           'connection_string_wo_version': connectionStringWoVersion,
           'container_name': containerName.encodeAs('name'),
           'container_query': ?containerQuery,
           'description': ?description,
           'name': name,
           'search_service_endpoint': searchServiceEndpoint.encodeAs(
             'endpoint',
           ),
           'soft_delete_column_name': ?softDeleteColumnName,
           'soft_delete_marker_value': ?softDeleteMarkerValue,
           if (encryptionKey != null)
             'encryption_key': TfArg.literal(encryptionKey.encode()),
         },
       );

  static const String tfType = 'azurerm_search_service_datasource_blob';

  @override
  Set<String> get sensitiveFields =>
      _azurermSearchServiceDatasourceBlobSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermSearchServiceDatasourceBlob>`.
  RefTo<AzurermSearchServiceDatasourceBlob> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `connection_string_wo_version` attribute.
  TfRef<num> get connectionStringWoVersion =>
      TfRef.attribute<num>(this, 'connection_string_wo_version');

  /// Reference to `container_name` attribute.
  TfRef<String> get containerName =>
      TfRef.attribute<String>(this, 'container_name');

  /// Reference to `container_query` attribute.
  TfRef<String> get containerQuery =>
      TfRef.attribute<String>(this, 'container_query');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `search_service_endpoint` attribute.
  TfRef<String> get searchServiceEndpoint =>
      TfRef.attribute<String>(this, 'search_service_endpoint');

  /// Reference to `soft_delete_column_name` attribute.
  TfRef<String> get softDeleteColumnName =>
      TfRef.attribute<String>(this, 'soft_delete_column_name');

  /// Reference to `soft_delete_marker_value` attribute.
  TfRef<String> get softDeleteMarkerValue =>
      TfRef.attribute<String>(this, 'soft_delete_marker_value');
}
