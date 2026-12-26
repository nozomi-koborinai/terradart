// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../eventgrid/azurerm_eventgrid_domain.dart' show AzurermEventgridDomain;
import '../eventgrid/azurerm_eventgrid_domain_topic.dart';
import '../resource/azurerm_resource_group.dart' show AzurermResourceGroup;

/// Sensitive field paths for `azurerm_eventgrid_domain_topic`.
const Set<String> _azurermEventgridDomainTopicSensitive = <String>{};

/// Factory wrapper for `azurerm_eventgrid_domain_topic`.
///
/// Use this data source to access information about an existing EventGrid
/// Domain Topic.
final class DataAzurermEventgridDomainTopic extends Data {
  DataAzurermEventgridDomainTopic(
    super.localName, {
    required RefTo<AzurermEventgridDomain> domainName,
    required TfArg<String> name,
    required RefTo<AzurermResourceGroup> resourceGroupName,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'domain_name': domainName.encodeAs('name'),
           'name': name,
           'resource_group_name': resourceGroupName.encodeAs('name'),
         },
       );

  static const String tfType = 'azurerm_eventgrid_domain_topic';

  @override
  Set<String> get sensitiveFields => _azurermEventgridDomainTopicSensitive;

  /// A reference to the `azurerm_eventgrid_domain_topic` this data source reads, for
  /// arguments typed `RefTo<AzurermEventgridDomainTopic>`.
  RefTo<AzurermEventgridDomainTopic> get ref =>
      refAs<AzurermEventgridDomainTopic>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `domain_name` attribute.
  TfRef<String> get domainName => TfRef.attribute<String>(this, 'domain_name');

  /// Reference to `resource_group_name` attribute.
  TfRef<String> get resourceGroupName =>
      TfRef.attribute<String>(this, 'resource_group_name');
}
