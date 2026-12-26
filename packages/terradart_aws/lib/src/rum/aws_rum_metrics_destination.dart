// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../iam/aws_iam_role.dart' show AwsIamRole;
import '../rum/aws_rum_app_monitor.dart' show AwsRumAppMonitor;

/// Sensitive field paths for `aws_rum_metrics_destination`.
const Set<String> _awsRumMetricsDestinationSensitive = <String>{};

/// Rum Metrics enum for `destination`.
extension type const RumMetricsDestination._(TfArg<String> _)
    implements TfArg<String> {
  RumMetricsDestination.variable(String name) : this._(TfArg.variable(name));
  RumMetricsDestination.expression(String template)
    : this._(TfArg.expression(template));
  const RumMetricsDestination.arg(TfArg<String> arg) : this._(arg);

  static const cloudwatch = RumMetricsDestination._(TfArgLiteral('CloudWatch'));
  static const evidently = RumMetricsDestination._(TfArgLiteral('Evidently'));

  static const List<RumMetricsDestination> values = [cloudwatch, evidently];
}

/// Factory wrapper for `aws_rum_metrics_destination`.
final class AwsRumMetricsDestination extends Resource {
  AwsRumMetricsDestination(
    super.localName, {
    required RefTo<AwsRumAppMonitor> appMonitorName,
    required RumMetricsDestination destination,
    TfArg<String>? destinationArn,
    RefTo<AwsIamRole>? iamRoleArn,
    TfArg<String>? region,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'app_monitor_name': appMonitorName.encodeAs('name'),
           'destination': destination,
           'destination_arn': ?destinationArn,
           'iam_role_arn': ?iamRoleArn?.encodeAs('arn'),
           'region': ?region,
         },
       );

  static const String tfType = 'aws_rum_metrics_destination';

  @override
  Set<String> get sensitiveFields => _awsRumMetricsDestinationSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsRumMetricsDestination>`.
  RefTo<AwsRumMetricsDestination> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `app_monitor_name` attribute.
  TfRef<String> get appMonitorName =>
      TfRef.attribute<String>(this, 'app_monitor_name');

  /// Reference to `destination` attribute.
  TfRef<String> get destination => TfRef.attribute<String>(this, 'destination');

  /// Reference to `destination_arn` attribute.
  TfRef<String> get destinationArn =>
      TfRef.attribute<String>(this, 'destination_arn');

  /// Reference to `iam_role_arn` attribute.
  TfRef<String> get iamRoleArn => TfRef.attribute<String>(this, 'iam_role_arn');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
