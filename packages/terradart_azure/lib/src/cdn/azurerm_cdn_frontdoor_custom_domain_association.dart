// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../cdn/azurerm_cdn_frontdoor_custom_domain.dart'
    show AzurermCdnFrontdoorCustomDomain;
import '../cdn/azurerm_cdn_frontdoor_route.dart' show AzurermCdnFrontdoorRoute;

/// Sensitive field paths for `azurerm_cdn_frontdoor_custom_domain_association`.
const Set<String> _azurermCdnFrontdoorCustomDomainAssociationSensitive =
    <String>{};

/// Factory wrapper for `azurerm_cdn_frontdoor_custom_domain_association`.
///
/// Manages the association between a Front Door (standard/premium) Custom
/// Domain and one or more Front Door (standard/premium) Routes.
final class AzurermCdnFrontdoorCustomDomainAssociation extends Resource {
  AzurermCdnFrontdoorCustomDomainAssociation(
    super.localName, {
    required RefTo<AzurermCdnFrontdoorCustomDomain> cdnFrontdoorCustomDomainId,
    required TfArg<List<RefTo<AzurermCdnFrontdoorRoute>>> cdnFrontdoorRouteIds,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'cdn_frontdoor_custom_domain_id': cdnFrontdoorCustomDomainId
               .encodeAs('id'),
           'cdn_frontdoor_route_ids': cdnFrontdoorRouteIds.encodeAs('id'),
         },
       );

  static const String tfType =
      'azurerm_cdn_frontdoor_custom_domain_association';

  @override
  Set<String> get sensitiveFields =>
      _azurermCdnFrontdoorCustomDomainAssociationSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermCdnFrontdoorCustomDomainAssociation>`.
  RefTo<AzurermCdnFrontdoorCustomDomainAssociation> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `cdn_frontdoor_custom_domain_id` attribute.
  TfRef<String> get cdnFrontdoorCustomDomainId =>
      TfRef.attribute<String>(this, 'cdn_frontdoor_custom_domain_id');

  /// Reference to `cdn_frontdoor_route_ids` attribute.
  TfRef<List<String>> get cdnFrontdoorRouteIds =>
      TfRef.attribute<List<String>>(this, 'cdn_frontdoor_route_ids');
}
