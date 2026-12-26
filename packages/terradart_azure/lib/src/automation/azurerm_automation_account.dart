// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../identity/azurerm_user_assigned_identity.dart'
    show AzurermUserAssignedIdentity;
import '../key_vault/azurerm_key_vault_key.dart' show AzurermKeyVaultKey;
import '../resource/azurerm_resource_group.dart' show AzurermResourceGroup;

/// Sensitive field paths for `azurerm_automation_account`.
const Set<String> _azurermAutomationAccountSensitive = <String>{
  'dsc_primary_access_key',
  'dsc_secondary_access_key',
};

/// Automation Account Sku enum for `sku_name`.
extension type const AutomationAccountSkuName._(TfArg<String> _)
    implements TfArg<String> {
  AutomationAccountSkuName.variable(String name) : this._(TfArg.variable(name));
  AutomationAccountSkuName.expression(String template)
    : this._(TfArg.expression(template));
  const AutomationAccountSkuName.arg(TfArg<String> arg) : this._(arg);

  static const basic = AutomationAccountSkuName._(TfArgLiteral('Basic'));
  static const free = AutomationAccountSkuName._(TfArgLiteral('Free'));

  static const List<AutomationAccountSkuName> values = [basic, free];
}

/// Typed helper for the `encryption` block of
/// `azurerm_automation_account` (derived from provider schema).
@immutable
final class AutomationAccountEncryption {
  const AutomationAccountEncryption({
    required this.keyVaultKeyId,
    this.userAssignedIdentityId,
  });

  final RefTo<AzurermKeyVaultKey> keyVaultKeyId;

  final RefTo<AzurermUserAssignedIdentity>? userAssignedIdentityId;

  @internal
  Map<String, Object?> encode() => {
    'key_vault_key_id': keyVaultKeyId.encodeAs('id').toTfJson(),
    'user_assigned_identity_id': ?userAssignedIdentityId
        ?.encodeAs('id')
        .toTfJson(),
  };
}

/// Typed helper for the `identity` block of
/// `azurerm_automation_account` (derived from provider schema).
@immutable
final class AutomationAccountIdentity {
  const AutomationAccountIdentity({this.identityIds, required this.type});

  final TfArg<List<RefTo<AzurermUserAssignedIdentity>>>? identityIds;

  final AutomationAccountType type;

  @internal
  Map<String, Object?> encode() => {
    'identity_ids': ?identityIds?.encodeAs('id').toTfJson(),
    'type': type.toTfJson(),
  };
}

/// `type` — derived from the provider schema description.
extension type const AutomationAccountType._(TfArg<String> _)
    implements TfArg<String> {
  AutomationAccountType.variable(String name) : this._(TfArg.variable(name));
  AutomationAccountType.expression(String template)
    : this._(TfArg.expression(template));
  const AutomationAccountType.arg(TfArg<String> arg) : this._(arg);

  static const userAssigned = AutomationAccountType._(
    TfArgLiteral('UserAssigned'),
  );
  static const systemAssigned = AutomationAccountType._(
    TfArgLiteral('SystemAssigned'),
  );
  static const systemAssignedUserAssigned = AutomationAccountType._(
    TfArgLiteral('SystemAssigned, UserAssigned'),
  );

  static const List<AutomationAccountType> values = [
    userAssigned,
    systemAssigned,
    systemAssignedUserAssigned,
  ];
}

/// Factory wrapper for `azurerm_automation_account`.
///
/// Manages an Automation Account.
final class AzurermAutomationAccount extends Resource {
  AzurermAutomationAccount(
    super.localName, {
    TfArg<bool>? localAuthenticationEnabled,
    required TfArg<String> location,
    required TfArg<String> name,
    TfArg<bool>? publicNetworkAccessEnabled,
    required RefTo<AzurermResourceGroup> resourceGroupName,
    required AutomationAccountSkuName skuName,
    TfArg<Map<String, String>>? tags,
    List<AutomationAccountEncryption>? encryption,
    AutomationAccountIdentity? identity,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'local_authentication_enabled': ?localAuthenticationEnabled,
           'location': location,
           'name': name,
           'public_network_access_enabled': ?publicNetworkAccessEnabled,
           'resource_group_name': resourceGroupName.encodeAs('name'),
           'sku_name': skuName,
           'tags': ?tags,
           if (encryption != null)
             'encryption': TfArg.literal([
               for (final e in encryption) e.encode(),
             ]),
           if (identity != null) 'identity': TfArg.literal(identity.encode()),
         },
       );

  static const String tfType = 'azurerm_automation_account';

  @override
  Set<String> get sensitiveFields => _azurermAutomationAccountSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermAutomationAccount>`.
  RefTo<AzurermAutomationAccount> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `dsc_primary_access_key` attribute.
  TfRef<String> get dscPrimaryAccessKey =>
      TfRef.attribute<String>(this, 'dsc_primary_access_key');

  /// Reference to `dsc_secondary_access_key` attribute.
  TfRef<String> get dscSecondaryAccessKey =>
      TfRef.attribute<String>(this, 'dsc_secondary_access_key');

  /// Reference to `dsc_server_endpoint` attribute.
  TfRef<String> get dscServerEndpoint =>
      TfRef.attribute<String>(this, 'dsc_server_endpoint');

  /// Reference to `hybrid_service_url` attribute.
  TfRef<String> get hybridServiceUrl =>
      TfRef.attribute<String>(this, 'hybrid_service_url');

  /// Reference to `private_endpoint_connection` attribute.
  TfRef<List<Map<String, Object?>>> get privateEndpointConnection =>
      TfRef.attribute<List<Map<String, Object?>>>(
        this,
        'private_endpoint_connection',
      );

  /// Reference to `local_authentication_enabled` attribute.
  TfRef<bool> get localAuthenticationEnabled =>
      TfRef.attribute<bool>(this, 'local_authentication_enabled');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `public_network_access_enabled` attribute.
  TfRef<bool> get publicNetworkAccessEnabled =>
      TfRef.attribute<bool>(this, 'public_network_access_enabled');

  /// Reference to `resource_group_name` attribute.
  TfRef<String> get resourceGroupName =>
      TfRef.attribute<String>(this, 'resource_group_name');

  /// Reference to `sku_name` attribute.
  TfRef<String> get skuName => TfRef.attribute<String>(this, 'sku_name');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');
}
