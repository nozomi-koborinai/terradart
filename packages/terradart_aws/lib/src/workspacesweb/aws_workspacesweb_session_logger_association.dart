// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../workspacesweb/aws_workspacesweb_portal.dart'
    show AwsWorkspaceswebPortal;
import '../workspacesweb/aws_workspacesweb_session_logger.dart'
    show AwsWorkspaceswebSessionLogger;

/// Sensitive field paths for `aws_workspacesweb_session_logger_association`.
const Set<String> _awsWorkspaceswebSessionLoggerAssociationSensitive =
    <String>{};

/// Factory wrapper for `aws_workspacesweb_session_logger_association`.
final class AwsWorkspaceswebSessionLoggerAssociation extends Resource {
  AwsWorkspaceswebSessionLoggerAssociation(
    super.localName, {
    required RefTo<AwsWorkspaceswebPortal> portalArn,
    TfArg<String>? region,
    required RefTo<AwsWorkspaceswebSessionLogger> sessionLoggerArn,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'portal_arn': portalArn.encodeAs('portal_arn'),
           'region': ?region,
           'session_logger_arn': sessionLoggerArn.encodeAs(
             'session_logger_arn',
           ),
         },
       );

  static const String tfType = 'aws_workspacesweb_session_logger_association';

  @override
  Set<String> get sensitiveFields =>
      _awsWorkspaceswebSessionLoggerAssociationSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsWorkspaceswebSessionLoggerAssociation>`.
  RefTo<AwsWorkspaceswebSessionLoggerAssociation> get ref => RefTo.of(this);

  /// Reference to `portal_arn` attribute.
  TfRef<String> get portalArn => TfRef.attribute<String>(this, 'portal_arn');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `session_logger_arn` attribute.
  TfRef<String> get sessionLoggerArn =>
      TfRef.attribute<String>(this, 'session_logger_arn');
}
