// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../management/azurerm_management_group.dart'
    show AzurermManagementGroup;
import '../policy/azurerm_policy_definition.dart' show AzurermPolicyDefinition;

/// Sensitive field paths for `azurerm_management_group_policy_set_definition`.
const Set<String> _azurermManagementGroupPolicySetDefinitionSensitive =
    <String>{};

/// Management Group Policy Set Definition Policy enum for `policy_type`.
extension type const ManagementGroupPolicySetDefinitionPolicyType._(
  TfArg<String> _
)
    implements TfArg<String> {
  ManagementGroupPolicySetDefinitionPolicyType.variable(String name)
    : this._(TfArg.variable(name));
  ManagementGroupPolicySetDefinitionPolicyType.expression(String template)
    : this._(TfArg.expression(template));
  const ManagementGroupPolicySetDefinitionPolicyType.arg(TfArg<String> arg)
    : this._(arg);

  static const builtIn = ManagementGroupPolicySetDefinitionPolicyType._(
    TfArgLiteral('BuiltIn'),
  );
  static const custom = ManagementGroupPolicySetDefinitionPolicyType._(
    TfArgLiteral('Custom'),
  );
  static const notSpecified = ManagementGroupPolicySetDefinitionPolicyType._(
    TfArgLiteral('NotSpecified'),
  );
  static const static = ManagementGroupPolicySetDefinitionPolicyType._(
    TfArgLiteral('Static'),
  );

  static const List<ManagementGroupPolicySetDefinitionPolicyType> values = [
    builtIn,
    custom,
    notSpecified,
    static,
  ];
}

/// Typed helper for the `policy_definition_group` block of
/// `azurerm_management_group_policy_set_definition` (derived from provider schema).
@immutable
final class ManagementGroupPolicySetDefinitionPolicyDefinitionGroup {
  const ManagementGroupPolicySetDefinitionPolicyDefinitionGroup({
    this.additionalMetadataResourceId,
    this.category,
    this.description,
    this.displayName,
    required this.name,
  });

  final TfArg<String>? additionalMetadataResourceId;

  final TfArg<String>? category;

  final TfArg<String>? description;

  final TfArg<String>? displayName;

  final TfArg<String> name;

  @internal
  Map<String, Object?> encode() => {
    'additional_metadata_resource_id': ?additionalMetadataResourceId
        ?.toTfJson(),
    'category': ?category?.toTfJson(),
    'description': ?description?.toTfJson(),
    'display_name': ?displayName?.toTfJson(),
    'name': name.toTfJson(),
  };
}

/// Typed helper for the `policy_definition_reference` block of
/// `azurerm_management_group_policy_set_definition` (derived from provider schema).
@immutable
final class ManagementGroupPolicySetDefinitionPolicyDefinitionReference {
  const ManagementGroupPolicySetDefinitionPolicyDefinitionReference({
    this.parameterValues,
    required this.policyDefinitionId,
    this.policyGroupNames,
    this.referenceId,
    this.version,
  });

  final TfArg<String>? parameterValues;

  final RefTo<AzurermPolicyDefinition> policyDefinitionId;

  final TfArg<List<String>>? policyGroupNames;

  final TfArg<String>? referenceId;

  final TfArg<String>? version;

  @internal
  Map<String, Object?> encode() => {
    'parameter_values': ?parameterValues?.toTfJson(),
    'policy_definition_id': policyDefinitionId.encodeAs('id').toTfJson(),
    'policy_group_names': ?policyGroupNames?.toTfJson(),
    'reference_id': ?referenceId?.toTfJson(),
    'version': ?version?.toTfJson(),
  };
}

/// Factory wrapper for `azurerm_management_group_policy_set_definition`.
final class AzurermManagementGroupPolicySetDefinition extends Resource {
  AzurermManagementGroupPolicySetDefinition(
    super.localName, {
    TfArg<String>? description,
    required TfArg<String> displayName,
    required RefTo<AzurermManagementGroup> managementGroupId,
    TfArg<String>? metadata,
    required TfArg<String> name,
    TfArg<String>? parameters,
    required ManagementGroupPolicySetDefinitionPolicyType policyType,
    List<ManagementGroupPolicySetDefinitionPolicyDefinitionGroup>?
    policyDefinitionGroup,
    required List<ManagementGroupPolicySetDefinitionPolicyDefinitionReference>
    policyDefinitionReference,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'description': ?description,
           'display_name': displayName,
           'management_group_id': managementGroupId.encodeAs('id'),
           'metadata': ?metadata,
           'name': name,
           'parameters': ?parameters,
           'policy_type': policyType,
           if (policyDefinitionGroup != null)
             'policy_definition_group': TfArg.literal([
               for (final e in policyDefinitionGroup) e.encode(),
             ]),
           'policy_definition_reference': TfArg.literal([
             for (final e in policyDefinitionReference) e.encode(),
           ]),
         },
       );

  static const String tfType = 'azurerm_management_group_policy_set_definition';

  @override
  Set<String> get sensitiveFields =>
      _azurermManagementGroupPolicySetDefinitionSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermManagementGroupPolicySetDefinition>`.
  RefTo<AzurermManagementGroupPolicySetDefinition> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `display_name` attribute.
  TfRef<String> get displayName =>
      TfRef.attribute<String>(this, 'display_name');

  /// Reference to `management_group_id` attribute.
  TfRef<String> get managementGroupId =>
      TfRef.attribute<String>(this, 'management_group_id');

  /// Reference to `metadata` attribute.
  TfRef<String> get metadata => TfRef.attribute<String>(this, 'metadata');

  /// Reference to `parameters` attribute.
  TfRef<String> get parameters => TfRef.attribute<String>(this, 'parameters');

  /// Reference to `policy_type` attribute.
  TfRef<String> get policyType => TfRef.attribute<String>(this, 'policy_type');
}
