// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../cloudwatch/aws_cloudwatch_metric_alarm.dart'
    show AwsCloudwatchMetricAlarm;

/// Sensitive field paths for `aws_cloudwatch_composite_alarm`.
const Set<String> _awsCloudwatchCompositeAlarmSensitive = <String>{};

/// Typed helper for the `actions_suppressor` block of
/// `aws_cloudwatch_composite_alarm` (derived from provider schema).
@immutable
final class CloudwatchCompositeAlarmActionsSuppressor {
  const CloudwatchCompositeAlarmActionsSuppressor({
    required this.alarm,
    required this.extensionPeriod,
    required this.waitPeriod,
  });

  final RefTo<AwsCloudwatchMetricAlarm> alarm;

  final TfArg<num> extensionPeriod;

  final TfArg<num> waitPeriod;

  @internal
  Map<String, Object?> encode() => {
    'alarm': alarm.encodeAs('alarm_name').toTfJson(),
    'extension_period': extensionPeriod.toTfJson(),
    'wait_period': waitPeriod.toTfJson(),
  };
}

/// Factory wrapper for `aws_cloudwatch_composite_alarm`.
final class AwsCloudwatchCompositeAlarm extends Resource {
  AwsCloudwatchCompositeAlarm(
    super.localName, {
    TfArg<bool>? actionsEnabled,
    TfArg<List<String>>? alarmActions,
    TfArg<String>? alarmDescription,
    required TfArg<String> alarmName,
    required TfArg<String> alarmRule,
    TfArg<List<String>>? insufficientDataActions,
    TfArg<List<String>>? okActions,
    TfArg<String>? region,
    TfArg<Map<String, String>>? tags,
    CloudwatchCompositeAlarmActionsSuppressor? actionsSuppressor,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'actions_enabled': ?actionsEnabled,
           'alarm_actions': ?alarmActions,
           'alarm_description': ?alarmDescription,
           'alarm_name': alarmName,
           'alarm_rule': alarmRule,
           'insufficient_data_actions': ?insufficientDataActions,
           'ok_actions': ?okActions,
           'region': ?region,
           'tags': ?tags,
           if (actionsSuppressor != null)
             'actions_suppressor': TfArg.literal(actionsSuppressor.encode()),
         },
       );

  static const String tfType = 'aws_cloudwatch_composite_alarm';

  @override
  Set<String> get sensitiveFields => _awsCloudwatchCompositeAlarmSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsCloudwatchCompositeAlarm>`.
  RefTo<AwsCloudwatchCompositeAlarm> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `actions_enabled` attribute.
  TfRef<bool> get actionsEnabled =>
      TfRef.attribute<bool>(this, 'actions_enabled');

  /// Reference to `alarm_actions` attribute.
  TfRef<List<String>> get alarmActions =>
      TfRef.attribute<List<String>>(this, 'alarm_actions');

  /// Reference to `alarm_description` attribute.
  TfRef<String> get alarmDescription =>
      TfRef.attribute<String>(this, 'alarm_description');

  /// Reference to `alarm_name` attribute.
  TfRef<String> get alarmName => TfRef.attribute<String>(this, 'alarm_name');

  /// Reference to `alarm_rule` attribute.
  TfRef<String> get alarmRule => TfRef.attribute<String>(this, 'alarm_rule');

  /// Reference to `insufficient_data_actions` attribute.
  TfRef<List<String>> get insufficientDataActions =>
      TfRef.attribute<List<String>>(this, 'insufficient_data_actions');

  /// Reference to `ok_actions` attribute.
  TfRef<List<String>> get okActions =>
      TfRef.attribute<List<String>>(this, 'ok_actions');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');
}
