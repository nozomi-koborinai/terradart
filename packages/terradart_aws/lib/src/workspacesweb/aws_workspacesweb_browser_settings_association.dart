// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../workspacesweb/aws_workspacesweb_browser_settings.dart'
    show AwsWorkspaceswebBrowserSettings;
import '../workspacesweb/aws_workspacesweb_portal.dart'
    show AwsWorkspaceswebPortal;

/// Sensitive field paths for `aws_workspacesweb_browser_settings_association`.
const Set<String> _awsWorkspaceswebBrowserSettingsAssociationSensitive =
    <String>{};

/// Factory wrapper for `aws_workspacesweb_browser_settings_association`.
final class AwsWorkspaceswebBrowserSettingsAssociation extends Resource {
  AwsWorkspaceswebBrowserSettingsAssociation(
    super.localName, {
    required RefTo<AwsWorkspaceswebBrowserSettings> browserSettingsArn,
    required RefTo<AwsWorkspaceswebPortal> portalArn,
    TfArg<String>? region,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'browser_settings_arn': browserSettingsArn.encodeAs(
             'browser_settings_arn',
           ),
           'portal_arn': portalArn.encodeAs('portal_arn'),
           'region': ?region,
         },
       );

  static const String tfType = 'aws_workspacesweb_browser_settings_association';

  @override
  Set<String> get sensitiveFields =>
      _awsWorkspaceswebBrowserSettingsAssociationSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsWorkspaceswebBrowserSettingsAssociation>`.
  RefTo<AwsWorkspaceswebBrowserSettingsAssociation> get ref => RefTo.of(this);

  /// Reference to `browser_settings_arn` attribute.
  TfRef<String> get browserSettingsArn =>
      TfRef.attribute<String>(this, 'browser_settings_arn');

  /// Reference to `portal_arn` attribute.
  TfRef<String> get portalArn => TfRef.attribute<String>(this, 'portal_arn');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
