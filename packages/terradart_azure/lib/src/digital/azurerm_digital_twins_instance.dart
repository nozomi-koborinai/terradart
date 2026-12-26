// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../identity/azurerm_user_assigned_identity.dart'
    show AzurermUserAssignedIdentity;
import '../resource/azurerm_resource_group.dart' show AzurermResourceGroup;

/// Sensitive field paths for `azurerm_digital_twins_instance`.
const Set<String> _azurermDigitalTwinsInstanceSensitive = <String>{};

/// Typed helper for the `identity` block of
/// `azurerm_digital_twins_instance` (derived from provider schema).
@immutable
final class DigitalTwinsInstanceIdentity {
  const DigitalTwinsInstanceIdentity({this.identityIds, required this.type});

  final TfArg<List<RefTo<AzurermUserAssignedIdentity>>>? identityIds;

  final DigitalTwinsInstanceType type;

  @internal
  Map<String, Object?> encode() => {
    'identity_ids': ?identityIds?.encodeAs('id').toTfJson(),
    'type': type.toTfJson(),
  };
}

/// `type` — derived from the provider schema description.
extension type const DigitalTwinsInstanceType._(TfArg<String> _)
    implements TfArg<String> {
  DigitalTwinsInstanceType.variable(String name) : this._(TfArg.variable(name));
  DigitalTwinsInstanceType.expression(String template)
    : this._(TfArg.expression(template));
  const DigitalTwinsInstanceType.arg(TfArg<String> arg) : this._(arg);

  static const userAssigned = DigitalTwinsInstanceType._(
    TfArgLiteral('UserAssigned'),
  );
  static const systemAssigned = DigitalTwinsInstanceType._(
    TfArgLiteral('SystemAssigned'),
  );
  static const systemAssignedUserAssigned = DigitalTwinsInstanceType._(
    TfArgLiteral('SystemAssigned, UserAssigned'),
  );

  static const List<DigitalTwinsInstanceType> values = [
    userAssigned,
    systemAssigned,
    systemAssignedUserAssigned,
  ];
}

/// Factory wrapper for `azurerm_digital_twins_instance`.
///
/// Manages a Digital Twins instance.
final class AzurermDigitalTwinsInstance extends Resource {
  AzurermDigitalTwinsInstance(
    super.localName, {
    required TfArg<String> location,
    required TfArg<String> name,
    required RefTo<AzurermResourceGroup> resourceGroupName,
    TfArg<Map<String, String>>? tags,
    DigitalTwinsInstanceIdentity? identity,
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

  static const String tfType = 'azurerm_digital_twins_instance';

  @override
  Set<String> get sensitiveFields => _azurermDigitalTwinsInstanceSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermDigitalTwinsInstance>`.
  RefTo<AzurermDigitalTwinsInstance> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `host_name` attribute.
  TfRef<String> get hostName => TfRef.attribute<String>(this, 'host_name');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `resource_group_name` attribute.
  TfRef<String> get resourceGroupName =>
      TfRef.attribute<String>(this, 'resource_group_name');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');
}
