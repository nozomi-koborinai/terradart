// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../dev_center/azurerm_dev_center.dart' show AzurermDevCenter;
import '../dev_center/azurerm_dev_center_catalog.dart';

/// Sensitive field paths for `azurerm_dev_center_catalog`.
const Set<String> _azurermDevCenterCatalogSensitive = <String>{};

/// Factory wrapper for `azurerm_dev_center_catalog`.
final class DataAzurermDevCenterCatalog extends Data {
  DataAzurermDevCenterCatalog(
    super.localName, {
    required RefTo<AzurermDevCenter> devCenterId,
    required TfArg<String> name,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {'dev_center_id': devCenterId.encodeAs('id'), 'name': name},
       );

  static const String tfType = 'azurerm_dev_center_catalog';

  @override
  Set<String> get sensitiveFields => _azurermDevCenterCatalogSensitive;

  /// A reference to the `azurerm_dev_center_catalog` this data source reads, for
  /// arguments typed `RefTo<AzurermDevCenterCatalog>`.
  RefTo<AzurermDevCenterCatalog> get ref => refAs<AzurermDevCenterCatalog>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `catalog_adogit` attribute.
  TfRef<List<Map<String, Object?>>> get catalogAdogit =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'catalog_adogit');

  /// Reference to `catalog_github` attribute.
  TfRef<List<Map<String, Object?>>> get catalogGithub =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'catalog_github');

  /// Reference to `dev_center_id` attribute.
  TfRef<String> get devCenterId =>
      TfRef.attribute<String>(this, 'dev_center_id');
}
