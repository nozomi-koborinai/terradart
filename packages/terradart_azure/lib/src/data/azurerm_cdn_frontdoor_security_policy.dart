// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../cdn/azurerm_cdn_frontdoor_profile.dart'
    show AzurermCdnFrontdoorProfile;
import '../cdn/azurerm_cdn_frontdoor_security_policy.dart';
import '../resource/azurerm_resource_group.dart' show AzurermResourceGroup;

/// Sensitive field paths for `azurerm_cdn_frontdoor_security_policy`.
const Set<String> _azurermCdnFrontdoorSecurityPolicySensitive = <String>{};

/// Factory wrapper for `azurerm_cdn_frontdoor_security_policy`.
final class DataAzurermCdnFrontdoorSecurityPolicy extends Data {
  DataAzurermCdnFrontdoorSecurityPolicy(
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

  static const String tfType = 'azurerm_cdn_frontdoor_security_policy';

  @override
  Set<String> get sensitiveFields =>
      _azurermCdnFrontdoorSecurityPolicySensitive;

  /// A reference to the `azurerm_cdn_frontdoor_security_policy` this data source reads, for
  /// arguments typed `RefTo<AzurermCdnFrontdoorSecurityPolicy>`.
  RefTo<AzurermCdnFrontdoorSecurityPolicy> get ref =>
      refAs<AzurermCdnFrontdoorSecurityPolicy>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `cdn_frontdoor_profile_id` attribute.
  TfRef<String> get cdnFrontdoorProfileId =>
      TfRef.attribute<String>(this, 'cdn_frontdoor_profile_id');

  /// Reference to `security_policies` attribute.
  TfRef<List<Map<String, Object?>>> get securityPolicies =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'security_policies');

  /// Reference to `profile_name` attribute.
  TfRef<String> get profileName =>
      TfRef.attribute<String>(this, 'profile_name');

  /// Reference to `resource_group_name` attribute.
  TfRef<String> get resourceGroupName =>
      TfRef.attribute<String>(this, 'resource_group_name');
}
