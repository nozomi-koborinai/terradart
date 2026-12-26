// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../apigatewayv2/aws_apigatewayv2_api.dart' show AwsApigatewayv2Api;
import '../apigatewayv2/aws_apigatewayv2_stage.dart' show AwsApigatewayv2Stage;

/// Sensitive field paths for `aws_apigatewayv2_export`.
const Set<String> _awsApigatewayv2ExportSensitive = <String>{};

/// Data Apigatewayv2 Export enum for `export_version`.
extension type const DataApigatewayv2ExportVersion._(TfArg<String> _)
    implements TfArg<String> {
  DataApigatewayv2ExportVersion.variable(String name)
    : this._(TfArg.variable(name));
  DataApigatewayv2ExportVersion.expression(String template)
    : this._(TfArg.expression(template));
  const DataApigatewayv2ExportVersion.arg(TfArg<String> arg) : this._(arg);

  static const v1p0 = DataApigatewayv2ExportVersion._(TfArgLiteral('1.0'));

  static const List<DataApigatewayv2ExportVersion> values = [v1p0];
}

/// Data Apigatewayv2 Export Output enum for `output_type`.
extension type const DataApigatewayv2ExportOutputType._(TfArg<String> _)
    implements TfArg<String> {
  DataApigatewayv2ExportOutputType.variable(String name)
    : this._(TfArg.variable(name));
  DataApigatewayv2ExportOutputType.expression(String template)
    : this._(TfArg.expression(template));
  const DataApigatewayv2ExportOutputType.arg(TfArg<String> arg) : this._(arg);

  static const json = DataApigatewayv2ExportOutputType._(TfArgLiteral('JSON'));
  static const yaml = DataApigatewayv2ExportOutputType._(TfArgLiteral('YAML'));

  static const List<DataApigatewayv2ExportOutputType> values = [json, yaml];
}

/// Data Apigatewayv2 Export enum for `specification`.
extension type const DataApigatewayv2ExportSpecification._(TfArg<String> _)
    implements TfArg<String> {
  DataApigatewayv2ExportSpecification.variable(String name)
    : this._(TfArg.variable(name));
  DataApigatewayv2ExportSpecification.expression(String template)
    : this._(TfArg.expression(template));
  const DataApigatewayv2ExportSpecification.arg(TfArg<String> arg)
    : this._(arg);

  static const oas30 = DataApigatewayv2ExportSpecification._(
    TfArgLiteral('OAS30'),
  );

  static const List<DataApigatewayv2ExportSpecification> values = [oas30];
}

/// Factory wrapper for `aws_apigatewayv2_export`.
final class DataAwsApigatewayv2Export extends Data {
  DataAwsApigatewayv2Export(
    super.localName, {
    required RefTo<AwsApigatewayv2Api> apiId,
    DataApigatewayv2ExportVersion? exportVersion,
    TfArg<bool>? includeExtensions,
    required DataApigatewayv2ExportOutputType outputType,
    TfArg<String>? region,
    required DataApigatewayv2ExportSpecification specification,
    RefTo<AwsApigatewayv2Stage>? stageName,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'api_id': apiId.encodeAs('id'),
           'export_version': ?exportVersion,
           'include_extensions': ?includeExtensions,
           'output_type': outputType,
           'region': ?region,
           'specification': specification,
           'stage_name': ?stageName?.encodeAs('name'),
         },
       );

  static const String tfType = 'aws_apigatewayv2_export';

  @override
  Set<String> get sensitiveFields => _awsApigatewayv2ExportSensitive;

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `body` attribute.
  TfRef<String> get body => TfRef.attribute<String>(this, 'body');

  /// Reference to `api_id` attribute.
  TfRef<String> get apiId => TfRef.attribute<String>(this, 'api_id');

  /// Reference to `export_version` attribute.
  TfRef<String> get exportVersion =>
      TfRef.attribute<String>(this, 'export_version');

  /// Reference to `include_extensions` attribute.
  TfRef<bool> get includeExtensions =>
      TfRef.attribute<bool>(this, 'include_extensions');

  /// Reference to `output_type` attribute.
  TfRef<String> get outputType => TfRef.attribute<String>(this, 'output_type');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `specification` attribute.
  TfRef<String> get specification =>
      TfRef.attribute<String>(this, 'specification');

  /// Reference to `stage_name` attribute.
  TfRef<String> get stageName => TfRef.attribute<String>(this, 'stage_name');
}
