// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../elastic/azurerm_elastic_san.dart' show AzurermElasticSan;
import '../elastic/azurerm_elastic_san_volume_group.dart';

/// Sensitive field paths for `azurerm_elastic_san_volume_group`.
const Set<String> _azurermElasticSanVolumeGroupSensitive = <String>{};

/// Factory wrapper for `azurerm_elastic_san_volume_group`.
final class DataAzurermElasticSanVolumeGroup extends Data {
  DataAzurermElasticSanVolumeGroup(
    super.localName, {
    required RefTo<AzurermElasticSan> elasticSanId,
    required TfArg<String> name,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {'elastic_san_id': elasticSanId.encodeAs('id'), 'name': name},
       );

  static const String tfType = 'azurerm_elastic_san_volume_group';

  @override
  Set<String> get sensitiveFields => _azurermElasticSanVolumeGroupSensitive;

  /// A reference to the `azurerm_elastic_san_volume_group` this data source reads, for
  /// arguments typed `RefTo<AzurermElasticSanVolumeGroup>`.
  RefTo<AzurermElasticSanVolumeGroup> get ref =>
      refAs<AzurermElasticSanVolumeGroup>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `encryption` attribute.
  TfRef<List<Map<String, Object?>>> get encryption =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'encryption');

  /// Reference to `encryption_type` attribute.
  TfRef<String> get encryptionType =>
      TfRef.attribute<String>(this, 'encryption_type');

  /// Reference to `identity` attribute.
  TfRef<List<Map<String, Object?>>> get identity =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'identity');

  /// Reference to `network_rule` attribute.
  TfRef<List<Map<String, Object?>>> get networkRule =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'network_rule');

  /// Reference to `protocol_type` attribute.
  TfRef<String> get protocolType =>
      TfRef.attribute<String>(this, 'protocol_type');

  /// Reference to `elastic_san_id` attribute.
  TfRef<String> get elasticSanId =>
      TfRef.attribute<String>(this, 'elastic_san_id');
}
