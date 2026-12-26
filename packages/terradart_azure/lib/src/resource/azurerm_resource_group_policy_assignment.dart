// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../identity/azurerm_user_assigned_identity.dart'
    show AzurermUserAssignedIdentity;
import '../resource/azurerm_resource_group.dart' show AzurermResourceGroup;

/// Sensitive field paths for `azurerm_resource_group_policy_assignment`.
const Set<String> _azurermResourceGroupPolicyAssignmentSensitive = <String>{};

/// Typed helper for the `identity` block of
/// `azurerm_resource_group_policy_assignment` (derived from provider schema).
@immutable
final class ResourceGroupPolicyAssignmentIdentity {
  const ResourceGroupPolicyAssignmentIdentity({
    this.identityIds,
    required this.type,
  });

  final TfArg<List<RefTo<AzurermUserAssignedIdentity>>>? identityIds;

  final ResourceGroupPolicyAssignmentType type;

  @internal
  Map<String, Object?> encode() => {
    'identity_ids': ?identityIds?.encodeAs('id').toTfJson(),
    'type': type.toTfJson(),
  };
}

/// `type` — derived from the provider schema description.
extension type const ResourceGroupPolicyAssignmentType._(TfArg<String> _)
    implements TfArg<String> {
  ResourceGroupPolicyAssignmentType.variable(String name)
    : this._(TfArg.variable(name));
  ResourceGroupPolicyAssignmentType.expression(String template)
    : this._(TfArg.expression(template));
  const ResourceGroupPolicyAssignmentType.arg(TfArg<String> arg) : this._(arg);

  static const userAssigned = ResourceGroupPolicyAssignmentType._(
    TfArgLiteral('UserAssigned'),
  );
  static const systemAssigned = ResourceGroupPolicyAssignmentType._(
    TfArgLiteral('SystemAssigned'),
  );

  static const List<ResourceGroupPolicyAssignmentType> values = [
    userAssigned,
    systemAssigned,
  ];
}

/// Typed helper for the `non_compliance_message` block of
/// `azurerm_resource_group_policy_assignment` (derived from provider schema).
@immutable
final class ResourceGroupPolicyAssignmentNonComplianceMessage {
  const ResourceGroupPolicyAssignmentNonComplianceMessage({
    required this.content,
    this.policyDefinitionReferenceId,
  });

  final TfArg<String> content;

  final TfArg<String>? policyDefinitionReferenceId;

  @internal
  Map<String, Object?> encode() => {
    'content': content.toTfJson(),
    'policy_definition_reference_id': ?policyDefinitionReferenceId?.toTfJson(),
  };
}

/// Typed helper for the `overrides` block of
/// `azurerm_resource_group_policy_assignment` (derived from provider schema).
@immutable
final class ResourceGroupPolicyAssignmentOverrides {
  const ResourceGroupPolicyAssignmentOverrides({
    required this.value,
    this.selectors,
  });

  final TfArg<String> value;

  final List<ResourceGroupPolicyAssignmentOverridesSelectors>? selectors;

  @internal
  Map<String, Object?> encode() => {
    'value': value.toTfJson(),
    if (selectors != null)
      'selectors': [for (final e in selectors!) e.encode()],
  };
}

/// Typed helper for the `overrides.selectors` block of
/// `azurerm_resource_group_policy_assignment` (derived from provider schema).
@immutable
final class ResourceGroupPolicyAssignmentOverridesSelectors {
  const ResourceGroupPolicyAssignmentOverridesSelectors({
    this.inCase,
    this.kind,
    this.notIn,
  });

  final TfArg<List<String>>? inCase;

  final ResourceGroupPolicyAssignmentOverridesKind? kind;

  final TfArg<List<String>>? notIn;

  @internal
  Map<String, Object?> encode() => {
    'in': ?inCase?.toTfJson(),
    'kind': ?kind?.toTfJson(),
    'not_in': ?notIn?.toTfJson(),
  };
}

/// `kind` — derived from the provider schema description.
extension type const ResourceGroupPolicyAssignmentOverridesKind._(
  TfArg<String> _
)
    implements TfArg<String> {
  ResourceGroupPolicyAssignmentOverridesKind.variable(String name)
    : this._(TfArg.variable(name));
  ResourceGroupPolicyAssignmentOverridesKind.expression(String template)
    : this._(TfArg.expression(template));
  const ResourceGroupPolicyAssignmentOverridesKind.arg(TfArg<String> arg)
    : this._(arg);

  static const policyDefinitionReferenceId =
      ResourceGroupPolicyAssignmentOverridesKind._(
        TfArgLiteral('policyDefinitionReferenceId'),
      );
  static const resourceLocation = ResourceGroupPolicyAssignmentOverridesKind._(
    TfArgLiteral('resourceLocation'),
  );

  static const List<ResourceGroupPolicyAssignmentOverridesKind> values = [
    policyDefinitionReferenceId,
    resourceLocation,
  ];
}

/// Typed helper for the `resource_selectors` block of
/// `azurerm_resource_group_policy_assignment` (derived from provider schema).
@immutable
final class ResourceGroupPolicyAssignmentResourceSelectors {
  const ResourceGroupPolicyAssignmentResourceSelectors({
    this.name,
    required this.selectors,
  });

  final TfArg<String>? name;

