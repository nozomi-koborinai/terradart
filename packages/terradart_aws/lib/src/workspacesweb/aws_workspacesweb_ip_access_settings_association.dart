// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../workspacesweb/aws_workspacesweb_ip_access_settings.dart'
    show AwsWorkspaceswebIpAccessSettings;
import '../workspacesweb/aws_workspacesweb_portal.dart'
    show AwsWorkspaceswebPortal;

/// Sensitive field paths for `aws_workspacesweb_ip_access_settings_association`.
const Set<String> _awsWorkspaceswebIpAccessSettingsAssociationSensitive =
    <String>{};

/// Factory wrapper for `aws_workspacesweb_ip_access_settings_association`.
final class AwsWorkspaceswebIpAccessSettingsAssociation extends Resource {
  AwsWorkspaceswebIpAccessSettingsAssociation(
    super.localName, {
    required RefTo<AwsWorkspaceswebIpAccessSettings> ipAccessSettingsArn,
    required RefTo<AwsWorkspaceswebPortal> portalArn,
    TfArg<String>? region,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'ip_access_settings_arn': ipAccessSettingsArn.encodeAs(
             'ip_access_settings_arn',
           ),
           'portal_arn': portalArn.encodeAs('portal_arn'),
           'region': ?region,
         },
       );

  static const String tfType =
      'aws_workspacesweb_ip_access_settings_association';

  @override
  Set<String> get sensitiveFields =>
      _awsWorkspaceswebIpAccessSettingsAssociationSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsWorkspaceswebIpAccessSettingsAssociation>`.
  RefTo<AwsWorkspaceswebIpAccessSettingsAssociation> get ref => RefTo.of(this);

  /// Reference to `ip_access_settings_arn` attribute.
  TfRef<String> get ipAccessSettingsArn =>
      TfRef.attribute<String>(this, 'ip_access_settings_arn');

  /// Reference to `portal_arn` attribute.
  TfRef<String> get portalArn => TfRef.attribute<String>(this, 'portal_arn');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
