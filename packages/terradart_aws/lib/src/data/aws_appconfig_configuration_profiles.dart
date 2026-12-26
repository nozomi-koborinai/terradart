// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../appconfig/aws_appconfig_application.dart'
    show AwsAppconfigApplication;

/// Sensitive field paths for `aws_appconfig_configuration_profiles`.
const Set<String> _awsAppconfigConfigurationProfilesSensitive = <String>{};

/// Factory wrapper for `aws_appconfig_configuration_profiles`.
final class DataAwsAppconfigConfigurationProfiles extends Data {
  DataAwsAppconfigConfigurationProfiles(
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

  static const String tfType = 'aws_appconfig_configuration_profiles';

  @override
  Set<String> get sensitiveFields =>
      _awsAppconfigConfigurationProfilesSensitive;

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `configuration_profile_ids` attribute.
  TfRef<List<String>> get configurationProfileIds =>
      TfRef.attribute<List<String>>(this, 'configuration_profile_ids');

  /// Reference to `application_id` attribute.
  TfRef<String> get applicationId =>
      TfRef.attribute<String>(this, 'application_id');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
