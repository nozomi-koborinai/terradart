// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../web_pubsub/azurerm_web_pubsub.dart' show AzurermWebPubsub;

/// Sensitive field paths for `azurerm_web_pubsub_private_link_resource`.
const Set<String> _azurermWebPubsubPrivateLinkResourceSensitive = <String>{};

/// Factory wrapper for `azurerm_web_pubsub_private_link_resource`.
///
/// Use this data source to access information about the Private Link Resource
/// supported by the Web Pubsub Resource.
final class DataAzurermWebPubsubPrivateLinkResource extends Data {
  DataAzurermWebPubsubPrivateLinkResource(
    super.localName, {
    required RefTo<AzurermWebPubsub> webPubsubId,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {'web_pubsub_id': webPubsubId.encodeAs('id')},
       );

  static const String tfType = 'azurerm_web_pubsub_private_link_resource';

  @override
  Set<String> get sensitiveFields =>
      _azurermWebPubsubPrivateLinkResourceSensitive;

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `shared_private_link_resource_types` attribute.
  TfRef<List<Map<String, Object?>>> get sharedPrivateLinkResourceTypes =>
      TfRef.attribute<List<Map<String, Object?>>>(
        this,
        'shared_private_link_resource_types',
      );

  /// Reference to `web_pubsub_id` attribute.
  TfRef<String> get webPubsubId =>
      TfRef.attribute<String>(this, 'web_pubsub_id');
}
