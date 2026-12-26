// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../vmwareengine/google_vmwareengine_private_cloud.dart'
    show GoogleVmwareenginePrivateCloud;

/// Sensitive field paths for `google_vmwareengine_upgrades`.
const Set<String> _googleVmwareengineUpgradesSensitive = <String>{};

/// Factory wrapper for `google_vmwareengine_upgrades`.
///
/// Read-only data source on the apply-excluded leftover path
/// (synth + `terraform validate` only). Do not apply.
final class DataGoogleVmwareengineUpgrades extends Data {
  DataGoogleVmwareengineUpgrades(
    super.localName, {
    TfArg<String>? name,
    required RefTo<GoogleVmwareenginePrivateCloud> parent,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {'name': ?name, 'parent': parent.encodeAs('id')},
       );

  static const String tfType = 'google_vmwareengine_upgrades';

  @override
  Set<String> get sensitiveFields => _googleVmwareengineUpgradesSensitive;

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `upgrades` attribute.
  TfRef<List<Map<String, Object?>>> get upgrades =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'upgrades');

  /// Reference to `parent` attribute.
  TfRef<String> get parent => TfRef.attribute<String>(this, 'parent');
}
