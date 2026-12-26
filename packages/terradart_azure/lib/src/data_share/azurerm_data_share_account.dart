// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../resource/azurerm_resource_group.dart' show AzurermResourceGroup;

/// Sensitive field paths for `azurerm_data_share_account`.
const Set<String> _azurermDataShareAccountSensitive = <String>{};

/// Typed helper for the `identity` block of
/// `azurerm_data_share_account` (derived from provider schema).
@immutable
final class DataShareAccountIdentity {
  const DataShareAccountIdentity({required this.type});

  final DataShareAccountType type;

  @internal
  Map<String, Object?> encode() => {'type': type.toTfJson()};
}

/// `type` — derived from the provider schema description.
extension type const DataShareAccountType._(TfArg<String> _)
    implements TfArg<String> {
  DataShareAccountType.variable(String name) : this._(TfArg.variable(name));
  DataShareAccountType.expression(String template)
    : this._(TfArg.expression(template));
  const DataShareAccountType.arg(TfArg<String> arg) : this._(arg);

  static const systemAssigned = DataShareAccountType._(
    TfArgLiteral('SystemAssigned'),
  );

  static const List<DataShareAccountType> values = [systemAssigned];
}

/// Factory wrapper for `azurerm_data_share_account`.
///
/// Manages a Data Share Account.
final class AzurermDataShareAccount extends Resource {
  AzurermDataShareAccount(
    super.localName, {
    required TfArg<String> location,
    required TfArg<String> name,
    required RefTo<AzurermResourceGroup> resourceGroupName,
    TfArg<Map<String, String>>? tags,
    required DataShareAccountIdentity identity,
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
           'identity': TfArg.literal(identity.encode()),
         },
       );

  static const String tfType = 'azurerm_data_share_account';

  @override
  Set<String> get sensitiveFields => _azurermDataShareAccountSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermDataShareAccount>`.
  RefTo<AzurermDataShareAccount> get ref => RefTo.of(this);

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
