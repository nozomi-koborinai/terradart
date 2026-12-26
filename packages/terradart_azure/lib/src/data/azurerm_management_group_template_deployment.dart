// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../management/azurerm_management_group.dart'
    show AzurermManagementGroup;
import '../management/azurerm_management_group_template_deployment.dart';

/// Sensitive field paths for `azurerm_management_group_template_deployment`.
const Set<String> _azurermManagementGroupTemplateDeploymentSensitive =
    <String>{};

/// Factory wrapper for `azurerm_management_group_template_deployment`.
///
/// Use this data source to access information about an existing Management
/// Group Template Deployment.
final class DataAzurermManagementGroupTemplateDeployment extends Data {
  DataAzurermManagementGroupTemplateDeployment(
    super.localName, {
    required RefTo<AzurermManagementGroup> managementGroupId,
    required TfArg<String> name,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'management_group_id': managementGroupId.encodeAs('id'),
           'name': name,
         },
       );

  static const String tfType = 'azurerm_management_group_template_deployment';

  @override
  Set<String> get sensitiveFields =>
      _azurermManagementGroupTemplateDeploymentSensitive;

  /// A reference to the `azurerm_management_group_template_deployment` this data source reads, for
  /// arguments typed `RefTo<AzurermManagementGroupTemplateDeployment>`.
  RefTo<AzurermManagementGroupTemplateDeployment> get ref =>
      refAs<AzurermManagementGroupTemplateDeployment>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `output_content` attribute.
  TfRef<String> get outputContent =>
      TfRef.attribute<String>(this, 'output_content');

  /// Reference to `management_group_id` attribute.
  TfRef<String> get managementGroupId =>
      TfRef.attribute<String>(this, 'management_group_id');
}
