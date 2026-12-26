// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../identity/azurerm_user_assigned_identity.dart'
    show AzurermUserAssignedIdentity;
import '../mssql/azurerm_mssql_database.dart' show AzurermMssqlDatabase;

/// Sensitive field paths for `azurerm_mssql_job_agent`.
const Set<String> _azurermMssqlJobAgentSensitive = <String>{};

/// Mssql Job Agent enum for `sku`.
extension type const MssqlJobAgentSku._(TfArg<String> _)
    implements TfArg<String> {
  MssqlJobAgentSku.variable(String name) : this._(TfArg.variable(name));
  MssqlJobAgentSku.expression(String template)
    : this._(TfArg.expression(template));
  const MssqlJobAgentSku.arg(TfArg<String> arg) : this._(arg);

  static const ja100 = MssqlJobAgentSku._(TfArgLiteral('JA100'));
  static const ja200 = MssqlJobAgentSku._(TfArgLiteral('JA200'));
  static const ja400 = MssqlJobAgentSku._(TfArgLiteral('JA400'));
  static const ja800 = MssqlJobAgentSku._(TfArgLiteral('JA800'));

  static const List<MssqlJobAgentSku> values = [ja100, ja200, ja400, ja800];
}

/// Typed helper for the `identity` block of
/// `azurerm_mssql_job_agent` (derived from provider schema).
@immutable
final class MssqlJobAgentIdentity {
  const MssqlJobAgentIdentity({required this.identityIds, required this.type});

  final TfArg<List<RefTo<AzurermUserAssignedIdentity>>> identityIds;

  final MssqlJobAgentType type;

  @internal
  Map<String, Object?> encode() => {
    'identity_ids': identityIds.encodeAs('id').toTfJson(),
    'type': type.toTfJson(),
  };
}

/// `type` — derived from the provider schema description.
extension type const MssqlJobAgentType._(TfArg<String> _)
    implements TfArg<String> {
  MssqlJobAgentType.variable(String name) : this._(TfArg.variable(name));
  MssqlJobAgentType.expression(String template)
    : this._(TfArg.expression(template));
  const MssqlJobAgentType.arg(TfArg<String> arg) : this._(arg);

  static const userAssigned = MssqlJobAgentType._(TfArgLiteral('UserAssigned'));

  static const List<MssqlJobAgentType> values = [userAssigned];
}

/// Factory wrapper for `azurerm_mssql_job_agent`.
///
/// Manages an Elastic Job Agent.
final class AzurermMssqlJobAgent extends Resource {
  AzurermMssqlJobAgent(
    super.localName, {
    required RefTo<AzurermMssqlDatabase> databaseId,
    required TfArg<String> location,
    required TfArg<String> name,
    MssqlJobAgentSku? sku,
    TfArg<Map<String, String>>? tags,
    MssqlJobAgentIdentity? identity,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'database_id': databaseId.encodeAs('id'),
           'location': location,
           'name': name,
           'sku': ?sku,
           'tags': ?tags,
           if (identity != null) 'identity': TfArg.literal(identity.encode()),
         },
       );

  static const String tfType = 'azurerm_mssql_job_agent';

  @override
  Set<String> get sensitiveFields => _azurermMssqlJobAgentSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermMssqlJobAgent>`.
  RefTo<AzurermMssqlJobAgent> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `database_id` attribute.
  TfRef<String> get databaseId => TfRef.attribute<String>(this, 'database_id');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `sku` attribute.
  TfRef<String> get sku => TfRef.attribute<String>(this, 'sku');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');
}
