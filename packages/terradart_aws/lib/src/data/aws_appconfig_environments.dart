// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../appconfig/aws_appconfig_application.dart'
    show AwsAppconfigApplication;

/// Sensitive field paths for `aws_appconfig_environments`.
const Set<String> _awsAppconfigEnvironmentsSensitive = <String>{};

/// Factory wrapper for `aws_appconfig_environments`.
final class DataAwsAppconfigEnvironments extends Data {
  DataAwsAppconfigEnvironments(
    super.localName, {
    required RefTo<AwsAppconfigApplication> applicationId,
    TfArg<String>? region,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'application_id': applicationId.encodeAs('id'),
           'region': ?region,
         },
       );

  static const String tfType = 'aws_appconfig_environments';

  @override
  Set<String> get sensitiveFields => _awsAppconfigEnvironmentsSensitive;

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `environment_ids` attribute.
  TfRef<List<String>> get environmentIds =>
      TfRef.attribute<List<String>>(this, 'environment_ids');

  /// Reference to `application_id` attribute.
  TfRef<String> get applicationId =>
      TfRef.attribute<String>(this, 'application_id');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
