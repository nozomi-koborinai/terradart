// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../api_gateway/aws_api_gateway_rest_api.dart' show AwsApiGatewayRestApi;

/// Sensitive field paths for `aws_api_gateway_model`.
const Set<String> _awsApiGatewayModelSensitive = <String>{};

/// Factory wrapper for `aws_api_gateway_model`.
final class AwsApiGatewayModel extends Resource {
  AwsApiGatewayModel(
    super.localName, {
    required TfArg<String> contentType,
    TfArg<String>? description,
    required TfArg<String> name,
    TfArg<String>? region,
    required RefTo<AwsApiGatewayRestApi> restApiId,
    TfArg<String>? schema,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'content_type': contentType,
           'description': ?description,
           'name': name,
           'region': ?region,
           'rest_api_id': restApiId.encodeAs('id'),
           'schema': ?schema,
         },
       );

  static const String tfType = 'aws_api_gateway_model';

  @override
  Set<String> get sensitiveFields => _awsApiGatewayModelSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsApiGatewayModel>`.
  RefTo<AwsApiGatewayModel> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `content_type` attribute.
  TfRef<String> get contentType =>
      TfRef.attribute<String>(this, 'content_type');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `rest_api_id` attribute.
  TfRef<String> get restApiId => TfRef.attribute<String>(this, 'rest_api_id');

  /// Reference to `schema` attribute.
  TfRef<String> get schema => TfRef.attribute<String>(this, 'schema');
}
