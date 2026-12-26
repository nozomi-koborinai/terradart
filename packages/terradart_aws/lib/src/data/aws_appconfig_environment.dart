// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../appconfig/aws_appconfig_application.dart'
    show AwsAppconfigApplication;
import '../appconfig/aws_appconfig_environment.dart';

/// Sensitive field paths for `aws_appconfig_environment`.
const Set<String> _awsAppconfigEnvironmentSensitive = <String>{};

/// Factory wrapper for `aws_appconfig_environment`.
final class DataAwsAppconfigEnvironment extends Data {
  DataAwsAppconfigEnvironment(
    super.localName, {
    required RefTo<AwsAppconfigApplication> applicationId,
    required TfArg<String> environmentId,
    TfArg<String>? region,
    TfArg<Map<String, String>>? tags,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'application_id': applicationId.encodeAs('id'),
           'environment_id': environmentId,
           'region': ?region,
           'tags': ?tags,
         },
       );

  static const String tfType = 'aws_appconfig_environment';

  @override
  Set<String> get sensitiveFields => _awsAppconfigEnvironmentSensitive;

  /// A reference to the `aws_appconfig_environment` this data source reads, for
  /// arguments typed `RefTo<AwsAppconfigEnvironment>`.
  RefTo<AwsAppconfigEnvironment> get ref => refAs<AwsAppconfigEnvironment>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `monitor` attribute.
  TfRef<List<Map<String, Object?>>> get monitor =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'monitor');

  /// Reference to `state` attribute.
  TfRef<String> get state => TfRef.attribute<String>(this, 'state');

  /// Reference to `application_id` attribute.
  TfRef<String> get applicationId =>
      TfRef.attribute<String>(this, 'application_id');

  /// Reference to `environment_id` attribute.
  TfRef<String> get environmentId =>
      TfRef.attribute<String>(this, 'environment_id');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');
}
