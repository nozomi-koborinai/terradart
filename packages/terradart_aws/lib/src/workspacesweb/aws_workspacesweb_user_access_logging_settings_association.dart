// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../workspacesweb/aws_workspacesweb_portal.dart'
    show AwsWorkspaceswebPortal;
import '../workspacesweb/aws_workspacesweb_user_access_logging_settings.dart'
    show AwsWorkspaceswebUserAccessLoggingSettings;

/// Sensitive field paths for `aws_workspacesweb_user_access_logging_settings_association`.
const Set<String>
_awsWorkspaceswebUserAccessLoggingSettingsAssociationSensitive = <String>{};

/// Factory wrapper for `aws_workspacesweb_user_access_logging_settings_association`.
final class AwsWorkspaceswebUserAccessLoggingSettingsAssociation
    extends Resource {
  AwsWorkspaceswebUserAccessLoggingSettingsAssociation(
    super.localName, {
    required RefTo<AwsWorkspaceswebPortal> portalArn,
    TfArg<String>? region,
    required RefTo<AwsWorkspaceswebUserAccessLoggingSettings>
    userAccessLoggingSettingsArn,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'portal_arn': portalArn.encodeAs('portal_arn'),
           'region': ?region,
           'user_access_logging_settings_arn': userAccessLoggingSettingsArn
               .encodeAs('user_access_logging_settings_arn'),
         },
       );

  static const String tfType =
      'aws_workspacesweb_user_access_logging_settings_association';

  @override
  Set<String> get sensitiveFields =>
      _awsWorkspaceswebUserAccessLoggingSettingsAssociationSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsWorkspaceswebUserAccessLoggingSettingsAssociation>`.
  RefTo<AwsWorkspaceswebUserAccessLoggingSettingsAssociation> get ref =>
      RefTo.of(this);

  /// Reference to `portal_arn` attribute.
  TfRef<String> get portalArn => TfRef.attribute<String>(this, 'portal_arn');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `user_access_logging_settings_arn` attribute.
  TfRef<String> get userAccessLoggingSettingsArn =>
      TfRef.attribute<String>(this, 'user_access_logging_settings_arn');
}
