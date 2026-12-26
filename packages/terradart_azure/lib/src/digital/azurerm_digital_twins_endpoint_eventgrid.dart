// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../digital/azurerm_digital_twins_instance.dart'
    show AzurermDigitalTwinsInstance;
import '../eventgrid/azurerm_eventgrid_topic.dart' show AzurermEventgridTopic;

/// Sensitive field paths for `azurerm_digital_twins_endpoint_eventgrid`.
const Set<String> _azurermDigitalTwinsEndpointEventgridSensitive = <String>{};

/// Factory wrapper for `azurerm_digital_twins_endpoint_eventgrid`.
///
/// Manages a Digital Twins Event Grid Endpoint.
final class AzurermDigitalTwinsEndpointEventgrid extends Resource {
  AzurermDigitalTwinsEndpointEventgrid(
    super.localName, {
    TfArg<String>? deadLetterStorageSecret,
    required RefTo<AzurermDigitalTwinsInstance> digitalTwinsId,
    required RefTo<AzurermEventgridTopic> eventgridTopicEndpoint,
    required TfArg<String> eventgridTopicPrimaryAccessKey,
    required TfArg<String> eventgridTopicSecondaryAccessKey,
    required TfArg<String> name,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'dead_letter_storage_secret': ?deadLetterStorageSecret,
           'digital_twins_id': digitalTwinsId.encodeAs('id'),
           'eventgrid_topic_endpoint': eventgridTopicEndpoint.encodeAs(
             'endpoint',
           ),
           'eventgrid_topic_primary_access_key': eventgridTopicPrimaryAccessKey,
           'eventgrid_topic_secondary_access_key':
               eventgridTopicSecondaryAccessKey,
           'name': name,
         },
       );

  static const String tfType = 'azurerm_digital_twins_endpoint_eventgrid';

  @override
  Set<String> get sensitiveFields =>
      _azurermDigitalTwinsEndpointEventgridSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermDigitalTwinsEndpointEventgrid>`.
  RefTo<AzurermDigitalTwinsEndpointEventgrid> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `dead_letter_storage_secret` attribute.
  TfRef<String> get deadLetterStorageSecret =>
      TfRef.attribute<String>(this, 'dead_letter_storage_secret');

  /// Reference to `digital_twins_id` attribute.
  TfRef<String> get digitalTwinsId =>
      TfRef.attribute<String>(this, 'digital_twins_id');

  /// Reference to `eventgrid_topic_endpoint` attribute.
  TfRef<String> get eventgridTopicEndpoint =>
      TfRef.attribute<String>(this, 'eventgrid_topic_endpoint');

  /// Reference to `eventgrid_topic_primary_access_key` attribute.
  TfRef<String> get eventgridTopicPrimaryAccessKey =>
      TfRef.attribute<String>(this, 'eventgrid_topic_primary_access_key');

  /// Reference to `eventgrid_topic_secondary_access_key` attribute.
  TfRef<String> get eventgridTopicSecondaryAccessKey =>
      TfRef.attribute<String>(this, 'eventgrid_topic_secondary_access_key');
}
