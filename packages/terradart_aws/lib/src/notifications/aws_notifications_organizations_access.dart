// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

/// Sensitive field paths for `aws_notifications_organizations_access`.
const Set<String> _awsNotificationsOrganizationsAccessSensitive = <String>{};

/// Factory wrapper for `aws_notifications_organizations_access`.
final class AwsNotificationsOrganizationsAccess extends Resource {
  AwsNotificationsOrganizationsAccess(
    super.localName, {
    required TfArg<bool> enabled,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(terraformType: tfType, argMap: {'enabled': enabled});

  static const String tfType = 'aws_notifications_organizations_access';

  @override
  Set<String> get sensitiveFields =>
      _awsNotificationsOrganizationsAccessSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsNotificationsOrganizationsAccess>`.
  RefTo<AwsNotificationsOrganizationsAccess> get ref => RefTo.of(this);

  /// Reference to `enabled` attribute.
  TfRef<bool> get enabled => TfRef.attribute<bool>(this, 'enabled');
}
