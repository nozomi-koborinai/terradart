// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../dev_center/azurerm_dev_center.dart' show AzurermDevCenter;
import '../dev_center/azurerm_dev_center_network_connection.dart'
    show AzurermDevCenterNetworkConnection;

/// Sensitive field paths for `azurerm_dev_center_attached_network`.
const Set<String> _azurermDevCenterAttachedNetworkSensitive = <String>{};

/// Factory wrapper for `azurerm_dev_center_attached_network`.
final class AzurermDevCenterAttachedNetwork extends Resource {
  AzurermDevCenterAttachedNetwork(
    super.localName, {
    required RefTo<AzurermDevCenter> devCenterId,
    required TfArg<String> name,
    required RefTo<AzurermDevCenterNetworkConnection> networkConnectionId,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'dev_center_id': devCenterId.encodeAs('id'),
           'name': name,
           'network_connection_id': networkConnectionId.encodeAs('id'),
         },
       );

  static const String tfType = 'azurerm_dev_center_attached_network';

  @override
  Set<String> get sensitiveFields => _azurermDevCenterAttachedNetworkSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermDevCenterAttachedNetwork>`.
  RefTo<AzurermDevCenterAttachedNetwork> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `dev_center_id` attribute.
  TfRef<String> get devCenterId =>
      TfRef.attribute<String>(this, 'dev_center_id');

  /// Reference to `network_connection_id` attribute.
  TfRef<String> get networkConnectionId =>
      TfRef.attribute<String>(this, 'network_connection_id');
}
