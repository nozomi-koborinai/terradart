// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../subscription/azurerm_subscription_policy_assignment.dart'
    show AzurermSubscriptionPolicyAssignment;

/// Sensitive field paths for `azurerm_subscription_policy_exemption`.
const Set<String> _azurermSubscriptionPolicyExemptionSensitive = <String>{};

/// Factory wrapper for `azurerm_subscription_policy_exemption`.
///
/// Manages a Subscription Policy Exemption.
final class AzurermSubscriptionPolicyExemption extends Resource {
  AzurermSubscriptionPolicyExemption(
    super.localName, {
    TfArg<String>? description,
    TfArg<String>? displayName,
    required TfArg<String> exemptionCategory,
    TfArg<String>? expiresOn,
    TfArg<String>? metadata,
    required TfArg<String> name,
    required RefTo<AzurermSubscriptionPolicyAssignment> policyAssignmentId,
    TfArg<List<String>>? policyDefinitionReferenceIds,
    required TfArg<String> subscriptionId,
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
           'metadata': ?metadata,
           'name': name,
           'policy_assignment_id': policyAssignmentId.encodeAs('id'),
           'policy_definition_reference_ids': ?policyDefinitionReferenceIds,
           'subscription_id': subscriptionId,
         },
       );

  static const String tfType = 'azurerm_subscription_policy_exemption';

  @override
  Set<String> get sensitiveFields =>
      _azurermSubscriptionPolicyExemptionSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermSubscriptionPolicyExemption>`.
  RefTo<AzurermSubscriptionPolicyExemption> get ref => RefTo.of(this);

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

  /// Reference to `metadata` attribute.
  TfRef<String> get metadata => TfRef.attribute<String>(this, 'metadata');

  /// Reference to `policy_assignment_id` attribute.
  TfRef<String> get policyAssignmentId =>
      TfRef.attribute<String>(this, 'policy_assignment_id');

  /// Reference to `policy_definition_reference_ids` attribute.
  TfRef<List<String>> get policyDefinitionReferenceIds =>
      TfRef.attribute<List<String>>(this, 'policy_definition_reference_ids');

  /// Reference to `subscription_id` attribute.
  TfRef<String> get subscriptionId =>
      TfRef.attribute<String>(this, 'subscription_id');
}
