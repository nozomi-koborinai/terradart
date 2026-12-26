// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../dev_center/azurerm_dev_center.dart' show AzurermDevCenter;
import '../dev_center/azurerm_dev_center_attached_network.dart';

/// Sensitive field paths for `azurerm_dev_center_attached_network`.
const Set<String> _azurermDevCenterAttachedNetworkSensitive = <String>{};

/// Factory wrapper for `azurerm_dev_center_attached_network`.
final class DataAzurermDevCenterAttachedNetwork extends Data {
  DataAzurermDevCenterAttachedNetwork(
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

  static const String tfType = 'azurerm_dev_center_attached_network';

  @override
  Set<String> get sensitiveFields => _azurermDevCenterAttachedNetworkSensitive;

  /// A reference to the `azurerm_dev_center_attached_network` this data source reads, for
  /// arguments typed `RefTo<AzurermDevCenterAttachedNetwork>`.
  RefTo<AzurermDevCenterAttachedNetwork> get ref =>
      refAs<AzurermDevCenterAttachedNetwork>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `network_connection_id` attribute.
  TfRef<String> get networkConnectionId =>
      TfRef.attribute<String>(this, 'network_connection_id');

  /// Reference to `dev_center_id` attribute.
  TfRef<String> get devCenterId =>
      TfRef.attribute<String>(this, 'dev_center_id');
}
