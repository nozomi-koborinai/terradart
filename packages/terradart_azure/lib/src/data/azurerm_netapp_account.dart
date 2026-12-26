// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../identity/azurerm_user_assigned_identity.dart'
    show AzurermUserAssignedIdentity;
import '../netapp/azurerm_netapp_account.dart';
import '../resource/azurerm_resource_group.dart' show AzurermResourceGroup;

/// Sensitive field paths for `azurerm_netapp_account`.
const Set<String> _azurermNetappAccountSensitive = <String>{};

/// Typed helper for the `identity` block of
/// `azurerm_netapp_account` (derived from provider schema).
@immutable
final class DataNetappAccountIdentity {
  const DataNetappAccountIdentity({this.identityIds, required this.type});

  final TfArg<List<RefTo<AzurermUserAssignedIdentity>>>? identityIds;

  final DataNetappAccountType type;

  @internal
  Map<String, Object?> encode() => {
    'identity_ids': ?identityIds?.encodeAs('id').toTfJson(),
    'type': type.toTfJson(),
  };
}

/// `type` — derived from the provider schema description.
extension type const DataNetappAccountType._(TfArg<String> _)
    implements TfArg<String> {
  DataNetappAccountType.variable(String name) : this._(TfArg.variable(name));
  DataNetappAccountType.expression(String template)
    : this._(TfArg.expression(template));
  const DataNetappAccountType.arg(TfArg<String> arg) : this._(arg);

  static const userAssigned = DataNetappAccountType._(
    TfArgLiteral('UserAssigned'),
  );
  static const systemAssigned = DataNetappAccountType._(
    TfArgLiteral('SystemAssigned'),
  );

  static const List<DataNetappAccountType> values = [
    userAssigned,
    systemAssigned,
  ];
}

/// Factory wrapper for `azurerm_netapp_account`.
///
/// Use this data source to access information about an existing NetApp Account.
final class DataAzurermNetappAccount extends Data {
  DataAzurermNetappAccount(
    super.localName, {
    required TfArg<String> name,
    required RefTo<AzurermResourceGroup> resourceGroupName,
    DataNetappAccountIdentity? identity,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'name': name,
           'resource_group_name': resourceGroupName.encodeAs('name'),
           if (identity != null) 'identity': TfArg.literal(identity.encode()),
         },
       );

  static const String tfType = 'azurerm_netapp_account';

  @override
  Set<String> get sensitiveFields => _azurermNetappAccountSensitive;

  /// A reference to the `azurerm_netapp_account` this data source reads, for
  /// arguments typed `RefTo<AzurermNetappAccount>`.
  RefTo<AzurermNetappAccount> get ref => refAs<AzurermNetappAccount>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');

  /// Reference to `resource_group_name` attribute.
  TfRef<String> get resourceGroupName =>
      TfRef.attribute<String>(this, 'resource_group_name');
}
