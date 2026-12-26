// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../appconfig/aws_appconfig_application.dart'
    show AwsAppconfigApplication;
import '../appconfig/aws_appconfig_configuration_profile.dart'
    show AwsAppconfigConfigurationProfile;
import '../appconfig/aws_appconfig_deployment_strategy.dart'
    show AwsAppconfigDeploymentStrategy;
import '../appconfig/aws_appconfig_environment.dart'
    show AwsAppconfigEnvironment;
import '../kms/aws_kms_key.dart' show AwsKmsKey;

/// Sensitive field paths for `aws_appconfig_deployment`.
const Set<String> _awsAppconfigDeploymentSensitive = <String>{};

/// Factory wrapper for `aws_appconfig_deployment`.
final class AwsAppconfigDeployment extends Resource {
  AwsAppconfigDeployment(
    super.localName, {
    required RefTo<AwsAppconfigApplication> applicationId,
    required RefTo<AwsAppconfigConfigurationProfile> configurationProfileId,
    required TfArg<String> configurationVersion,
    required RefTo<AwsAppconfigDeploymentStrategy> deploymentStrategyId,
    TfArg<String>? description,
    required RefTo<AwsAppconfigEnvironment> environmentId,
    RefTo<AwsKmsKey>? kmsKeyIdentifier,
    TfArg<String>? region,
    TfArg<Map<String, String>>? tags,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'application_id': applicationId.encodeAs('id'),
           'configuration_profile_id': configurationProfileId.encodeAs(
             'configuration_profile_id',
           ),
           'configuration_version': configurationVersion,
           'deployment_strategy_id': deploymentStrategyId.encodeAs('id'),
           'description': ?description,
           'environment_id': environmentId.encodeAs('environment_id'),
           'kms_key_identifier': ?kmsKeyIdentifier?.encodeAs('arn'),
           'region': ?region,
           'tags': ?tags,
         },
       );

  static const String tfType = 'aws_appconfig_deployment';

  @override
  Set<String> get sensitiveFields => _awsAppconfigDeploymentSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsAppconfigDeployment>`.
  RefTo<AwsAppconfigDeployment> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `deployment_number` attribute.
  TfRef<num> get deploymentNumber =>
      TfRef.attribute<num>(this, 'deployment_number');

  /// Reference to `kms_key_arn` attribute.
  TfRef<String> get kmsKeyArn => TfRef.attribute<String>(this, 'kms_key_arn');

  /// Reference to `state` attribute.
  TfRef<String> get state => TfRef.attribute<String>(this, 'state');

  /// Reference to `application_id` attribute.
  TfRef<String> get applicationId =>
      TfRef.attribute<String>(this, 'application_id');

  /// Reference to `configuration_profile_id` attribute.
  TfRef<String> get configurationProfileId =>
      TfRef.attribute<String>(this, 'configuration_profile_id');

  /// Reference to `configuration_version` attribute.
  TfRef<String> get configurationVersion =>
      TfRef.attribute<String>(this, 'configuration_version');

  /// Reference to `deployment_strategy_id` attribute.
  TfRef<String> get deploymentStrategyId =>
      TfRef.attribute<String>(this, 'deployment_strategy_id');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `environment_id` attribute.
  TfRef<String> get environmentId =>
      TfRef.attribute<String>(this, 'environment_id');

  /// Reference to `kms_key_identifier` attribute.
  TfRef<String> get kmsKeyIdentifier =>
      TfRef.attribute<String>(this, 'kms_key_identifier');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');
}
