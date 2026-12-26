// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../elastic/azurerm_elastic_san_volume_group.dart'
    show AzurermElasticSanVolumeGroup;

/// Sensitive field paths for `azurerm_elastic_san_volume`.
const Set<String> _azurermElasticSanVolumeSensitive = <String>{};

/// Typed helper for the `create_source` block of
/// `azurerm_elastic_san_volume` (derived from provider schema).
@immutable
final class ElasticSanVolumeCreateSource {
  const ElasticSanVolumeCreateSource({
    required this.sourceId,
    required this.sourceType,
  });

  final TfArg<String> sourceId;

  final ElasticSanVolumeSourceType sourceType;

  @internal
  Map<String, Object?> encode() => {
    'source_id': sourceId.toTfJson(),
    'source_type': sourceType.toTfJson(),
  };
}

/// `source_type` — derived from the provider schema description.
extension type const ElasticSanVolumeSourceType._(TfArg<String> _)
    implements TfArg<String> {
  ElasticSanVolumeSourceType.variable(String name)
    : this._(TfArg.variable(name));
  ElasticSanVolumeSourceType.expression(String template)
    : this._(TfArg.expression(template));
  const ElasticSanVolumeSourceType.arg(TfArg<String> arg) : this._(arg);

  static const disk = ElasticSanVolumeSourceType._(TfArgLiteral('Disk'));
  static const diskRestorePoint = ElasticSanVolumeSourceType._(
    TfArgLiteral('DiskRestorePoint'),
  );
  static const diskSnapshot = ElasticSanVolumeSourceType._(
    TfArgLiteral('DiskSnapshot'),
  );
  static const volumeSnapshot = ElasticSanVolumeSourceType._(
    TfArgLiteral('VolumeSnapshot'),
  );

  static const List<ElasticSanVolumeSourceType> values = [
    disk,
    diskRestorePoint,
    diskSnapshot,
    volumeSnapshot,
  ];
}

/// Factory wrapper for `azurerm_elastic_san_volume`.
final class AzurermElasticSanVolume extends Resource {
  AzurermElasticSanVolume(
    super.localName, {
    required TfArg<String> name,
    required TfArg<num> sizeInGib,
    required RefTo<AzurermElasticSanVolumeGroup> volumeGroupId,
    ElasticSanVolumeCreateSource? createSource,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'name': name,
           'size_in_gib': sizeInGib,
           'volume_group_id': volumeGroupId.encodeAs('id'),
           if (createSource != null)
             'create_source': TfArg.literal(createSource.encode()),
         },
       );

  static const String tfType = 'azurerm_elastic_san_volume';

  @override
  Set<String> get sensitiveFields => _azurermElasticSanVolumeSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermElasticSanVolume>`.
  RefTo<AzurermElasticSanVolume> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `target_iqn` attribute.
  TfRef<String> get targetIqn => TfRef.attribute<String>(this, 'target_iqn');

  /// Reference to `target_portal_hostname` attribute.
  TfRef<String> get targetPortalHostname =>
      TfRef.attribute<String>(this, 'target_portal_hostname');

  /// Reference to `target_portal_port` attribute.
  TfRef<num> get targetPortalPort =>
      TfRef.attribute<num>(this, 'target_portal_port');

  /// Reference to `volume_id` attribute.
  TfRef<String> get volumeId => TfRef.attribute<String>(this, 'volume_id');

  /// Reference to `size_in_gib` attribute.
  TfRef<num> get sizeInGib => TfRef.attribute<num>(this, 'size_in_gib');

  /// Reference to `volume_group_id` attribute.
  TfRef<String> get volumeGroupId =>
      TfRef.attribute<String>(this, 'volume_group_id');
}