  final List<ResourceGroupPolicyAssignmentResourceSelectorsSelectors> selectors;

  @internal
  Map<String, Object?> encode() => {
    'name': ?name?.toTfJson(),
    'selectors': [for (final e in selectors) e.encode()],
  };
}

/// Typed helper for the `resource_selectors.selectors` block of
/// `azurerm_resource_group_policy_assignment` (derived from provider schema).
@immutable
final class ResourceGroupPolicyAssignmentResourceSelectorsSelectors {
  const ResourceGroupPolicyAssignmentResourceSelectorsSelectors({
    this.inCase,
    required this.kind,
    this.notIn,
  });

  final TfArg<List<String>>? inCase;

  final ResourceGroupPolicyAssignmentResourceSelectorsKind kind;

  final TfArg<List<String>>? notIn;

  @internal
  Map<String, Object?> encode() => {
    'in': ?inCase?.toTfJson(),
    'kind': kind.toTfJson(),
    'not_in': ?notIn?.toTfJson(),
  };
}

/// `kind` — derived from the provider schema description.
extension type const ResourceGroupPolicyAssignmentResourceSelectorsKind._(
  TfArg<String> _
)
    implements TfArg<String> {
  ResourceGroupPolicyAssignmentResourceSelectorsKind.variable(String name)
    : this._(TfArg.variable(name));
  ResourceGroupPolicyAssignmentResourceSelectorsKind.expression(String template)
    : this._(TfArg.expression(template));
  const ResourceGroupPolicyAssignmentResourceSelectorsKind.arg(
    TfArg<String> arg,
  ) : this._(arg);

  static const resourceLocation =
      ResourceGroupPolicyAssignmentResourceSelectorsKind._(
        TfArgLiteral('resourceLocation'),
      );
  static const resourceType =
      ResourceGroupPolicyAssignmentResourceSelectorsKind._(
        TfArgLiteral('resourceType'),
      );
  static const resourceWithoutLocation =
      ResourceGroupPolicyAssignmentResourceSelectorsKind._(
        TfArgLiteral('resourceWithoutLocation'),
      );

  static const List<ResourceGroupPolicyAssignmentResourceSelectorsKind> values =
      [resourceLocation, resourceType, resourceWithoutLocation];
}

/// Factory wrapper for `azurerm_resource_group_policy_assignment`.
final class AzurermResourceGroupPolicyAssignment extends Resource {
  AzurermResourceGroupPolicyAssignment(
    super.localName, {
    TfArg<String>? description,
    TfArg<String>? displayName,
    TfArg<bool>? enforce,
    TfArg<String>? location,
    TfArg<String>? metadata,
    required TfArg<String> name,
    TfArg<List<String>>? notScopes,
    TfArg<String>? parameters,
    required TfArg<String> policyDefinitionId,
    required RefTo<AzurermResourceGroup> resourceGroupId,
    ResourceGroupPolicyAssignmentIdentity? identity,
    List<ResourceGroupPolicyAssignmentNonComplianceMessage>?
    nonComplianceMessage,
    List<ResourceGroupPolicyAssignmentOverrides>? overrides,
    List<ResourceGroupPolicyAssignmentResourceSelectors>? resourceSelectors,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'description': ?description,
           'display_name': ?displayName,
           'enforce': ?enforce,
           'location': ?location,
           'metadata': ?metadata,
           'name': name,
           'not_scopes': ?notScopes,
           'parameters': ?parameters,
           'policy_definition_id': policyDefinitionId,
           'resource_group_id': resourceGroupId.encodeAs('id'),
           if (identity != null) 'identity': TfArg.literal(identity.encode()),
           if (nonComplianceMessage != null)
             'non_compliance_message': TfArg.literal([
               for (final e in nonComplianceMessage) e.encode(),
             ]),
           if (overrides != null)
             'overrides': TfArg.literal([
               for (final e in overrides) e.encode(),
             ]),
           if (resourceSelectors != null)
             'resource_selectors': TfArg.literal([
               for (final e in resourceSelectors) e.encode(),
             ]),
         },
       );

  static const String tfType = 'azurerm_resource_group_policy_assignment';

  @override
  Set<String> get sensitiveFields =>
      _azurermResourceGroupPolicyAssignmentSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermResourceGroupPolicyAssignment>`.
  RefTo<AzurermResourceGroupPolicyAssignment> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `display_name` attribute.
  TfRef<String> get displayName =>
      TfRef.attribute<String>(this, 'display_name');

  /// Reference to `enforce` attribute.
  TfRef<bool> get enforce => TfRef.attribute<bool>(this, 'enforce');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `metadata` attribute.
  TfRef<String> get metadata => TfRef.attribute<String>(this, 'metadata');

  /// Reference to `not_scopes` attribute.
  TfRef<List<String>> get notScopes =>
      TfRef.attribute<List<String>>(this, 'not_scopes');

  /// Reference to `parameters` attribute.
  TfRef<String> get parameters => TfRef.attribute<String>(this, 'parameters');

  /// Reference to `policy_definition_id` attribute.
  TfRef<String> get policyDefinitionId =>
      TfRef.attribute<String>(this, 'policy_definition_id');

  /// Reference to `resource_group_id` attribute.
  TfRef<String> get resourceGroupId =>
      TfRef.attribute<String>(this, 'resource_group_id');
}
