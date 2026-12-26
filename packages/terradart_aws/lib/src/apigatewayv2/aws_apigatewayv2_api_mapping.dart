// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../apigatewayv2/aws_apigatewayv2_api.dart' show AwsApigatewayv2Api;
import '../apigatewayv2/aws_apigatewayv2_domain_name.dart'
    show AwsApigatewayv2DomainName;
import '../apigatewayv2/aws_apigatewayv2_stage.dart' show AwsApigatewayv2Stage;

/// Sensitive field paths for `aws_apigatewayv2_api_mapping`.
const Set<String> _awsApigatewayv2ApiMappingSensitive = <String>{};

/// Factory wrapper for `aws_apigatewayv2_api_mapping`.
final class AwsApigatewayv2ApiMapping extends Resource {
  AwsApigatewayv2ApiMapping(
    super.localName, {
    required RefTo<AwsApigatewayv2Api> apiId,
    TfArg<String>? apiMappingKey,
    required RefTo<AwsApigatewayv2DomainName> domainName,
    TfArg<String>? region,
    required RefTo<AwsApigatewayv2Stage> stage,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'api_id': apiId.encodeAs('id'),
           'api_mapping_key': ?apiMappingKey,
           'domain_name': domainName.encodeAs('id'),
           'region': ?region,
           'stage': stage.encodeAs('id'),
         },
       );

  static const String tfType = 'aws_apigatewayv2_api_mapping';

  @override
  Set<String> get sensitiveFields => _awsApigatewayv2ApiMappingSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsApigatewayv2ApiMapping>`.
  RefTo<AwsApigatewayv2ApiMapping> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `api_id` attribute.
  TfRef<String> get apiId => TfRef.attribute<String>(this, 'api_id');

  /// Reference to `api_mapping_key` attribute.
  TfRef<String> get apiMappingKey =>
      TfRef.attribute<String>(this, 'api_mapping_key');

  /// Reference to `domain_name` attribute.
  TfRef<String> get domainName => TfRef.attribute<String>(this, 'domain_name');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `stage` attribute.
  TfRef<String> get stage => TfRef.attribute<String>(this, 'stage');
}
