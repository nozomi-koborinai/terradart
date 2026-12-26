// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../workspacesweb/aws_workspacesweb_network_settings.dart'
    show AwsWorkspaceswebNetworkSettings;
import '../workspacesweb/aws_workspacesweb_portal.dart'
    show AwsWorkspaceswebPortal;

/// Sensitive field paths for `aws_workspacesweb_network_settings_association`.
const Set<String> _awsWorkspaceswebNetworkSettingsAssociationSensitive =
    <String>{};

/// Factory wrapper for `aws_workspacesweb_network_settings_association`.
final class AwsWorkspaceswebNetworkSettingsAssociation extends Resource {
  AwsWorkspaceswebNetworkSettingsAssociation(
    super.localName, {
    required RefTo<AwsWorkspaceswebNetworkSettings> networkSettingsArn,
    required RefTo<AwsWorkspaceswebPortal> portalArn,
    TfArg<String>? region,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'network_settings_arn': networkSettingsArn.encodeAs(
             'network_settings_arn',
           ),
           'portal_arn': portalArn.encodeAs('portal_arn'),
           'region': ?region,
         },
       );

  static const String tfType = 'aws_workspacesweb_network_settings_association';

  @override
  Set<String> get sensitiveFields =>
      _awsWorkspaceswebNetworkSettingsAssociationSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsWorkspaceswebNetworkSettingsAssociation>`.
  RefTo<AwsWorkspaceswebNetworkSettingsAssociation> get ref => RefTo.of(this);

  /// Reference to `network_settings_arn` attribute.
  TfRef<String> get networkSettingsArn =>
      TfRef.attribute<String>(this, 'network_settings_arn');

  /// Reference to `portal_arn` attribute.
  TfRef<String> get portalArn => TfRef.attribute<String>(this, 'portal_arn');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
