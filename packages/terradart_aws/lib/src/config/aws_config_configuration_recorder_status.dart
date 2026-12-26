// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../config/aws_config_configuration_recorder.dart'
    show AwsConfigConfigurationRecorder;

/// Sensitive field paths for `aws_config_configuration_recorder_status`.
const Set<String> _awsConfigConfigurationRecorderStatusSensitive = <String>{};

/// Factory wrapper for `aws_config_configuration_recorder_status`.
final class AwsConfigConfigurationRecorderStatus extends Resource {
  AwsConfigConfigurationRecorderStatus(
    super.localName, {
    required TfArg<bool> isEnabled,
    required RefTo<AwsConfigConfigurationRecorder> name,
    TfArg<String>? region,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'is_enabled': isEnabled,
           'name': name.encodeAs('name'),
           'region': ?region,
         },
       );

  static const String tfType = 'aws_config_configuration_recorder_status';

  @override
  Set<String> get sensitiveFields =>
      _awsConfigConfigurationRecorderStatusSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsConfigConfigurationRecorderStatus>`.
  RefTo<AwsConfigConfigurationRecorderStatus> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `is_enabled` attribute.
  TfRef<bool> get isEnabled => TfRef.attribute<bool>(this, 'is_enabled');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
