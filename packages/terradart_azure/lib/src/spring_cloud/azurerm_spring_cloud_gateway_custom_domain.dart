// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../spring_cloud/azurerm_spring_cloud_gateway.dart'
    show AzurermSpringCloudGateway;

/// Sensitive field paths for `azurerm_spring_cloud_gateway_custom_domain`.
const Set<String> _azurermSpringCloudGatewayCustomDomainSensitive = <String>{};

/// Factory wrapper for `azurerm_spring_cloud_gateway_custom_domain`.
///
/// Manages a Spring Cloud Gateway Custom Domain.
final class AzurermSpringCloudGatewayCustomDomain extends Resource {
  AzurermSpringCloudGatewayCustomDomain(
    super.localName, {
    required TfArg<String> name,
    required RefTo<AzurermSpringCloudGateway> springCloudGatewayId,
    TfArg<String>? thumbprint,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'name': name,
           'spring_cloud_gateway_id': springCloudGatewayId.encodeAs('id'),
           'thumbprint': ?thumbprint,
         },
       );

  static const String tfType = 'azurerm_spring_cloud_gateway_custom_domain';

  @override
  Set<String> get sensitiveFields =>
      _azurermSpringCloudGatewayCustomDomainSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermSpringCloudGatewayCustomDomain>`.
  RefTo<AzurermSpringCloudGatewayCustomDomain> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `spring_cloud_gateway_id` attribute.
  TfRef<String> get springCloudGatewayId =>
      TfRef.attribute<String>(this, 'spring_cloud_gateway_id');

  /// Reference to `thumbprint` attribute.
  TfRef<String> get thumbprint => TfRef.attribute<String>(this, 'thumbprint');
}
