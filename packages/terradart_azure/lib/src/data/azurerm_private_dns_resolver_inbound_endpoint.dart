// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../private_dns/azurerm_private_dns_resolver.dart'
    show AzurermPrivateDnsResolver;
import '../private_dns/azurerm_private_dns_resolver_inbound_endpoint.dart';

/// Sensitive field paths for `azurerm_private_dns_resolver_inbound_endpoint`.
const Set<String> _azurermPrivateDnsResolverInboundEndpointSensitive =
    <String>{};

/// Factory wrapper for `azurerm_private_dns_resolver_inbound_endpoint`.
final class DataAzurermPrivateDnsResolverInboundEndpoint extends Data {
  DataAzurermPrivateDnsResolverInboundEndpoint(
    super.localName, {
    required TfArg<String> name,
    required RefTo<AzurermPrivateDnsResolver> privateDnsResolverId,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'name': name,
           'private_dns_resolver_id': privateDnsResolverId.encodeAs('id'),
         },
       );

  static const String tfType = 'azurerm_private_dns_resolver_inbound_endpoint';

  @override
  Set<String> get sensitiveFields =>
      _azurermPrivateDnsResolverInboundEndpointSensitive;

  /// A reference to the `azurerm_private_dns_resolver_inbound_endpoint` this data source reads, for
  /// arguments typed `RefTo<AzurermPrivateDnsResolverInboundEndpoint>`.
  RefTo<AzurermPrivateDnsResolverInboundEndpoint> get ref =>
      refAs<AzurermPrivateDnsResolverInboundEndpoint>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `ip_configurations` attribute.
  TfRef<List<Map<String, Object?>>> get ipConfigurations =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'ip_configurations');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');

  /// Reference to `private_dns_resolver_id` attribute.
  TfRef<String> get privateDnsResolverId =>
      TfRef.attribute<String>(this, 'private_dns_resolver_id');
}
