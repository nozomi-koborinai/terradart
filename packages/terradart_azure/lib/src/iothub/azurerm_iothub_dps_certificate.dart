// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../iothub/azurerm_iothub_dps.dart' show AzurermIothubDps;
import '../resource/azurerm_resource_group.dart' show AzurermResourceGroup;

/// Sensitive field paths for `azurerm_iothub_dps_certificate`.
const Set<String> _azurermIothubDpsCertificateSensitive = <String>{
  'certificate_content',
};

/// Factory wrapper for `azurerm_iothub_dps_certificate`.
///
/// Manages an IotHub Device Provisioning Service Certificate.
final class AzurermIothubDpsCertificate extends Resource {
  AzurermIothubDpsCertificate(
    super.localName, {
    required Sensitive<String> certificateContent,
    required RefTo<AzurermIothubDps> iotDpsName,
    TfArg<bool>? isVerified,
    required TfArg<String> name,
    required RefTo<AzurermResourceGroup> resourceGroupName,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'certificate_content': certificateContent,
           'iot_dps_name': iotDpsName.encodeAs('name'),
           'is_verified': ?isVerified,
           'name': name,
           'resource_group_name': resourceGroupName.encodeAs('name'),
         },
       );

  static const String tfType = 'azurerm_iothub_dps_certificate';

  @override
  Set<String> get sensitiveFields => _azurermIothubDpsCertificateSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermIothubDpsCertificate>`.
  RefTo<AzurermIothubDpsCertificate> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `certificate_content` attribute.
  TfRef<String> get certificateContent =>
      TfRef.attribute<String>(this, 'certificate_content');

  /// Reference to `iot_dps_name` attribute.
  TfRef<String> get iotDpsName => TfRef.attribute<String>(this, 'iot_dps_name');

  /// Reference to `is_verified` attribute.
  TfRef<bool> get isVerified => TfRef.attribute<bool>(this, 'is_verified');

  /// Reference to `resource_group_name` attribute.
  TfRef<String> get resourceGroupName =>
      TfRef.attribute<String>(this, 'resource_group_name');
}
