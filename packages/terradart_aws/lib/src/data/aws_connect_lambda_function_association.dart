// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../connect/aws_connect_instance.dart' show AwsConnectInstance;
import '../connect/aws_connect_lambda_function_association.dart';
import '../lambda/aws_lambda_function.dart' show AwsLambdaFunction;

/// Sensitive field paths for `aws_connect_lambda_function_association`.
const Set<String> _awsConnectLambdaFunctionAssociationSensitive = <String>{};

/// Factory wrapper for `aws_connect_lambda_function_association`.
final class DataAwsConnectLambdaFunctionAssociation extends Data {
  DataAwsConnectLambdaFunctionAssociation(
    super.localName, {
    required RefTo<AwsLambdaFunction> functionArn,
    required RefTo<AwsConnectInstance> instanceId,
    TfArg<String>? region,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'function_arn': functionArn.encodeAs('arn'),
           'instance_id': instanceId.encodeAs('id'),
           'region': ?region,
         },
       );

  static const String tfType = 'aws_connect_lambda_function_association';

  @override
  Set<String> get sensitiveFields =>
      _awsConnectLambdaFunctionAssociationSensitive;

  /// A reference to the `aws_connect_lambda_function_association` this data source reads, for
  /// arguments typed `RefTo<AwsConnectLambdaFunctionAssociation>`.
  RefTo<AwsConnectLambdaFunctionAssociation> get ref =>
      refAs<AwsConnectLambdaFunctionAssociation>();

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `function_arn` attribute.
  TfRef<String> get functionArn =>
      TfRef.attribute<String>(this, 'function_arn');

  /// Reference to `instance_id` attribute.
  TfRef<String> get instanceId => TfRef.attribute<String>(this, 'instance_id');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
