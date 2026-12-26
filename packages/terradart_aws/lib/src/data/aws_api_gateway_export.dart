// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../api_gateway/aws_api_gateway_rest_api.dart' show AwsApiGatewayRestApi;
import '../api_gateway/aws_api_gateway_stage.dart' show AwsApiGatewayStage;

/// Sensitive field paths for `aws_api_gateway_export`.
const Set<String> _awsApiGatewayExportSensitive = <String>{};

/// Data Api Gateway Export enum for `accepts`.
extension type const DataApiGatewayExportAccepts._(TfArg<String> _)
    implements TfArg<String> {
  DataApiGatewayExportAccepts.variable(String name)
    : this._(TfArg.variable(name));
  DataApiGatewayExportAccepts.expression(String template)
    : this._(TfArg.expression(template));
  const DataApiGatewayExportAccepts.arg(TfArg<String> arg) : this._(arg);

  static const applicationJson = DataApiGatewayExportAccepts._(
    TfArgLiteral('application/json'),
  );
  static const applicationYaml = DataApiGatewayExportAccepts._(
    TfArgLiteral('application/yaml'),
  );

  static const List<DataApiGatewayExportAccepts> values = [
    applicationJson,
    applicationYaml,
  ];
}

/// Data Api Gateway Export enum for `export_type`.
extension type const DataApiGatewayExportType._(TfArg<String> _)
    implements TfArg<String> {
  DataApiGatewayExportType.variable(String name) : this._(TfArg.variable(name));
  DataApiGatewayExportType.expression(String template)
    : this._(TfArg.expression(template));
  const DataApiGatewayExportType.arg(TfArg<String> arg) : this._(arg);

  static const oas30 = DataApiGatewayExportType._(TfArgLiteral('oas30'));
  static const swagger = DataApiGatewayExportType._(TfArgLiteral('swagger'));

  static const List<DataApiGatewayExportType> values = [oas30, swagger];
}

/// Factory wrapper for `aws_api_gateway_export`.
final class DataAwsApiGatewayExport extends Data {
  DataAwsApiGatewayExport(
    super.localName, {
    DataApiGatewayExportAccepts? accepts,
    required DataApiGatewayExportType exportType,
    TfArg<Map<String, String>>? parameters,
    TfArg<String>? region,
    required RefTo<AwsApiGatewayRestApi> restApiId,
    required RefTo<AwsApiGatewayStage> stageName,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'accepts': ?accepts,
           'export_type': exportType,
           'parameters': ?parameters,
           'region': ?region,
           'rest_api_id': restApiId.encodeAs('id'),
           'stage_name': stageName.encodeAs('stage_name'),
         },
       );

  static const String tfType = 'aws_api_gateway_export';

  @override
  Set<String> get sensitiveFields => _awsApiGatewayExportSensitive;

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

  /// Reference to `accepts` attribute.
  TfRef<String> get accepts => TfRef.attribute<String>(this, 'accepts');

  /// Reference to `export_type` attribute.
  TfRef<String> get exportType => TfRef.attribute<String>(this, 'export_type');

  /// Reference to `parameters` attribute.
  TfRef<Map<String, String>> get parameters =>
      TfRef.attribute<Map<String, String>>(this, 'parameters');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `rest_api_id` attribute.
  TfRef<String> get restApiId => TfRef.attribute<String>(this, 'rest_api_id');

  /// Reference to `stage_name` attribute.
  TfRef<String> get stageName => TfRef.attribute<String>(this, 'stage_name');
}
