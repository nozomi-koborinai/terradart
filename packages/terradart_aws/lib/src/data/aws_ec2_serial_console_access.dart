// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../ec2/aws_ec2_serial_console_access.dart';

/// Sensitive field paths for `aws_ec2_serial_console_access`.
const Set<String> _awsEc2SerialConsoleAccessSensitive = <String>{};

/// Factory wrapper for `aws_ec2_serial_console_access`.
final class DataAwsEc2SerialConsoleAccess extends Data {
  DataAwsEc2SerialConsoleAccess(
    super.localName, {
    TfArg<String>? region,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(terraformType: tfType, argMap: {'region': ?region});

  static const String tfType = 'aws_ec2_serial_console_access';

  @override
  Set<String> get sensitiveFields => _awsEc2SerialConsoleAccessSensitive;

  /// A reference to the `aws_ec2_serial_console_access` this data source reads, for
  /// arguments typed `RefTo<AwsEc2SerialConsoleAccess>`.
  RefTo<AwsEc2SerialConsoleAccess> get ref =>
      refAs<AwsEc2SerialConsoleAccess>();

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `enabled` attribute.
  TfRef<bool> get enabled => TfRef.attribute<bool>(this, 'enabled');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
