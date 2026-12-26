// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../api_gateway/aws_api_gateway_domain_name.dart'
    show AwsApiGatewayDomainName;
import '../api_gateway/aws_api_gateway_rest_api.dart' show AwsApiGatewayRestApi;
import '../api_gateway/aws_api_gateway_stage.dart' show AwsApiGatewayStage;

/// Sensitive field paths for `aws_api_gateway_base_path_mapping`.
const Set<String> _awsApiGatewayBasePathMappingSensitive = <String>{};

/// Factory wrapper for `aws_api_gateway_base_path_mapping`.
final class AwsApiGatewayBasePathMapping extends Resource {
  AwsApiGatewayBasePathMapping(
    super.localName, {
    required RefTo<AwsApiGatewayRestApi> apiId,
    TfArg<String>? basePath,
    required RefTo<AwsApiGatewayDomainName> domainName,
    RefTo<AwsApiGatewayDomainName>? domainNameId,
    TfArg<String>? region,
    RefTo<AwsApiGatewayStage>? stageName,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'api_id': apiId.encodeAs('id'),
           'base_path': ?basePath,
           'domain_name': domainName.encodeAs('domain_name'),
           'domain_name_id': ?domainNameId?.encodeAs('domain_name_id'),
           'region': ?region,
           'stage_name': ?stageName?.encodeAs('stage_name'),
         },
       );

  static const String tfType = 'aws_api_gateway_base_path_mapping';

  @override
  Set<String> get sensitiveFields => _awsApiGatewayBasePathMappingSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsApiGatewayBasePathMapping>`.
  RefTo<AwsApiGatewayBasePathMapping> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `api_id` attribute.
  TfRef<String> get apiId => TfRef.attribute<String>(this, 'api_id');

  /// Reference to `base_path` attribute.
  TfRef<String> get basePath => TfRef.attribute<String>(this, 'base_path');

  /// Reference to `domain_name` attribute.
  TfRef<String> get domainName => TfRef.attribute<String>(this, 'domain_name');

  /// Reference to `domain_name_id` attribute.
  TfRef<String> get domainNameId =>
      TfRef.attribute<String>(this, 'domain_name_id');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `stage_name` attribute.
  TfRef<String> get stageName => TfRef.attribute<String>(this, 'stage_name');
}
