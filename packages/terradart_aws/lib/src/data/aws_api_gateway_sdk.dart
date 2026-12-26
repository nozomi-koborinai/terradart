// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../api_gateway/aws_api_gateway_rest_api.dart' show AwsApiGatewayRestApi;
import '../api_gateway/aws_api_gateway_stage.dart' show AwsApiGatewayStage;

/// Sensitive field paths for `aws_api_gateway_sdk`.
const Set<String> _awsApiGatewaySdkSensitive = <String>{};

/// Data Api Gateway Sdk enum for `sdk_type`.
extension type const DataApiGatewaySdkType._(TfArg<String> _)
    implements TfArg<String> {
  DataApiGatewaySdkType.variable(String name) : this._(TfArg.variable(name));
  DataApiGatewaySdkType.expression(String template)
    : this._(TfArg.expression(template));
  const DataApiGatewaySdkType.arg(TfArg<String> arg) : this._(arg);

  static const java = DataApiGatewaySdkType._(TfArgLiteral('java'));
  static const javascript = DataApiGatewaySdkType._(TfArgLiteral('javascript'));
  static const android = DataApiGatewaySdkType._(TfArgLiteral('android'));
  static const objectivec = DataApiGatewaySdkType._(TfArgLiteral('objectivec'));
  static const swift = DataApiGatewaySdkType._(TfArgLiteral('swift'));
  static const ruby = DataApiGatewaySdkType._(TfArgLiteral('ruby'));

  static const List<DataApiGatewaySdkType> values = [
    java,
    javascript,
    android,
    objectivec,
    swift,
    ruby,
  ];
}

/// Factory wrapper for `aws_api_gateway_sdk`.
final class DataAwsApiGatewaySdk extends Data {
  DataAwsApiGatewaySdk(
    super.localName, {
    TfArg<Map<String, String>>? parameters,
    TfArg<String>? region,
    required RefTo<AwsApiGatewayRestApi> restApiId,
    required DataApiGatewaySdkType sdkType,
    required RefTo<AwsApiGatewayStage> stageName,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'parameters': ?parameters,
           'region': ?region,
           'rest_api_id': restApiId.encodeAs('id'),
           'sdk_type': sdkType,
           'stage_name': stageName.encodeAs('stage_name'),
         },
       );

  static const String tfType = 'aws_api_gateway_sdk';

  @override
  Set<String> get sensitiveFields => _awsApiGatewaySdkSensitive;

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `body` attribute.
  TfRef<String> get body => TfRef.attribute<String>(this, 'body');

  /// Reference to `content_disposition` attribute.
  TfRef<String> get contentDisposition =>
      TfRef.attribute<String>(this, 'content_disposition');

  /// Reference to `content_type` attribute.
  TfRef<String> get contentType =>
      TfRef.attribute<String>(this, 'content_type');

  /// Reference to `parameters` attribute.
  TfRef<Map<String, String>> get parameters =>
      TfRef.attribute<Map<String, String>>(this, 'parameters');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `rest_api_id` attribute.
  TfRef<String> get restApiId => TfRef.attribute<String>(this, 'rest_api_id');

  /// Reference to `sdk_type` attribute.
  TfRef<String> get sdkType => TfRef.attribute<String>(this, 'sdk_type');

  /// Reference to `stage_name` attribute.
  TfRef<String> get stageName => TfRef.attribute<String>(this, 'stage_name');
}
