// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../identity/azurerm_user_assigned_identity.dart'
    show AzurermUserAssignedIdentity;
import '../management/azurerm_management_group.dart'
    show AzurermManagementGroup;

/// Sensitive field paths for `azurerm_management_group_policy_assignment`.
const Set<String> _azurermManagementGroupPolicyAssignmentSensitive = <String>{};

/// Typed helper for the `identity` block of
/// `azurerm_management_group_policy_assignment` (derived from provider schema).
@immutable
final class ManagementGroupPolicyAssignmentIdentity {
  const ManagementGroupPolicyAssignmentIdentity({
    this.identityIds,
    required this.type,
  });

  final TfArg<List<RefTo<AzurermUserAssignedIdentity>>>? identityIds;

  final ManagementGroupPolicyAssignmentType type;

  @internal
  Map<String, Object?> encode() => {
    'identity_ids': ?identityIds?.encodeAs('id').toTfJson(),
    'type': type.toTfJson(),
  };
}

/// `type` — derived from the provider schema description.
extension type const ManagementGroupPolicyAssignmentType._(TfArg<String> _)
    implements TfArg<String> {
  ManagementGroupPolicyAssignmentType.variable(String name)
    : this._(TfArg.variable(name));
  ManagementGroupPolicyAssignmentType.expression(String template)
    : this._(TfArg.expression(template));
  const ManagementGroupPolicyAssignmentType.arg(TfArg<String> arg)
    : this._(arg);

  static const userAssigned = ManagementGroupPolicyAssignmentType._(
    TfArgLiteral('UserAssigned'),
  );
  static const systemAssigned = ManagementGroupPolicyAssignmentType._(
    TfArgLiteral('SystemAssigned'),
  );

  static const List<ManagementGroupPolicyAssignmentType> values = [
    userAssigned,
    systemAssigned,
  ];
}

