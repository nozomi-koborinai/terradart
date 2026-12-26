// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../api_gateway/aws_api_gateway_rest_api.dart' show AwsApiGatewayRestApi;

/// Sensitive field paths for `aws_api_gateway_authorizers`.
const Set<String> _awsApiGatewayAuthorizersSensitive = <String>{};

/// Factory wrapper for `aws_api_gateway_authorizers`.
final class DataAwsApiGatewayAuthorizers extends Data {
  DataAwsApiGatewayAuthorizers(
    super.localName, {
    TfArg<String>? region,
    required RefTo<AwsApiGatewayRestApi> restApiId,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {'region': ?region, 'rest_api_id': restApiId.encodeAs('id')},
       );

  static const String tfType = 'aws_api_gateway_authorizers';

  @override
  Set<String> get sensitiveFields => _awsApiGatewayAuthorizersSensitive;

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `ids` attribute.
  TfRef<List<String>> get ids => TfRef.attribute<List<String>>(this, 'ids');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `rest_api_id` attribute.
  TfRef<String> get restApiId => TfRef.attribute<String>(this, 'rest_api_id');
}
