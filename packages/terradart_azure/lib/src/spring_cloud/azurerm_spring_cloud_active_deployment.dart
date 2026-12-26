// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../spring_cloud/azurerm_spring_cloud_app.dart'
    show AzurermSpringCloudApp;

/// Sensitive field paths for `azurerm_spring_cloud_active_deployment`.
const Set<String> _azurermSpringCloudActiveDeploymentSensitive = <String>{};

/// Factory wrapper for `azurerm_spring_cloud_active_deployment`.
///
/// Manages an Active Azure Spring Cloud Deployment.
final class AzurermSpringCloudActiveDeployment extends Resource {
  AzurermSpringCloudActiveDeployment(
    super.localName, {
    required TfArg<String> deploymentName,
    required RefTo<AzurermSpringCloudApp> springCloudAppId,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'deployment_name': deploymentName,
           'spring_cloud_app_id': springCloudAppId.encodeAs('id'),
         },
       );

  static const String tfType = 'azurerm_spring_cloud_active_deployment';

  @override
  Set<String> get sensitiveFields =>
      _azurermSpringCloudActiveDeploymentSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermSpringCloudActiveDeployment>`.
  RefTo<AzurermSpringCloudActiveDeployment> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `deployment_name` attribute.
  TfRef<String> get deploymentName =>
      TfRef.attribute<String>(this, 'deployment_name');

  /// Reference to `spring_cloud_app_id` attribute.
  TfRef<String> get springCloudAppId =>
      TfRef.attribute<String>(this, 'spring_cloud_app_id');
}
