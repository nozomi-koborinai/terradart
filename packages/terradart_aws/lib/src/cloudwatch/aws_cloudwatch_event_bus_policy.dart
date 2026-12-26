// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../cloudwatch/aws_cloudwatch_event_bus.dart' show AwsCloudwatchEventBus;

/// Sensitive field paths for `aws_cloudwatch_event_bus_policy`.
const Set<String> _awsCloudwatchEventBusPolicySensitive = <String>{};

/// Factory wrapper for `aws_cloudwatch_event_bus_policy`.
final class AwsCloudwatchEventBusPolicy extends Resource {
  AwsCloudwatchEventBusPolicy(
    super.localName, {
    RefTo<AwsCloudwatchEventBus>? eventBusName,
    required TfArg<String> policy,
    TfArg<String>? region,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'event_bus_name': ?eventBusName?.encodeAs('name'),
           'policy': policy,
           'region': ?region,
         },
       );

  static const String tfType = 'aws_cloudwatch_event_bus_policy';

  @override
  Set<String> get sensitiveFields => _awsCloudwatchEventBusPolicySensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsCloudwatchEventBusPolicy>`.
  RefTo<AwsCloudwatchEventBusPolicy> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `event_bus_name` attribute.
  TfRef<String> get eventBusName =>
      TfRef.attribute<String>(this, 'event_bus_name');

  /// Reference to `policy` attribute.
  TfRef<String> get policy => TfRef.attribute<String>(this, 'policy');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
