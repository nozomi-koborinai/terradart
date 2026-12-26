// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../appconfig/aws_appconfig_application.dart'
    show AwsAppconfigApplication;
import '../cloudwatch/aws_cloudwatch_metric_alarm.dart'
    show AwsCloudwatchMetricAlarm;
import '../iam/aws_iam_role.dart' show AwsIamRole;

/// Sensitive field paths for `aws_appconfig_environment`.
const Set<String> _awsAppconfigEnvironmentSensitive = <String>{};

/// Typed helper for the `monitor` block of
/// `aws_appconfig_environment` (derived from provider schema).
@immutable
final class AppconfigEnvironmentMonitor {
  const AppconfigEnvironmentMonitor({
    required this.alarmArn,
    this.alarmRoleArn,
  });

  final RefTo<AwsCloudwatchMetricAlarm> alarmArn;

  final RefTo<AwsIamRole>? alarmRoleArn;

  @internal
  Map<String, Object?> encode() => {
    'alarm_arn': alarmArn.encodeAs('arn').toTfJson(),
    'alarm_role_arn': ?alarmRoleArn?.encodeAs('arn').toTfJson(),
  };
}

/// Factory wrapper for `aws_appconfig_environment`.
final class AwsAppconfigEnvironment extends Resource {
  AwsAppconfigEnvironment(
    super.localName, {
    required RefTo<AwsAppconfigApplication> applicationId,
    TfArg<String>? description,
    required TfArg<String> name,
    TfArg<String>? region,
    TfArg<Map<String, String>>? tags,
    List<AppconfigEnvironmentMonitor>? monitor,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'application_id': applicationId.encodeAs('id'),
           'description': ?description,
           'name': name,
           'region': ?region,
           'tags': ?tags,
           if (monitor != null)
             'monitor': TfArg.literal([for (final e in monitor) e.encode()]),
         },
       );

  static const String tfType = 'aws_appconfig_environment';

  @override
  Set<String> get sensitiveFields => _awsAppconfigEnvironmentSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsAppconfigEnvironment>`.
  RefTo<AwsAppconfigEnvironment> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `environment_id` attribute.
  TfRef<String> get environmentId =>
      TfRef.attribute<String>(this, 'environment_id');

  /// Reference to `state` attribute.
  TfRef<String> get state => TfRef.attribute<String>(this, 'state');

  /// Reference to `tags_all` attribute.
  TfRef<Map<String, String>> get tagsAll =>
      TfRef.attribute<Map<String, String>>(this, 'tags_all');

  /// Reference to `application_id` attribute.
  TfRef<String> get applicationId =>
      TfRef.attribute<String>(this, 'application_id');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');
}
