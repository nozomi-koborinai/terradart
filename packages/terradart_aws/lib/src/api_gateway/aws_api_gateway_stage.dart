// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../api_gateway/aws_api_gateway_client_certificate.dart'
    show AwsApiGatewayClientCertificate;
import '../api_gateway/aws_api_gateway_deployment.dart'
    show AwsApiGatewayDeployment;
import '../api_gateway/aws_api_gateway_documentation_version.dart'
    show AwsApiGatewayDocumentationVersion;
import '../api_gateway/aws_api_gateway_rest_api.dart' show AwsApiGatewayRestApi;

/// Sensitive field paths for `aws_api_gateway_stage`.
const Set<String> _awsApiGatewayStageSensitive = <String>{};

/// Api Gateway Stage Cache Cluster enum for `cache_cluster_size`.
extension type const ApiGatewayStageCacheClusterSize._(TfArg<String> _)
    implements TfArg<String> {
  ApiGatewayStageCacheClusterSize.variable(String name)
    : this._(TfArg.variable(name));
  ApiGatewayStageCacheClusterSize.expression(String template)
    : this._(TfArg.expression(template));
  const ApiGatewayStageCacheClusterSize.arg(TfArg<String> arg) : this._(arg);

  static const v0p5 = ApiGatewayStageCacheClusterSize._(TfArgLiteral('0.5'));
  static const v1p6 = ApiGatewayStageCacheClusterSize._(TfArgLiteral('1.6'));
  static const v6p1 = ApiGatewayStageCacheClusterSize._(TfArgLiteral('6.1'));
  static const v13p5 = ApiGatewayStageCacheClusterSize._(TfArgLiteral('13.5'));
  static const v28p4 = ApiGatewayStageCacheClusterSize._(TfArgLiteral('28.4'));
  static const v58p2 = ApiGatewayStageCacheClusterSize._(TfArgLiteral('58.2'));
  static const v118 = ApiGatewayStageCacheClusterSize._(TfArgLiteral('118'));
  static const v237 = ApiGatewayStageCacheClusterSize._(TfArgLiteral('237'));

  static const List<ApiGatewayStageCacheClusterSize> values = [
    v0p5,
    v1p6,
    v6p1,
    v13p5,
    v28p4,
    v58p2,
    v118,
    v237,
  ];
}

/// Typed helper for the `access_log_settings` block of
/// `aws_api_gateway_stage` (derived from provider schema).
@immutable
final class ApiGatewayStageAccessLogSettings {
  const ApiGatewayStageAccessLogSettings({
    required this.destinationArn,
    required this.format,
  });

  final TfArg<String> destinationArn;

  final TfArg<String> format;

  @internal
  Map<String, Object?> encode() => {
    'destination_arn': destinationArn.toTfJson(),
    'format': format.toTfJson(),
  };
}

/// Typed helper for the `canary_settings` block of
/// `aws_api_gateway_stage` (derived from provider schema).
@immutable
final class ApiGatewayStageCanarySettings {
  const ApiGatewayStageCanarySettings({
    required this.deploymentId,
    this.percentTraffic,
    this.stageVariableOverrides,
    this.useStageCache,
  });

  final RefTo<AwsApiGatewayDeployment> deploymentId;

  final TfArg<num>? percentTraffic;

  final TfArg<Map<String, String>>? stageVariableOverrides;

  final TfArg<bool>? useStageCache;

  @internal
  Map<String, Object?> encode() => {
    'deployment_id': deploymentId.encodeAs('id').toTfJson(),
    'percent_traffic': ?percentTraffic?.toTfJson(),
    'stage_variable_overrides': ?stageVariableOverrides?.toTfJson(),
    'use_stage_cache': ?useStageCache?.toTfJson(),
  };
}

/// Factory wrapper for `aws_api_gateway_stage`.
final class AwsApiGatewayStage extends Resource {
  AwsApiGatewayStage(
    super.localName, {
    TfArg<bool>? cacheClusterEnabled,
    ApiGatewayStageCacheClusterSize? cacheClusterSize,
    RefTo<AwsApiGatewayClientCertificate>? clientCertificateId,
    required RefTo<AwsApiGatewayDeployment> deploymentId,
    TfArg<String>? description,
    RefTo<AwsApiGatewayDocumentationVersion>? documentationVersion,
    TfArg<String>? region,
    required RefTo<AwsApiGatewayRestApi> restApiId,
    required TfArg<String> stageName,
    TfArg<Map<String, String>>? tags,
    TfArg<Map<String, String>>? variables,
    TfArg<bool>? xrayTracingEnabled,
    ApiGatewayStageAccessLogSettings? accessLogSettings,
    ApiGatewayStageCanarySettings? canarySettings,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'cache_cluster_enabled': ?cacheClusterEnabled,
           'cache_cluster_size': ?cacheClusterSize,
           'client_certificate_id': ?clientCertificateId?.encodeAs('id'),
           'deployment_id': deploymentId.encodeAs('id'),
           'description': ?description,
           'documentation_version': ?documentationVersion?.encodeAs('version'),
           'region': ?region,
           'rest_api_id': restApiId.encodeAs('id'),
           'stage_name': stageName,
           'tags': ?tags,
           'variables': ?variables,
           'xray_tracing_enabled': ?xrayTracingEnabled,
           if (accessLogSettings != null)
             'access_log_settings': TfArg.literal(accessLogSettings.encode()),
           if (canarySettings != null)
             'canary_settings': TfArg.literal(canarySettings.encode()),
         },
       );

  static const String tfType = 'aws_api_gateway_stage';

  @override
  Set<String> get sensitiveFields => _awsApiGatewayStageSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsApiGatewayStage>`.
  RefTo<AwsApiGatewayStage> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `execution_arn` attribute.
  TfRef<String> get executionArn =>
      TfRef.attribute<String>(this, 'execution_arn');

  /// Reference to `invoke_url` attribute.
  TfRef<String> get invokeUrl => TfRef.attribute<String>(this, 'invoke_url');

  /// Reference to `web_acl_arn` attribute.
  TfRef<String> get webAclArn => TfRef.attribute<String>(this, 'web_acl_arn');

  /// Reference to `cache_cluster_enabled` attribute.
  TfRef<bool> get cacheClusterEnabled =>
      TfRef.attribute<bool>(this, 'cache_cluster_enabled');

  /// Reference to `cache_cluster_size` attribute.
  TfRef<String> get cacheClusterSize =>
      TfRef.attribute<String>(this, 'cache_cluster_size');

  /// Reference to `client_certificate_id` attribute.
  TfRef<String> get clientCertificateId =>
      TfRef.attribute<String>(this, 'client_certificate_id');

  /// Reference to `deployment_id` attribute.
  TfRef<String> get deploymentId =>
      TfRef.attribute<String>(this, 'deployment_id');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `documentation_version` attribute.
  TfRef<String> get documentationVersion =>
      TfRef.attribute<String>(this, 'documentation_version');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `rest_api_id` attribute.
  TfRef<String> get restApiId => TfRef.attribute<String>(this, 'rest_api_id');

  /// Reference to `stage_name` attribute.
  TfRef<String> get stageName => TfRef.attribute<String>(this, 'stage_name');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');

  /// Reference to `variables` attribute.
  TfRef<Map<String, String>> get variables =>
      TfRef.attribute<Map<String, String>>(this, 'variables');

  /// Reference to `xray_tracing_enabled` attribute.
  TfRef<bool> get xrayTracingEnabled =>
      TfRef.attribute<bool>(this, 'xray_tracing_enabled');
}
