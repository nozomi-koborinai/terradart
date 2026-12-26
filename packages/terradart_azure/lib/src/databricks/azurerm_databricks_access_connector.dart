// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../identity/azurerm_user_assigned_identity.dart'
    show AzurermUserAssignedIdentity;
import '../resource/azurerm_resource_group.dart' show AzurermResourceGroup;

/// Sensitive field paths for `azurerm_databricks_access_connector`.
const Set<String> _azurermDatabricksAccessConnectorSensitive = <String>{};

/// Typed helper for the `identity` block of
/// `azurerm_databricks_access_connector` (derived from provider schema).
@immutable
final class DatabricksAccessConnectorIdentity {
  const DatabricksAccessConnectorIdentity({
    this.identityIds,
    required this.type,
  });

  final TfArg<List<RefTo<AzurermUserAssignedIdentity>>>? identityIds;

  final DatabricksAccessConnectorType type;

  @internal
  Map<String, Object?> encode() => {
    'identity_ids': ?identityIds?.encodeAs('id').toTfJson(),
    'type': type.toTfJson(),
  };
}

/// `type` — derived from the provider schema description.
extension type const DatabricksAccessConnectorType._(TfArg<String> _)
    implements TfArg<String> {
  DatabricksAccessConnectorType.variable(String name)
    : this._(TfArg.variable(name));
  DatabricksAccessConnectorType.expression(String template)
    : this._(TfArg.expression(template));
  const DatabricksAccessConnectorType.arg(TfArg<String> arg) : this._(arg);

  static const userAssigned = DatabricksAccessConnectorType._(
    TfArgLiteral('UserAssigned'),
  );
  static const systemAssigned = DatabricksAccessConnectorType._(
    TfArgLiteral('SystemAssigned'),
  );
  static const systemAssignedUserAssigned = DatabricksAccessConnectorType._(
    TfArgLiteral('SystemAssigned, UserAssigned'),
  );

  static const List<DatabricksAccessConnectorType> values = [
    userAssigned,
    systemAssigned,
    systemAssignedUserAssigned,
  ];
}

/// Factory wrapper for `azurerm_databricks_access_connector`.
final class AzurermDatabricksAccessConnector extends Resource {
  AzurermDatabricksAccessConnector(
    super.localName, {
    required TfArg<String> location,
    required TfArg<String> name,
    required RefTo<AzurermResourceGroup> resourceGroupName,
    TfArg<Map<String, String>>? tags,
    DatabricksAccessConnectorIdentity? identity,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'location': location,
           'name': name,
           'resource_group_name': resourceGroupName.encodeAs('name'),
           'tags': ?tags,
           if (identity != null) 'identity': TfArg.literal(identity.encode()),
         },
       );

  static const String tfType = 'azurerm_databricks_access_connector';

  @override
  Set<String> get sensitiveFields => _azurermDatabricksAccessConnectorSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermDatabricksAccessConnector>`.
  RefTo<AzurermDatabricksAccessConnector> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `resource_group_name` attribute.
  TfRef<String> get resourceGroupName =>
      TfRef.attribute<String>(this, 'resource_group_name');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');
}
