// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../networkmanager/aws_networkmanager_global_network.dart'
    show AwsNetworkmanagerGlobalNetwork;
import '../networkmanager/aws_networkmanager_link.dart';

/// Sensitive field paths for `aws_networkmanager_link`.
const Set<String> _awsNetworkmanagerLinkSensitive = <String>{};

/// Factory wrapper for `aws_networkmanager_link`.
final class DataAwsNetworkmanagerLink extends Data {
  DataAwsNetworkmanagerLink(
    super.localName, {
    required RefTo<AwsNetworkmanagerGlobalNetwork> globalNetworkId,
    required TfArg<String> linkId,
    TfArg<Map<String, String>>? tags,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'global_network_id': globalNetworkId.encodeAs('id'),
           'link_id': linkId,
           'tags': ?tags,
         },
       );

  static const String tfType = 'aws_networkmanager_link';

  @override
  Set<String> get sensitiveFields => _awsNetworkmanagerLinkSensitive;

  /// A reference to the `aws_networkmanager_link` this data source reads, for
  /// arguments typed `RefTo<AwsNetworkmanagerLink>`.
  RefTo<AwsNetworkmanagerLink> get ref => refAs<AwsNetworkmanagerLink>();

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `bandwidth` attribute.
  TfRef<List<Map<String, Object?>>> get bandwidth =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'bandwidth');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `provider_name` attribute.
  TfRef<String> get providerName =>
      TfRef.attribute<String>(this, 'provider_name');

  /// Reference to `site_id` attribute.
  TfRef<String> get siteId => TfRef.attribute<String>(this, 'site_id');

  /// Reference to `type` attribute.
  TfRef<String> get type => TfRef.attribute<String>(this, 'type');

  /// Reference to `global_network_id` attribute.
  TfRef<String> get globalNetworkId =>
      TfRef.attribute<String>(this, 'global_network_id');

  /// Reference to `link_id` attribute.
  TfRef<String> get linkId => TfRef.attribute<String>(this, 'link_id');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');
}
