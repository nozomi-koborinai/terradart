// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../spring_cloud/azurerm_spring_cloud_gateway.dart'
    show AzurermSpringCloudGateway;
import '../spring_cloud/azurerm_spring_cloud_service.dart'
    show AzurermSpringCloudService;

/// Sensitive field paths for `azurerm_spring_cloud_api_portal`.
const Set<String> _azurermSpringCloudApiPortalSensitive = <String>{};

/// Spring Cloud Api Portal enum for `name`.
extension type const SpringCloudApiPortalName._(TfArg<String> _)
    implements TfArg<String> {
  SpringCloudApiPortalName.variable(String name) : this._(TfArg.variable(name));
  SpringCloudApiPortalName.expression(String template)
    : this._(TfArg.expression(template));
  const SpringCloudApiPortalName.arg(TfArg<String> arg) : this._(arg);

  static const defaultCase = SpringCloudApiPortalName._(
    TfArgLiteral('default'),
  );

  static const List<SpringCloudApiPortalName> values = [defaultCase];
}

/// Typed helper for the `sso` block of
/// `azurerm_spring_cloud_api_portal` (derived from provider schema).
@immutable
final class SpringCloudApiPortalSso {
  const SpringCloudApiPortalSso({
    this.clientId,
    this.clientSecret,
    this.issuerUri,
    this.scope,
  });

  final TfArg<String>? clientId;

  final TfArg<String>? clientSecret;

  final TfArg<String>? issuerUri;

  final TfArg<List<String>>? scope;

  @internal
  Map<String, Object?> encode() => {
    'client_id': ?clientId?.toTfJson(),
    'client_secret': ?clientSecret?.toTfJson(),
    'issuer_uri': ?issuerUri?.toTfJson(),
    'scope': ?scope?.toTfJson(),
  };
}

/// Factory wrapper for `azurerm_spring_cloud_api_portal`.
final class AzurermSpringCloudApiPortal extends Resource {
  AzurermSpringCloudApiPortal(
    super.localName, {
    TfArg<bool>? apiTryOutEnabled,
    TfArg<List<RefTo<AzurermSpringCloudGateway>>>? gatewayIds,
    TfArg<bool>? httpsOnlyEnabled,
    TfArg<num>? instanceCount,
    required SpringCloudApiPortalName name,
    TfArg<bool>? publicNetworkAccessEnabled,
    required RefTo<AzurermSpringCloudService> springCloudServiceId,
    SpringCloudApiPortalSso? sso,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'api_try_out_enabled': ?apiTryOutEnabled,
           'gateway_ids': ?gatewayIds?.encodeAs('id'),
           'https_only_enabled': ?httpsOnlyEnabled,
           'instance_count': ?instanceCount,
           'name': name,
           'public_network_access_enabled': ?publicNetworkAccessEnabled,
           'spring_cloud_service_id': springCloudServiceId.encodeAs('id'),
           if (sso != null) 'sso': TfArg.literal(sso.encode()),
         },
       );

  static const String tfType = 'azurerm_spring_cloud_api_portal';

  @override
  Set<String> get sensitiveFields => _azurermSpringCloudApiPortalSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermSpringCloudApiPortal>`.
  RefTo<AzurermSpringCloudApiPortal> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `url` attribute.
  TfRef<String> get url => TfRef.attribute<String>(this, 'url');

  /// Reference to `api_try_out_enabled` attribute.
  TfRef<bool> get apiTryOutEnabled =>
      TfRef.attribute<bool>(this, 'api_try_out_enabled');

  /// Reference to `gateway_ids` attribute.
  TfRef<List<String>> get gatewayIds =>
      TfRef.attribute<List<String>>(this, 'gateway_ids');

  /// Reference to `https_only_enabled` attribute.
  TfRef<bool> get httpsOnlyEnabled =>
      TfRef.attribute<bool>(this, 'https_only_enabled');

  /// Reference to `instance_count` attribute.
  TfRef<num> get instanceCount => TfRef.attribute<num>(this, 'instance_count');

  /// Reference to `public_network_access_enabled` attribute.
  TfRef<bool> get publicNetworkAccessEnabled =>
      TfRef.attribute<bool>(this, 'public_network_access_enabled');

  /// Reference to `spring_cloud_service_id` attribute.
  TfRef<String> get springCloudServiceId =>
      TfRef.attribute<String>(this, 'spring_cloud_service_id');
}