/// Typed helper for the `non_compliance_message` block of
/// `azurerm_management_group_policy_assignment` (derived from provider schema).
@immutable
final class ManagementGroupPolicyAssignmentNonComplianceMessage {
  const ManagementGroupPolicyAssignmentNonComplianceMessage({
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
/// `azurerm_management_group_policy_assignment` (derived from provider schema).
@immutable
final class ManagementGroupPolicyAssignmentOverrides {
  const ManagementGroupPolicyAssignmentOverrides({
    required this.value,
    this.selectors,
  });

  final TfArg<String> value;

  final List<ManagementGroupPolicyAssignmentOverridesSelectors>? selectors;

  @internal
  Map<String, Object?> encode() => {
    'value': value.toTfJson(),
    if (selectors != null)
      'selectors': [for (final e in selectors!) e.encode()],
  };
}

/// Typed helper for the `overrides.selectors` block of
/// `azurerm_management_group_policy_assignment` (derived from provider schema).
@immutable
final class ManagementGroupPolicyAssignmentOverridesSelectors {
  const ManagementGroupPolicyAssignmentOverridesSelectors({
    this.inCase,
    this.kind,
    this.notIn,
  });

  final TfArg<List<String>>? inCase;

  final ManagementGroupPolicyAssignmentOverridesKind? kind;

  final TfArg<List<String>>? notIn;

  @internal
  Map<String, Object?> encode() => {
    'in': ?inCase?.toTfJson(),
    'kind': ?kind?.toTfJson(),
    'not_in': ?notIn?.toTfJson(),
  };
}

/// `kind` — derived from the provider schema description.
extension type const ManagementGroupPolicyAssignmentOverridesKind._(
  TfArg<String> _
)
    implements TfArg<String> {
  ManagementGroupPolicyAssignmentOverridesKind.variable(String name)
    : this._(TfArg.variable(name));
  ManagementGroupPolicyAssignmentOverridesKind.expression(String template)
    : this._(TfArg.expression(template));
  const ManagementGroupPolicyAssignmentOverridesKind.arg(TfArg<String> arg)
    : this._(arg);

  static const policyDefinitionReferenceId =
      ManagementGroupPolicyAssignmentOverridesKind._(
        TfArgLiteral('policyDefinitionReferenceId'),
      );
  static const resourceLocation =
      ManagementGroupPolicyAssignmentOverridesKind._(
        TfArgLiteral('resourceLocation'),
      );

  static const List<ManagementGroupPolicyAssignmentOverridesKind> values = [
    policyDefinitionReferenceId,
    resourceLocation,
  ];
}

/// Typed helper for the `resource_selectors` block of
/// `azurerm_management_group_policy_assignment` (derived from provider schema).
@immutable
final class ManagementGroupPolicyAssignmentResourceSelectors {
  const ManagementGroupPolicyAssignmentResourceSelectors({
    this.name,
    required this.selectors,
  });

  final TfArg<String>? name;

  final List<ManagementGroupPolicyAssignmentResourceSelectorsSelectors>
  selectors;

  @internal
  Map<String, Object?> encode() => {
    'name': ?name?.toTfJson(),
    'selectors': [for (final e in selectors) e.encode()],
  };
}

/// Typed helper for the `resource_selectors.selectors` block of
/// `azurerm_management_group_policy_assignment` (derived from provider schema).
@immutable
final class ManagementGroupPolicyAssignmentResourceSelectorsSelectors {
  const ManagementGroupPolicyAssignmentResourceSelectorsSelectors({
    this.inCase,
    required this.kind,
    this.notIn,
  });

  final TfArg<List<String>>? inCase;

  final ManagementGroupPolicyAssignmentResourceSelectorsKind kind;

  final TfArg<List<String>>? notIn;

  @internal
  Map<String, Object?> encode() => {
    'in': ?inCase?.toTfJson(),
    'kind': kind.toTfJson(),
    'not_in': ?notIn?.toTfJson(),
  };
}

/// `kind` — derived from the provider schema description.
extension type const ManagementGroupPolicyAssignmentResourceSelectorsKind._(
  TfArg<String> _
)
    implements TfArg<String> {
  ManagementGroupPolicyAssignmentResourceSelectorsKind.variable(String name)
    : this._(TfArg.variable(name));
  ManagementGroupPolicyAssignmentResourceSelectorsKind.expression(
    String template,
  ) : this._(TfArg.expression(template));
  const ManagementGroupPolicyAssignmentResourceSelectorsKind.arg(
    TfArg<String> arg,
  ) : this._(arg);

  static const resourceLocation =
      ManagementGroupPolicyAssignmentResourceSelectorsKind._(
        TfArgLiteral('resourceLocation'),
      );
  static const resourceType =
      ManagementGroupPolicyAssignmentResourceSelectorsKind._(
        TfArgLiteral('resourceType'),
      );
  static const resourceWithoutLocation =
      ManagementGroupPolicyAssignmentResourceSelectorsKind._(
        TfArgLiteral('resourceWithoutLocation'),
      );

  static const List<ManagementGroupPolicyAssignmentResourceSelectorsKind>
  values = [resourceLocation, resourceType, resourceWithoutLocation];
}

/// Factory wrapper for `azurerm_management_group_policy_assignment`.
final class AzurermManagementGroupPolicyAssignment extends Resource {
  AzurermManagementGroupPolicyAssignment(
    super.localName, {
    TfArg<String>? description,
    TfArg<String>? displayName,
    TfArg<bool>? enforce,
    TfArg<String>? location,
    required RefTo<AzurermManagementGroup> managementGroupId,
    TfArg<String>? metadata,
    required TfArg<String> name,
    TfArg<List<String>>? notScopes,
    TfArg<String>? parameters,
    required TfArg<String> policyDefinitionId,
    ManagementGroupPolicyAssignmentIdentity? identity,
    List<ManagementGroupPolicyAssignmentNonComplianceMessage>?
    nonComplianceMessage,
    List<ManagementGroupPolicyAssignmentOverrides>? overrides,
    List<ManagementGroupPolicyAssignmentResourceSelectors>? resourceSelectors,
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
           'management_group_id': managementGroupId.encodeAs('id'),
           'metadata': ?metadata,
           'name': name,
           'not_scopes': ?notScopes,
           'parameters': ?parameters,
           'policy_definition_id': policyDefinitionId,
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

  static const String tfType = 'azurerm_management_group_policy_assignment';

  @override
  Set<String> get sensitiveFields =>
      _azurermManagementGroupPolicyAssignmentSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermManagementGroupPolicyAssignment>`.
  RefTo<AzurermManagementGroupPolicyAssignment> get ref => RefTo.of(this);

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

  /// Reference to `management_group_id` attribute.
  TfRef<String> get managementGroupId =>
      TfRef.attribute<String>(this, 'management_group_id');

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
}
