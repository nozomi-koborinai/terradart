// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../amplify/aws_amplify_app.dart' show AwsAmplifyApp;

/// Sensitive field paths for `aws_amplify_backend_environment`.
const Set<String> _awsAmplifyBackendEnvironmentSensitive = <String>{};

/// Factory wrapper for `aws_amplify_backend_environment`.
final class AwsAmplifyBackendEnvironment extends Resource {
  AwsAmplifyBackendEnvironment(
    super.localName, {
    required RefTo<AwsAmplifyApp> appId,
    TfArg<String>? deploymentArtifacts,
    required TfArg<String> environmentName,
    TfArg<String>? region,
    TfArg<String>? stackName,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'app_id': appId.encodeAs('id'),
           'deployment_artifacts': ?deploymentArtifacts,
           'environment_name': environmentName,
           'region': ?region,
           'stack_name': ?stackName,
         },
       );

  static const String tfType = 'aws_amplify_backend_environment';

  @override
  Set<String> get sensitiveFields => _awsAmplifyBackendEnvironmentSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsAmplifyBackendEnvironment>`.
  RefTo<AwsAmplifyBackendEnvironment> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `app_id` attribute.
  TfRef<String> get appId => TfRef.attribute<String>(this, 'app_id');

  /// Reference to `deployment_artifacts` attribute.
  TfRef<String> get deploymentArtifacts =>
      TfRef.attribute<String>(this, 'deployment_artifacts');

  /// Reference to `environment_name` attribute.
  TfRef<String> get environmentName =>
      TfRef.attribute<String>(this, 'environment_name');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `stack_name` attribute.
  TfRef<String> get stackName => TfRef.attribute<String>(this, 'stack_name');
}
