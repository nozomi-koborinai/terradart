// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
// ignore_for_file: prefer_relative_imports
import 'package:terradart_core/terradart_core.dart';
import '../resource/azurerm_resource_group_template_deployment.dart';
import '../resource/azurerm_resource_group.dart' show AzurermResourceGroup;

/// Sensitive field paths for `azurerm_resource_group_template_deployment`.
const Set<String> _azurermResourceGroupTemplateDeploymentSensitive = <String>{};

/// Factory wrapper for `azurerm_resource_group_template_deployment`.
///
/// Use this data source to access information about an existing Resource Group
/// Template Deployment.
final class DataAzurermResourceGroupTemplateDeployment extends Data {
  static const String tfType = 'azurerm_resource_group_template_deployment';

  DataAzurermResourceGroupTemplateDeployment(
    super.localName, {
    required TfArg<String> name,
    required RefTo<AzurermResourceGroup> resourceGroupName,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'name': name,
           'resource_group_name': resourceGroupName.encodeAs('name'),
         },
       );

  @override
  Set<String> get sensitiveFields =>
      _azurermResourceGroupTemplateDeploymentSensitive;

  /// A reference to the `azurerm_resource_group_template_deployment` this data source reads, for
  /// arguments typed `RefTo<AzurermResourceGroupTemplateDeployment>`.
  RefTo<AzurermResourceGroupTemplateDeployment> get ref =>
      RefTo.read(this); // ignore: invalid_use_of_internal_member

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `output_content` attribute.
  TfRef<String> get outputContent =>
      TfRef.attribute<String>(this, 'output_content');

  /// Reference to `resource_group_name` attribute.
  TfRef<String> get resourceGroupName =>
      TfRef.attribute<String>(this, 'resource_group_name');
}
