// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../workspacesweb/aws_workspacesweb_data_protection_settings.dart'
    show AwsWorkspaceswebDataProtectionSettings;
import '../workspacesweb/aws_workspacesweb_portal.dart'
    show AwsWorkspaceswebPortal;

/// Sensitive field paths for `aws_workspacesweb_data_protection_settings_association`.
const Set<String> _awsWorkspaceswebDataProtectionSettingsAssociationSensitive =
    <String>{};

/// Factory wrapper for `aws_workspacesweb_data_protection_settings_association`.
final class AwsWorkspaceswebDataProtectionSettingsAssociation extends Resource {
  AwsWorkspaceswebDataProtectionSettingsAssociation(
    super.localName, {
    required RefTo<AwsWorkspaceswebDataProtectionSettings>
    dataProtectionSettingsArn,
    required RefTo<AwsWorkspaceswebPortal> portalArn,
    TfArg<String>? region,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'data_protection_settings_arn': dataProtectionSettingsArn.encodeAs(
             'data_protection_settings_arn',
           ),
           'portal_arn': portalArn.encodeAs('portal_arn'),
           'region': ?region,
         },
       );

  static const String tfType =
      'aws_workspacesweb_data_protection_settings_association';

  @override
  Set<String> get sensitiveFields =>
      _awsWorkspaceswebDataProtectionSettingsAssociationSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsWorkspaceswebDataProtectionSettingsAssociation>`.
  RefTo<AwsWorkspaceswebDataProtectionSettingsAssociation> get ref =>
      RefTo.of(this);

  /// Reference to `data_protection_settings_arn` attribute.
  TfRef<String> get dataProtectionSettingsArn =>
      TfRef.attribute<String>(this, 'data_protection_settings_arn');

  /// Reference to `portal_arn` attribute.
  TfRef<String> get portalArn => TfRef.attribute<String>(this, 'portal_arn');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
