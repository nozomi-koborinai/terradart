// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../eventhub/azurerm_eventhub.dart' show AzurermEventhub;
import '../eventhub/azurerm_eventhub_consumer_group.dart'
    show AzurermEventhubConsumerGroup;
import '../eventhub/azurerm_eventhub_namespace.dart'
    show AzurermEventhubNamespace;
import '../healthcare/azurerm_healthcare_workspace.dart'
    show AzurermHealthcareWorkspace;

/// Sensitive field paths for `azurerm_healthcare_medtech_service`.
const Set<String> _azurermHealthcareMedtechServiceSensitive = <String>{};

/// Typed helper for the `identity` block of
/// `azurerm_healthcare_medtech_service` (derived from provider schema).
@immutable
final class HealthcareMedtechServiceIdentity {
  const HealthcareMedtechServiceIdentity({
    this.identityIds,
    required this.type,
  });

  final TfArg<List<String>>? identityIds;

  final HealthcareMedtechServiceType type;

  @internal
  Map<String, Object?> encode() => {
    'identity_ids': ?identityIds?.toTfJson(),
    'type': type.toTfJson(),
  };
}

/// `type` — derived from the provider schema description.
extension type const HealthcareMedtechServiceType._(TfArg<String> _)
    implements TfArg<String> {
  HealthcareMedtechServiceType.variable(String name)
    : this._(TfArg.variable(name));
  HealthcareMedtechServiceType.expression(String template)
    : this._(TfArg.expression(template));
  const HealthcareMedtechServiceType.arg(TfArg<String> arg) : this._(arg);

  static const userAssigned = HealthcareMedtechServiceType._(
    TfArgLiteral('UserAssigned'),
  );
  static const systemAssigned = HealthcareMedtechServiceType._(
    TfArgLiteral('SystemAssigned'),
  );

  static const List<HealthcareMedtechServiceType> values = [
    userAssigned,
    systemAssigned,
  ];
}

/// Factory wrapper for `azurerm_healthcare_medtech_service`.
///
/// Manages a Healthcare Med Tech Service.
final class AzurermHealthcareMedtechService extends Resource {
  AzurermHealthcareMedtechService(
    super.localName, {
    required TfArg<String> deviceMappingJson,
    required RefTo<AzurermEventhubConsumerGroup> eventhubConsumerGroupName,
    required RefTo<AzurermEventhub> eventhubName,
    required RefTo<AzurermEventhubNamespace> eventhubNamespaceName,
    required TfArg<String> location,
    required TfArg<String> name,
    TfArg<Map<String, String>>? tags,
    required RefTo<AzurermHealthcareWorkspace> workspaceId,
    HealthcareMedtechServiceIdentity? identity,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'device_mapping_json': deviceMappingJson,
           'eventhub_consumer_group_name': eventhubConsumerGroupName.encodeAs(
             'name',
           ),
           'eventhub_name': eventhubName.encodeAs('name'),
           'eventhub_namespace_name': eventhubNamespaceName.encodeAs('name'),
           'location': location,
           'name': name,
           'tags': ?tags,
           'workspace_id': workspaceId.encodeAs('id'),
           if (identity != null) 'identity': TfArg.literal(identity.encode()),
         },
       );

  static const String tfType = 'azurerm_healthcare_medtech_service';

  @override
  Set<String> get sensitiveFields => _azurermHealthcareMedtechServiceSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermHealthcareMedtechService>`.
  RefTo<AzurermHealthcareMedtechService> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `device_mapping_json` attribute.
  TfRef<String> get deviceMappingJson =>
      TfRef.attribute<String>(this, 'device_mapping_json');

  /// Reference to `eventhub_consumer_group_name` attribute.
  TfRef<String> get eventhubConsumerGroupName =>
      TfRef.attribute<String>(this, 'eventhub_consumer_group_name');

  /// Reference to `eventhub_name` attribute.
  TfRef<String> get eventhubName =>
      TfRef.attribute<String>(this, 'eventhub_name');

  /// Reference to `eventhub_namespace_name` attribute.
  TfRef<String> get eventhubNamespaceName =>
      TfRef.attribute<String>(this, 'eventhub_namespace_name');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');

  /// Reference to `workspace_id` attribute.
  TfRef<String> get workspaceId =>
      TfRef.attribute<String>(this, 'workspace_id');
}
