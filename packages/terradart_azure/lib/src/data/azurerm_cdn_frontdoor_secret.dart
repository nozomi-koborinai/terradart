// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../cdn/azurerm_cdn_frontdoor_profile.dart'
    show AzurermCdnFrontdoorProfile;
import '../cdn/azurerm_cdn_frontdoor_secret.dart';
import '../resource/azurerm_resource_group.dart' show AzurermResourceGroup;

/// Sensitive field paths for `azurerm_cdn_frontdoor_secret`.
const Set<String> _azurermCdnFrontdoorSecretSensitive = <String>{};

/// Factory wrapper for `azurerm_cdn_frontdoor_secret`.
///
/// Use this data source to access information about an existing Front Door
/// (standard/premium) Secret.
final class DataAzurermCdnFrontdoorSecret extends Data {
  DataAzurermCdnFrontdoorSecret(
    super.localName, {
    required TfArg<String> name,
    required RefTo<AzurermCdnFrontdoorProfile> profileName,
    required RefTo<AzurermResourceGroup> resourceGroupName,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'name': name,
           'profile_name': profileName.encodeAs('name'),
           'resource_group_name': resourceGroupName.encodeAs('name'),
         },
       );

  static const String tfType = 'azurerm_cdn_frontdoor_secret';

  @override
  Set<String> get sensitiveFields => _azurermCdnFrontdoorSecretSensitive;

  /// A reference to the `azurerm_cdn_frontdoor_secret` this data source reads, for
  /// arguments typed `RefTo<AzurermCdnFrontdoorSecret>`.
  RefTo<AzurermCdnFrontdoorSecret> get ref =>
      refAs<AzurermCdnFrontdoorSecret>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `cdn_frontdoor_profile_id` attribute.
  TfRef<String> get cdnFrontdoorProfileId =>
      TfRef.attribute<String>(this, 'cdn_frontdoor_profile_id');

  /// Reference to `secret` attribute.
  TfRef<List<Map<String, Object?>>> get secret =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'secret');

  /// Reference to `profile_name` attribute.
  TfRef<String> get profileName =>
      TfRef.attribute<String>(this, 'profile_name');

  /// Reference to `resource_group_name` attribute.
  TfRef<String> get resourceGroupName =>
      TfRef.attribute<String>(this, 'resource_group_name');
}
