// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../apprunner/aws_apprunner_service.dart' show AwsApprunnerService;

/// Sensitive field paths for `aws_apprunner_deployment`.
const Set<String> _awsApprunnerDeploymentSensitive = <String>{};

/// Factory wrapper for `aws_apprunner_deployment`.
final class AwsApprunnerDeployment extends Resource {
  AwsApprunnerDeployment(
    super.localName, {
    TfArg<String>? region,
    required RefTo<AwsApprunnerService> serviceArn,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {'region': ?region, 'service_arn': serviceArn.encodeAs('arn')},
       );

  static const String tfType = 'aws_apprunner_deployment';

  @override
  Set<String> get sensitiveFields => _awsApprunnerDeploymentSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsApprunnerDeployment>`.
  RefTo<AwsApprunnerDeployment> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `operation_id` attribute.
  TfRef<String> get operationId =>
      TfRef.attribute<String>(this, 'operation_id');

  /// Reference to `status` attribute.
  TfRef<String> get status => TfRef.attribute<String>(this, 'status');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `service_arn` attribute.
  TfRef<String> get serviceArn => TfRef.attribute<String>(this, 'service_arn');
}
