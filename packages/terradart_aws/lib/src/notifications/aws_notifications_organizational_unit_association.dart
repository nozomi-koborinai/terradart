// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../notifications/aws_notifications_notification_configuration.dart'
    show AwsNotificationsNotificationConfiguration;

/// Sensitive field paths for `aws_notifications_organizational_unit_association`.
const Set<String> _awsNotificationsOrganizationalUnitAssociationSensitive =
    <String>{};

/// Factory wrapper for `aws_notifications_organizational_unit_association`.
final class AwsNotificationsOrganizationalUnitAssociation extends Resource {
  AwsNotificationsOrganizationalUnitAssociation(
    super.localName, {
    required RefTo<AwsNotificationsNotificationConfiguration>
    notificationConfigurationArn,
    required TfArg<String> organizationalUnitId,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'notification_configuration_arn': notificationConfigurationArn
               .encodeAs('arn'),
           'organizational_unit_id': organizationalUnitId,
         },
       );

  static const String tfType =
      'aws_notifications_organizational_unit_association';

  @override
  Set<String> get sensitiveFields =>
      _awsNotificationsOrganizationalUnitAssociationSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsNotificationsOrganizationalUnitAssociation>`.
  RefTo<AwsNotificationsOrganizationalUnitAssociation> get ref =>
      RefTo.of(this);

  /// Reference to `notification_configuration_arn` attribute.
  TfRef<String> get notificationConfigurationArn =>
      TfRef.attribute<String>(this, 'notification_configuration_arn');

  /// Reference to `organizational_unit_id` attribute.
  TfRef<String> get organizationalUnitId =>
      TfRef.attribute<String>(this, 'organizational_unit_id');
}
