// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../ai/azurerm_ai_foundry.dart' show AzurermAiFoundry;
import '../identity/azurerm_user_assigned_identity.dart'
    show AzurermUserAssignedIdentity;

/// Sensitive field paths for `azurerm_ai_foundry_project`.
const Set<String> _azurermAiFoundryProjectSensitive = <String>{};

/// Typed helper for the `identity` block of
/// `azurerm_ai_foundry_project` (derived from provider schema).
@immutable
final class AiFoundryProjectIdentity {
  const AiFoundryProjectIdentity({this.identityIds, required this.type});

  final TfArg<List<RefTo<AzurermUserAssignedIdentity>>>? identityIds;

  final AiFoundryProjectType type;

  @internal
  Map<String, Object?> encode() => {
    'identity_ids': ?identityIds?.encodeAs('id').toTfJson(),
    'type': type.toTfJson(),
  };
}

/// `type` — derived from the provider schema description.
extension type const AiFoundryProjectType._(TfArg<String> _)
    implements TfArg<String> {
  AiFoundryProjectType.variable(String name) : this._(TfArg.variable(name));
  AiFoundryProjectType.expression(String template)
    : this._(TfArg.expression(template));
  const AiFoundryProjectType.arg(TfArg<String> arg) : this._(arg);

  static const userAssigned = AiFoundryProjectType._(
    TfArgLiteral('UserAssigned'),
  );
  static const systemAssigned = AiFoundryProjectType._(
    TfArgLiteral('SystemAssigned'),
  );
  static const systemAssignedUserAssigned = AiFoundryProjectType._(
    TfArgLiteral('SystemAssigned, UserAssigned'),
  );

  static const List<AiFoundryProjectType> values = [
    userAssigned,
    systemAssigned,
    systemAssignedUserAssigned,
  ];
}

/// Factory wrapper for `azurerm_ai_foundry_project`.
final class AzurermAiFoundryProject extends Resource {
  AzurermAiFoundryProject(
    super.localName, {
    required RefTo<AzurermAiFoundry> aiServicesHubId,
    TfArg<String>? description,
    TfArg<String>? friendlyName,
    TfArg<bool>? highBusinessImpactEnabled,
    required TfArg<String> location,
    required TfArg<String> name,
    RefTo<AzurermUserAssignedIdentity>? primaryUserAssignedIdentity,
    TfArg<Map<String, String>>? tags,
    AiFoundryProjectIdentity? identity,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'ai_services_hub_id': aiServicesHubId.encodeAs('id'),
           'description': ?description,
           'friendly_name': ?friendlyName,
           'high_business_impact_enabled': ?highBusinessImpactEnabled,
           'location': location,
           'name': name,
           'primary_user_assigned_identity': ?primaryUserAssignedIdentity
               ?.encodeAs('id'),
           'tags': ?tags,
           if (identity != null) 'identity': TfArg.literal(identity.encode()),
         },
       );

  static const String tfType = 'azurerm_ai_foundry_project';

  @override
  Set<String> get sensitiveFields => _azurermAiFoundryProjectSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermAiFoundryProject>`.
  RefTo<AzurermAiFoundryProject> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `project_id` attribute.
  TfRef<String> get projectId => TfRef.attribute<String>(this, 'project_id');

  /// Reference to `ai_services_hub_id` attribute.
  TfRef<String> get aiServicesHubId =>
      TfRef.attribute<String>(this, 'ai_services_hub_id');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `friendly_name` attribute.
  TfRef<String> get friendlyName =>
      TfRef.attribute<String>(this, 'friendly_name');

  /// Reference to `high_business_impact_enabled` attribute.
  TfRef<bool> get highBusinessImpactEnabled =>
      TfRef.attribute<bool>(this, 'high_business_impact_enabled');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `primary_user_assigned_identity` attribute.
  TfRef<String> get primaryUserAssignedIdentity =>
      TfRef.attribute<String>(this, 'primary_user_assigned_identity');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');
}
