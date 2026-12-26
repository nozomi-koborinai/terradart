// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../dev_center/azurerm_dev_center.dart' show AzurermDevCenter;
import '../dev_center/azurerm_dev_center_environment_type.dart';

/// Sensitive field paths for `azurerm_dev_center_environment_type`.
const Set<String> _azurermDevCenterEnvironmentTypeSensitive = <String>{};

/// Factory wrapper for `azurerm_dev_center_environment_type`.
final class DataAzurermDevCenterEnvironmentType extends Data {
  DataAzurermDevCenterEnvironmentType(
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

  static const String tfType = 'azurerm_dev_center_environment_type';

  @override
  Set<String> get sensitiveFields => _azurermDevCenterEnvironmentTypeSensitive;

  /// A reference to the `azurerm_dev_center_environment_type` this data source reads, for
  /// arguments typed `RefTo<AzurermDevCenterEnvironmentType>`.
  RefTo<AzurermDevCenterEnvironmentType> get ref =>
      refAs<AzurermDevCenterEnvironmentType>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');

  /// Reference to `dev_center_id` attribute.
  TfRef<String> get devCenterId =>
      TfRef.attribute<String>(this, 'dev_center_id');
}
