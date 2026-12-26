// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../workspacesweb/aws_workspacesweb_portal.dart'
    show AwsWorkspaceswebPortal;
import '../workspacesweb/aws_workspacesweb_user_settings.dart'
    show AwsWorkspaceswebUserSettings;

/// Sensitive field paths for `aws_workspacesweb_user_settings_association`.
const Set<String> _awsWorkspaceswebUserSettingsAssociationSensitive =
    <String>{};

/// Factory wrapper for `aws_workspacesweb_user_settings_association`.
final class AwsWorkspaceswebUserSettingsAssociation extends Resource {
  AwsWorkspaceswebUserSettingsAssociation(
    super.localName, {
    required RefTo<AwsWorkspaceswebPortal> portalArn,
    TfArg<String>? region,
    required RefTo<AwsWorkspaceswebUserSettings> userSettingsArn,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'portal_arn': portalArn.encodeAs('portal_arn'),
           'region': ?region,
           'user_settings_arn': userSettingsArn.encodeAs('user_settings_arn'),
         },
       );

  static const String tfType = 'aws_workspacesweb_user_settings_association';

  @override
  Set<String> get sensitiveFields =>
      _awsWorkspaceswebUserSettingsAssociationSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsWorkspaceswebUserSettingsAssociation>`.
  RefTo<AwsWorkspaceswebUserSettingsAssociation> get ref => RefTo.of(this);

  /// Reference to `portal_arn` attribute.
  TfRef<String> get portalArn => TfRef.attribute<String>(this, 'portal_arn');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `user_settings_arn` attribute.
  TfRef<String> get userSettingsArn =>
      TfRef.attribute<String>(this, 'user_settings_arn');
}
