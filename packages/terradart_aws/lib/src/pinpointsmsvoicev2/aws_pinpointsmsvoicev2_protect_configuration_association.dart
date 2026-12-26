// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../pinpointsmsvoicev2/aws_pinpointsmsvoicev2_configuration_set.dart'
    show AwsPinpointsmsvoicev2ConfigurationSet;
import '../pinpointsmsvoicev2/aws_pinpointsmsvoicev2_protect_configuration.dart'
    show AwsPinpointsmsvoicev2ProtectConfiguration;

/// Sensitive field paths for `aws_pinpointsmsvoicev2_protect_configuration_association`.
const Set<String>
_awsPinpointsmsvoicev2ProtectConfigurationAssociationSensitive = <String>{};

/// Factory wrapper for `aws_pinpointsmsvoicev2_protect_configuration_association`.
///
/// A configuration set has one protect configuration. Creating this resource
/// replaces the one that is already associated.
final class AwsPinpointsmsvoicev2ProtectConfigurationAssociation
    extends Resource {
  AwsPinpointsmsvoicev2ProtectConfigurationAssociation(
    super.localName, {
    required RefTo<AwsPinpointsmsvoicev2ConfigurationSet> configurationSetName,
    required RefTo<AwsPinpointsmsvoicev2ProtectConfiguration>
    protectConfigurationId,
    TfArg<String>? region,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'configuration_set_name': configurationSetName.encodeAs('name'),
           'protect_configuration_id': protectConfigurationId.encodeAs('id'),
           'region': ?region,
         },
       );

  static const String tfType =
      'aws_pinpointsmsvoicev2_protect_configuration_association';

  @override
  Set<String> get sensitiveFields =>
      _awsPinpointsmsvoicev2ProtectConfigurationAssociationSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsPinpointsmsvoicev2ProtectConfigurationAssociation>`.
  RefTo<AwsPinpointsmsvoicev2ProtectConfigurationAssociation> get ref =>
      RefTo.of(this);

  /// Reference to `configuration_set_name` attribute.
  TfRef<String> get configurationSetName =>
      TfRef.attribute<String>(this, 'configuration_set_name');

  /// Reference to `protect_configuration_id` attribute.
  TfRef<String> get protectConfigurationId =>
      TfRef.attribute<String>(this, 'protect_configuration_id');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
