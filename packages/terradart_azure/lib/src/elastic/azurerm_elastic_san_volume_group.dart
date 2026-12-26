// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../elastic/azurerm_elastic_san.dart' show AzurermElasticSan;
import '../identity/azurerm_user_assigned_identity.dart'
    show AzurermUserAssignedIdentity;
import '../subnet/azurerm_subnet.dart' show AzurermSubnet;

/// Sensitive field paths for `azurerm_elastic_san_volume_group`.
const Set<String> _azurermElasticSanVolumeGroupSensitive = <String>{};

/// Elastic San Volume Group Encryption enum for `encryption_type`.
extension type const ElasticSanVolumeGroupEncryptionType._(TfArg<String> _)
    implements TfArg<String> {
  ElasticSanVolumeGroupEncryptionType.variable(String name)
    : this._(TfArg.variable(name));
  ElasticSanVolumeGroupEncryptionType.expression(String template)
    : this._(TfArg.expression(template));
  const ElasticSanVolumeGroupEncryptionType.arg(TfArg<String> arg)
    : this._(arg);

  static const encryptionAtRestWithCustomerManagedKey =
      ElasticSanVolumeGroupEncryptionType._(
        TfArgLiteral('EncryptionAtRestWithCustomerManagedKey'),
      );
  static const encryptionAtRestWithPlatformKey =
      ElasticSanVolumeGroupEncryptionType._(
        TfArgLiteral('EncryptionAtRestWithPlatformKey'),
      );

  static const List<ElasticSanVolumeGroupEncryptionType> values = [
    encryptionAtRestWithCustomerManagedKey,
    encryptionAtRestWithPlatformKey,
  ];
}

/// Elastic San Volume Group Protocol enum for `protocol_type`.
extension type const ElasticSanVolumeGroupProtocolType._(TfArg<String> _)
    implements TfArg<String> {
  ElasticSanVolumeGroupProtocolType.variable(String name)
    : this._(TfArg.variable(name));
  ElasticSanVolumeGroupProtocolType.expression(String template)
    : this._(TfArg.expression(template));
  const ElasticSanVolumeGroupProtocolType.arg(TfArg<String> arg) : this._(arg);

  static const iscsi = ElasticSanVolumeGroupProtocolType._(
    TfArgLiteral('Iscsi'),
  );

  static const List<ElasticSanVolumeGroupProtocolType> values = [iscsi];
}

/// Typed helper for the `encryption` block of
/// `azurerm_elastic_san_volume_group` (derived from provider schema).
@immutable
final class ElasticSanVolumeGroupEncryption {
  const ElasticSanVolumeGroupEncryption({
    required this.keyVaultKeyId,
    this.userAssignedIdentityId,
  });

  final TfArg<String> keyVaultKeyId;

  final RefTo<AzurermUserAssignedIdentity>? userAssignedIdentityId;

  @internal
  Map<String, Object?> encode() => {
    'key_vault_key_id': keyVaultKeyId.toTfJson(),
    'user_assigned_identity_id': ?userAssignedIdentityId
        ?.encodeAs('id')
        .toTfJson(),
  };
}

/// Typed helper for the `identity` block of
/// `azurerm_elastic_san_volume_group` (derived from provider schema).
@immutable
final class ElasticSanVolumeGroupIdentity {
  const ElasticSanVolumeGroupIdentity({this.identityIds, required this.type});

  final TfArg<List<RefTo<AzurermUserAssignedIdentity>>>? identityIds;

  final ElasticSanVolumeGroupType type;

  @internal
  Map<String, Object?> encode() => {
    'identity_ids': ?identityIds?.encodeAs('id').toTfJson(),
    'type': type.toTfJson(),
  };
}

/// `type` — derived from the provider schema description.
extension type const ElasticSanVolumeGroupType._(TfArg<String> _)
    implements TfArg<String> {
  ElasticSanVolumeGroupType.variable(String name)
    : this._(TfArg.variable(name));
  ElasticSanVolumeGroupType.expression(String template)
    : this._(TfArg.expression(template));
  const ElasticSanVolumeGroupType.arg(TfArg<String> arg) : this._(arg);

  static const userAssigned = ElasticSanVolumeGroupType._(
    TfArgLiteral('UserAssigned'),
  );
  static const systemAssigned = ElasticSanVolumeGroupType._(
    TfArgLiteral('SystemAssigned'),
  );

  static const List<ElasticSanVolumeGroupType> values = [
    userAssigned,
    systemAssigned,
  ];
}

/// Typed helper for the `network_rule` block of
/// `azurerm_elastic_san_volume_group` (derived from provider schema).
@immutable
final class ElasticSanVolumeGroupNetworkRule {
  const ElasticSanVolumeGroupNetworkRule({this.action, required this.subnetId});

  final ElasticSanVolumeGroupAction? action;

  final RefTo<AzurermSubnet> subnetId;

  @internal
  Map<String, Object?> encode() => {
    'action': ?action?.toTfJson(),
    'subnet_id': subnetId.encodeAs('id').toTfJson(),
  };
}

/// `action` — derived from the provider schema description.
extension type const ElasticSanVolumeGroupAction._(TfArg<String> _)
    implements TfArg<String> {
  ElasticSanVolumeGroupAction.variable(String name)
    : this._(TfArg.variable(name));
  ElasticSanVolumeGroupAction.expression(String template)
    : this._(TfArg.expression(template));
  const ElasticSanVolumeGroupAction.arg(TfArg<String> arg) : this._(arg);

  static const allow = ElasticSanVolumeGroupAction._(TfArgLiteral('Allow'));

  static const List<ElasticSanVolumeGroupAction> values = [allow];
}

/// Factory wrapper for `azurerm_elastic_san_volume_group`.
final class AzurermElasticSanVolumeGroup extends Resource {
  AzurermElasticSanVolumeGroup(
    super.localName, {
    required RefTo<AzurermElasticSan> elasticSanId,
    ElasticSanVolumeGroupEncryptionType? encryptionType,
    required TfArg<String> name,
    ElasticSanVolumeGroupProtocolType? protocolType,
    ElasticSanVolumeGroupEncryption? encryption,
    ElasticSanVolumeGroupIdentity? identity,
    List<ElasticSanVolumeGroupNetworkRule>? networkRule,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'elastic_san_id': elasticSanId.encodeAs('id'),
           'encryption_type': ?encryptionType,
           'name': name,
           'protocol_type': ?protocolType,
           if (encryption != null)
             'encryption': TfArg.literal(encryption.encode()),
           if (identity != null) 'identity': TfArg.literal(identity.encode()),
           if (networkRule != null)
             'network_rule': TfArg.literal([
               for (final e in networkRule) e.encode(),
             ]),
         },
       );

  static const String tfType = 'azurerm_elastic_san_volume_group';

  @override
  Set<String> get sensitiveFields => _azurermElasticSanVolumeGroupSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermElasticSanVolumeGroup>`.
  RefTo<AzurermElasticSanVolumeGroup> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `elastic_san_id` attribute.
  TfRef<String> get elasticSanId =>
      TfRef.attribute<String>(this, 'elastic_san_id');

  /// Reference to `encryption_type` attribute.
  TfRef<String> get encryptionType =>
      TfRef.attribute<String>(this, 'encryption_type');

  /// Reference to `protocol_type` attribute.
  TfRef<String> get protocolType =>
      TfRef.attribute<String>(this, 'protocol_type');
}
