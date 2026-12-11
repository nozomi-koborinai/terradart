// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../subscription/azurerm_subscription_template_deployment.dart';

/// Sensitive field paths for `azurerm_subscription_template_deployment`.
const Set<String> _azurermSubscriptionTemplateDeploymentSensitive = <String>{};

/// Factory wrapper for `azurerm_subscription_template_deployment`.
///
/// Use this data source to access information about an existing Subscription
/// Template Deployment.
final class DataAzurermSubscriptionTemplateDeployment extends Data {
  DataAzurermSubscriptionTemplateDeployment(
    super.localName, {
    required TfArg<String> name,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(terraformType: tfType, argMap: {'name': name});

  static const String tfType = 'azurerm_subscription_template_deployment';

  @override
  Set<String> get sensitiveFields =>
      _azurermSubscriptionTemplateDeploymentSensitive;

  /// A reference to the `azurerm_subscription_template_deployment` this data source reads, for
  /// arguments typed `RefTo<AzurermSubscriptionTemplateDeployment>`.
  RefTo<AzurermSubscriptionTemplateDeployment> get ref =>
      refAs<AzurermSubscriptionTemplateDeployment>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `output_content` attribute.
  TfRef<String> get outputContent =>
      TfRef.attribute<String>(this, 'output_content');
}
