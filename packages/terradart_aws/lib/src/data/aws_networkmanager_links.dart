// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../networkmanager/aws_networkmanager_global_network.dart'
    show AwsNetworkmanagerGlobalNetwork;
import '../networkmanager/aws_networkmanager_site.dart'
    show AwsNetworkmanagerSite;

/// Sensitive field paths for `aws_networkmanager_links`.
const Set<String> _awsNetworkmanagerLinksSensitive = <String>{};

/// Factory wrapper for `aws_networkmanager_links`.
final class DataAwsNetworkmanagerLinks extends Data {
  DataAwsNetworkmanagerLinks(
    super.localName, {
    required RefTo<AwsNetworkmanagerGlobalNetwork> globalNetworkId,
    TfArg<String>? providerName,
    RefTo<AwsNetworkmanagerSite>? siteId,
    TfArg<Map<String, String>>? tags,
    TfArg<String>? type,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'global_network_id': globalNetworkId.encodeAs('id'),
           'provider_name': ?providerName,
           'site_id': ?siteId?.encodeAs('id'),
           'tags': ?tags,
           'type': ?type,
         },
       );

  static const String tfType = 'aws_networkmanager_links';

  @override
  Set<String> get sensitiveFields => _awsNetworkmanagerLinksSensitive;

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `ids` attribute.
  TfRef<List<String>> get ids => TfRef.attribute<List<String>>(this, 'ids');

  /// Reference to `global_network_id` attribute.
  TfRef<String> get globalNetworkId =>
      TfRef.attribute<String>(this, 'global_network_id');

  /// Reference to `provider_name` attribute.
  TfRef<String> get providerName =>
      TfRef.attribute<String>(this, 'provider_name');

  /// Reference to `site_id` attribute.
  TfRef<String> get siteId => TfRef.attribute<String>(this, 'site_id');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');

  /// Reference to `type` attribute.
  TfRef<String> get type => TfRef.attribute<String>(this, 'type');
}
