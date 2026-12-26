// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../management/azurerm_management_group.dart'
    show AzurermManagementGroup;
import '../management/azurerm_management_group_policy_assignment.dart'
    show AzurermManagementGroupPolicyAssignment;

/// Sensitive field paths for `azurerm_management_group_policy_exemption`.
const Set<String> _azurermManagementGroupPolicyExemptionSensitive = <String>{};

/// Factory wrapper for `azurerm_management_group_policy_exemption`.
///
/// Manages a Management Group Policy Exemption.
final class AzurermManagementGroupPolicyExemption extends Resource {
  AzurermManagementGroupPolicyExemption(
    super.localName, {
    TfArg<String>? description,
    TfArg<String>? displayName,
    required TfArg<String> exemptionCategory,
    TfArg<String>? expiresOn,
    required RefTo<AzurermManagementGroup> managementGroupId,
    TfArg<String>? metadata,
    required TfArg<String> name,
    required RefTo<AzurermManagementGroupPolicyAssignment> policyAssignmentId,
    TfArg<List<String>>? policyDefinitionReferenceIds,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'description': ?description,
           'display_name': ?displayName,
           'exemption_category': exemptionCategory,
           'expires_on': ?expiresOn,
           'management_group_id': managementGroupId.encodeAs('id'),
           'metadata': ?metadata,
           'name': name,
           'policy_assignment_id': policyAssignmentId.encodeAs('id'),
           'policy_definition_reference_ids': ?policyDefinitionReferenceIds,
         },
       );

  static const String tfType = 'azurerm_management_group_policy_exemption';

  @override
  Set<String> get sensitiveFields =>
      _azurermManagementGroupPolicyExemptionSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermManagementGroupPolicyExemption>`.
  RefTo<AzurermManagementGroupPolicyExemption> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `display_name` attribute.
  TfRef<String> get displayName =>
      TfRef.attribute<String>(this, 'display_name');

  /// Reference to `exemption_category` attribute.
  TfRef<String> get exemptionCategory =>
      TfRef.attribute<String>(this, 'exemption_category');

  /// Reference to `expires_on` attribute.
  TfRef<String> get expiresOn => TfRef.attribute<String>(this, 'expires_on');

  /// Reference to `management_group_id` attribute.
  TfRef<String> get managementGroupId =>
      TfRef.attribute<String>(this, 'management_group_id');

  /// Reference to `metadata` attribute.
  TfRef<String> get metadata => TfRef.attribute<String>(this, 'metadata');

  /// Reference to `policy_assignment_id` attribute.
  TfRef<String> get policyAssignmentId =>
      TfRef.attribute<String>(this, 'policy_assignment_id');

  /// Reference to `policy_definition_reference_ids` attribute.
  TfRef<List<String>> get policyDefinitionReferenceIds =>
      TfRef.attribute<List<String>>(this, 'policy_definition_reference_ids');
}
