// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../cloudwatch/aws_cloudwatch_event_bus.dart' show AwsCloudwatchEventBus;

/// Sensitive field paths for `aws_cloudwatch_event_buses`.
const Set<String> _awsCloudwatchEventBusesSensitive = <String>{};

/// Factory wrapper for `aws_cloudwatch_event_buses`.
final class DataAwsCloudwatchEventBuses extends Data {
  DataAwsCloudwatchEventBuses(
    super.localName, {
    RefTo<AwsCloudwatchEventBus>? namePrefix,
    TfArg<String>? region,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'name_prefix': ?namePrefix?.encodeAs('name'),
           'region': ?region,
         },
       );

  static const String tfType = 'aws_cloudwatch_event_buses';

  @override
  Set<String> get sensitiveFields => _awsCloudwatchEventBusesSensitive;

  /// Reference to `event_buses` attribute.
  TfRef<List<Map<String, Object?>>> get eventBuses =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'event_buses');

  /// Reference to `name_prefix` attribute.
  TfRef<String> get namePrefix => TfRef.attribute<String>(this, 'name_prefix');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
