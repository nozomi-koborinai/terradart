// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../compute/azurerm_managed_disk.dart' show AzurermManagedDisk;

/// Sensitive field paths for `azurerm_managed_disk_sas_token`.
const Set<String> _azurermManagedDiskSasTokenSensitive = <String>{'sas_url'};

/// Managed Disk Sas Token Access enum for `access_level`.
extension type const ManagedDiskSasTokenAccessLevel._(TfArg<String> _)
    implements TfArg<String> {
  ManagedDiskSasTokenAccessLevel.variable(String name)
    : this._(TfArg.variable(name));
  ManagedDiskSasTokenAccessLevel.expression(String template)
    : this._(TfArg.expression(template));
  const ManagedDiskSasTokenAccessLevel.arg(TfArg<String> arg) : this._(arg);

  static const read = ManagedDiskSasTokenAccessLevel._(TfArgLiteral('Read'));
  static const write = ManagedDiskSasTokenAccessLevel._(TfArgLiteral('Write'));

  static const List<ManagedDiskSasTokenAccessLevel> values = [read, write];
}

/// Factory wrapper for `azurerm_managed_disk_sas_token`.
///
/// Manages a Disk SAS Token.
final class AzurermManagedDiskSasToken extends Resource {
  AzurermManagedDiskSasToken(
    super.localName, {
    required ManagedDiskSasTokenAccessLevel accessLevel,
    required TfArg<num> durationInSeconds,
    required RefTo<AzurermManagedDisk> managedDiskId,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'access_level': accessLevel,
           'duration_in_seconds': durationInSeconds,
           'managed_disk_id': managedDiskId.encodeAs('id'),
         },
       );

  static const String tfType = 'azurerm_managed_disk_sas_token';

  @override
  Set<String> get sensitiveFields => _azurermManagedDiskSasTokenSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermManagedDiskSasToken>`.
  RefTo<AzurermManagedDiskSasToken> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `sas_url` attribute.
  TfRef<String> get sasUrl => TfRef.attribute<String>(this, 'sas_url');

  /// Reference to `access_level` attribute.
  TfRef<String> get accessLevel =>
      TfRef.attribute<String>(this, 'access_level');

  /// Reference to `duration_in_seconds` attribute.
  TfRef<num> get durationInSeconds =>
      TfRef.attribute<num>(this, 'duration_in_seconds');

  /// Reference to `managed_disk_id` attribute.
  TfRef<String> get managedDiskId =>
      TfRef.attribute<String>(this, 'managed_disk_id');
}
