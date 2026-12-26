// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../apigatewayv2/aws_apigatewayv2_api.dart' show AwsApigatewayv2Api;

/// Sensitive field paths for `aws_apigatewayv2_model`.
const Set<String> _awsApigatewayv2ModelSensitive = <String>{};

/// Factory wrapper for `aws_apigatewayv2_model`.
final class AwsApigatewayv2Model extends Resource {
  AwsApigatewayv2Model(
    super.localName, {
    required RefTo<AwsApigatewayv2Api> apiId,
    required TfArg<String> contentType,
    TfArg<String>? description,
    required TfArg<String> name,
    TfArg<String>? region,
    required TfArg<String> schema,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'api_id': apiId.encodeAs('id'),
           'content_type': contentType,
           'description': ?description,
           'name': name,
           'region': ?region,
           'schema': schema,
         },
       );

  static const String tfType = 'aws_apigatewayv2_model';

  @override
  Set<String> get sensitiveFields => _awsApigatewayv2ModelSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsApigatewayv2Model>`.
  RefTo<AwsApigatewayv2Model> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `api_id` attribute.
  TfRef<String> get apiId => TfRef.attribute<String>(this, 'api_id');

  /// Reference to `content_type` attribute.
  TfRef<String> get contentType =>
      TfRef.attribute<String>(this, 'content_type');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `schema` attribute.
  TfRef<String> get schema => TfRef.attribute<String>(this, 'schema');
}
