// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../api_gateway/aws_api_gateway_rest_api.dart' show AwsApiGatewayRestApi;
import '../api_gateway/aws_api_gateway_stage.dart' show AwsApiGatewayStage;
import '../bedrockagentcore/aws_bedrockagentcore_agent_runtime.dart'
    show AwsBedrockagentcoreAgentRuntime;
import '../bedrockagentcore/aws_bedrockagentcore_api_key_credential_provider.dart'
    show AwsBedrockagentcoreApiKeyCredentialProvider;
import '../bedrockagentcore/aws_bedrockagentcore_gateway.dart'
    show AwsBedrockagentcoreGateway;
import '../bedrockagentcore/aws_bedrockagentcore_oauth2_credential_provider.dart'
    show AwsBedrockagentcoreOauth2CredentialProvider;
import '../ec2/aws_security_group.dart' show AwsSecurityGroup;
import '../ec2/aws_subnet.dart' show AwsSubnet;
import '../ec2/aws_vpc.dart' show AwsVpc;
import '../lambda/aws_lambda_function.dart' show AwsLambdaFunction;
import '../vpclattice/aws_vpclattice_resource_configuration.dart'
    show AwsVpclatticeResourceConfiguration;

/// Sensitive field paths for `aws_bedrockagentcore_gateway_target`.
const Set<String> _awsBedrockagentcoreGatewayTargetSensitive = <String>{};

/// Typed helper for the `credential_provider_configuration` block of
/// `aws_bedrockagentcore_gateway_target` (derived from provider schema).
@immutable
final class BedrockagentcoreGatewayTargetCredentialProviderConfiguration {
  const BedrockagentcoreGatewayTargetCredentialProviderConfiguration({
    this.apiKey,
    this.callerIamCredentials,
    this.gatewayIamRole,
    this.jwtPassthrough,
    this.oauth,
  });

  final List<BedrockagentcoreGatewayTargetApiKey>? apiKey;

  final List<BedrockagentcoreGatewayTargetCallerIamCredentials>?
  callerIamCredentials;

  final List<BedrockagentcoreGatewayTargetGatewayIamRole>? gatewayIamRole;

  final List<BedrockagentcoreGatewayTargetJwtPassthrough>? jwtPassthrough;

  final List<BedrockagentcoreGatewayTargetOauth>? oauth;

  @internal
  Map<String, Object?> encode() => {
    if (apiKey != null) 'api_key': [for (final e in apiKey!) e.encode()],
    if (callerIamCredentials != null)
      'caller_iam_credentials': [
        for (final e in callerIamCredentials!) e.encode(),
      ],
    if (gatewayIamRole != null)
      'gateway_iam_role': [for (final e in gatewayIamRole!) e.encode()],
    if (jwtPassthrough != null)
      'jwt_passthrough': [for (final e in jwtPassthrough!) e.encode()],
    if (oauth != null) 'oauth': [for (final e in oauth!) e.encode()],
  };
}

/// Typed helper for the `credential_provider_configuration.api_key` block of
/// `aws_bedrockagentcore_gateway_target` (derived from provider schema).
@immutable
final class BedrockagentcoreGatewayTargetApiKey {
  const BedrockagentcoreGatewayTargetApiKey({
    this.credentialLocation,
    this.credentialParameterName,
    this.credentialPrefix,
    required this.providerArn,
  });

  final BedrockagentcoreGatewayTargetCredentialLocation? credentialLocation;

  final TfArg<String>? credentialParameterName;

  final TfArg<String>? credentialPrefix;

  final RefTo<AwsBedrockagentcoreApiKeyCredentialProvider> providerArn;

  @internal
  Map<String, Object?> encode() => {
    'credential_location': ?credentialLocation?.toTfJson(),
    'credential_parameter_name': ?credentialParameterName?.toTfJson(),
    'credential_prefix': ?credentialPrefix?.toTfJson(),
    'provider_arn': providerArn.encodeAs('credential_provider_arn').toTfJson(),
  };
}

/// `credential_location` — derived from the provider schema description.
extension type const BedrockagentcoreGatewayTargetCredentialLocation._(
  TfArg<String> _
)
    implements TfArg<String> {
  BedrockagentcoreGatewayTargetCredentialLocation.variable(String name)
    : this._(TfArg.variable(name));
  BedrockagentcoreGatewayTargetCredentialLocation.expression(String template)
    : this._(TfArg.expression(template));
  const BedrockagentcoreGatewayTargetCredentialLocation.arg(TfArg<String> arg)
    : this._(arg);

  static const header = BedrockagentcoreGatewayTargetCredentialLocation._(
    TfArgLiteral('HEADER'),
  );
  static const queryParameter =
      BedrockagentcoreGatewayTargetCredentialLocation._(
        TfArgLiteral('QUERY_PARAMETER'),
      );

  static const List<BedrockagentcoreGatewayTargetCredentialLocation> values = [
    header,
    queryParameter,
  ];
}

/// Typed helper for the `credential_provider_configuration.caller_iam_credentials` block of
/// `aws_bedrockagentcore_gateway_target` (derived from provider schema).
@immutable
final class BedrockagentcoreGatewayTargetCallerIamCredentials {
  const BedrockagentcoreGatewayTargetCallerIamCredentials({
    this.region,
    required this.service,
  });

  final TfArg<String>? region;

  final TfArg<String> service;

  @internal
  Map<String, Object?> encode() => {
    'region': ?region?.toTfJson(),
    'service': service.toTfJson(),
  };
}

/// Typed helper for the `credential_provider_configuration.gateway_iam_role` block of
/// `aws_bedrockagentcore_gateway_target` (derived from provider schema).
@immutable
final class BedrockagentcoreGatewayTargetGatewayIamRole {
  const BedrockagentcoreGatewayTargetGatewayIamRole({
    this.region,
    this.service,
  });

  final TfArg<String>? region;

  final TfArg<String>? service;

  @internal
  Map<String, Object?> encode() => {
    'region': ?region?.toTfJson(),
    'service': ?service?.toTfJson(),
  };
}

/// Typed helper for the `credential_provider_configuration.jwt_passthrough` block of
/// `aws_bedrockagentcore_gateway_target` (derived from provider schema).
@immutable
final class BedrockagentcoreGatewayTargetJwtPassthrough {
  const BedrockagentcoreGatewayTargetJwtPassthrough();

  @internal
  Map<String, Object?> encode() => {};
}

/// Typed helper for the `credential_provider_configuration.oauth` block of
/// `aws_bedrockagentcore_gateway_target` (derived from provider schema).
@immutable
final class BedrockagentcoreGatewayTargetOauth {
  const BedrockagentcoreGatewayTargetOauth({
    this.customParameters,
    this.defaultReturnUrl,
    this.grantType,
    required this.providerArn,
    required this.scopes,
  });

  final TfArg<Map<String, String>>? customParameters;

  final TfArg<String>? defaultReturnUrl;

  final BedrockagentcoreGatewayTargetGrantType? grantType;

  final RefTo<AwsBedrockagentcoreOauth2CredentialProvider> providerArn;

  final TfArg<List<String>> scopes;

  @internal
  Map<String, Object?> encode() => {
    'custom_parameters': ?customParameters?.toTfJson(),
    'default_return_url': ?defaultReturnUrl?.toTfJson(),
    'grant_type': ?grantType?.toTfJson(),
    'provider_arn': providerArn.encodeAs('credential_provider_arn').toTfJson(),
    'scopes': scopes.toTfJson(),
  };
}

/// `grant_type` — derived from the provider schema description.
extension type const BedrockagentcoreGatewayTargetGrantType._(TfArg<String> _)
    implements TfArg<String> {
  BedrockagentcoreGatewayTargetGrantType.variable(String name)
    : this._(TfArg.variable(name));
  BedrockagentcoreGatewayTargetGrantType.expression(String template)
    : this._(TfArg.expression(template));
  const BedrockagentcoreGatewayTargetGrantType.arg(TfArg<String> arg)
    : this._(arg);

  static const clientCredentials = BedrockagentcoreGatewayTargetGrantType._(
    TfArgLiteral('CLIENT_CREDENTIALS'),
  );
  static const authorizationCode = BedrockagentcoreGatewayTargetGrantType._(
    TfArgLiteral('AUTHORIZATION_CODE'),
  );
  static const tokenExchange = BedrockagentcoreGatewayTargetGrantType._(
    TfArgLiteral('TOKEN_EXCHANGE'),
  );

  static const List<BedrockagentcoreGatewayTargetGrantType> values = [
    clientCredentials,
    authorizationCode,
    tokenExchange,
  ];
}

/// Typed helper for the `metadata_configuration` block of
/// `aws_bedrockagentcore_gateway_target` (derived from provider schema).
@immutable
final class BedrockagentcoreGatewayTargetMetadataConfiguration {
  const BedrockagentcoreGatewayTargetMetadataConfiguration({
    this.allowedQueryParameters,
    this.allowedRequestHeaders,
    this.allowedResponseHeaders,
  });

  final TfArg<List<String>>? allowedQueryParameters;

  final TfArg<List<String>>? allowedRequestHeaders;

  final TfArg<List<String>>? allowedResponseHeaders;

  @internal
  Map<String, Object?> encode() => {
    'allowed_query_parameters': ?allowedQueryParameters?.toTfJson(),
    'allowed_request_headers': ?allowedRequestHeaders?.toTfJson(),
    'allowed_response_headers': ?allowedResponseHeaders?.toTfJson(),
  };
}

/// Typed helper for the `private_endpoint` block of
/// `aws_bedrockagentcore_gateway_target` (derived from provider schema).
@immutable
final class BedrockagentcoreGatewayTargetPrivateEndpoint {
  const BedrockagentcoreGatewayTargetPrivateEndpoint({
    this.managedVpcResource,
    this.selfManagedLatticeResource,
  });

  final List<BedrockagentcoreGatewayTargetManagedVpcResource>?
  managedVpcResource;

  final List<BedrockagentcoreGatewayTargetSelfManagedLatticeResource>?
  selfManagedLatticeResource;

  @internal
  Map<String, Object?> encode() => {
    if (managedVpcResource != null)
      'managed_vpc_resource': [for (final e in managedVpcResource!) e.encode()],
    if (selfManagedLatticeResource != null)
      'self_managed_lattice_resource': [
        for (final e in selfManagedLatticeResource!) e.encode(),
      ],
  };
}

/// Typed helper for the `private_endpoint.managed_vpc_resource` block of
/// `aws_bedrockagentcore_gateway_target` (derived from provider schema).
@immutable
final class BedrockagentcoreGatewayTargetManagedVpcResource {
  const BedrockagentcoreGatewayTargetManagedVpcResource({
    required this.endpointIpAddressType,
    this.routingDomain,
    this.securityGroupIds,
    required this.subnetIds,
    this.tags,
    required this.vpcIdentifier,
  });

  final BedrockagentcoreGatewayTargetEndpointIpAddressType
  endpointIpAddressType;

  final TfArg<String>? routingDomain;

  final List<RefTo<AwsSecurityGroup>>? securityGroupIds;

  final List<RefTo<AwsSubnet>> subnetIds;

  final TfArg<Map<String, String>>? tags;

  final RefTo<AwsVpc> vpcIdentifier;

  @internal
  Map<String, Object?> encode() => {
    'endpoint_ip_address_type': endpointIpAddressType.toTfJson(),
    'routing_domain': ?routingDomain?.toTfJson(),
    'security_group_ids': ?securityGroupIds?.encodeAs('id').toTfJson(),
    'subnet_ids': subnetIds.encodeAs('id').toTfJson(),
    'tags': ?tags?.toTfJson(),
    'vpc_identifier': vpcIdentifier.encodeAs('id').toTfJson(),
  };
}

/// `endpoint_ip_address_type` — derived from the provider schema description.
extension type const BedrockagentcoreGatewayTargetEndpointIpAddressType._(
  TfArg<String> _
)
    implements TfArg<String> {
  BedrockagentcoreGatewayTargetEndpointIpAddressType.variable(String name)
    : this._(TfArg.variable(name));
  BedrockagentcoreGatewayTargetEndpointIpAddressType.expression(String template)
    : this._(TfArg.expression(template));
  const BedrockagentcoreGatewayTargetEndpointIpAddressType.arg(
    TfArg<String> arg,
  ) : this._(arg);

  static const ipv4 = BedrockagentcoreGatewayTargetEndpointIpAddressType._(
    TfArgLiteral('IPV4'),
  );
  static const ipv6 = BedrockagentcoreGatewayTargetEndpointIpAddressType._(
    TfArgLiteral('IPV6'),
  );

  static const List<BedrockagentcoreGatewayTargetEndpointIpAddressType> values =
      [ipv4, ipv6];
}

/// Typed helper for the `private_endpoint.self_managed_lattice_resource` block of
/// `aws_bedrockagentcore_gateway_target` (derived from provider schema).
@immutable
final class BedrockagentcoreGatewayTargetSelfManagedLatticeResource {
  const BedrockagentcoreGatewayTargetSelfManagedLatticeResource({
    this.resourceConfigurationIdentifier,
  });

  final RefTo<AwsVpclatticeResourceConfiguration>?
  resourceConfigurationIdentifier;

  @internal
  Map<String, Object?> encode() => {
    'resource_configuration_identifier': ?resourceConfigurationIdentifier
        ?.encodeAs('arn')
        .toTfJson(),
  };
}

/// Typed helper for the `target_configuration` block of
/// `aws_bedrockagentcore_gateway_target` (derived from provider schema).
@immutable
final class BedrockagentcoreGatewayTargetConfiguration {
  const BedrockagentcoreGatewayTargetConfiguration({
    this.http,
    this.inference,
    this.mcp,
  });

  final List<BedrockagentcoreGatewayTargetHttp>? http;

  final List<BedrockagentcoreGatewayTargetInference>? inference;

  final List<BedrockagentcoreGatewayTargetMcp>? mcp;

  @internal
  Map<String, Object?> encode() => {
    if (http != null) 'http': [for (final e in http!) e.encode()],
    if (inference != null)
      'inference': [for (final e in inference!) e.encode()],
    if (mcp != null) 'mcp': [for (final e in mcp!) e.encode()],
  };
}

/// Typed helper for the `target_configuration.http` block of
/// `aws_bedrockagentcore_gateway_target` (derived from provider schema).
@immutable
final class BedrockagentcoreGatewayTargetHttp {
  const BedrockagentcoreGatewayTargetHttp({
    this.agentcoreRuntime,
    this.passthrough,
  });

  final List<BedrockagentcoreGatewayTargetAgentcoreRuntime>? agentcoreRuntime;

  final List<BedrockagentcoreGatewayTargetPassthrough>? passthrough;

  @internal
  Map<String, Object?> encode() => {
    if (agentcoreRuntime != null)
      'agentcore_runtime': [for (final e in agentcoreRuntime!) e.encode()],
    if (passthrough != null)
      'passthrough': [for (final e in passthrough!) e.encode()],
  };
}

/// Typed helper for the `target_configuration.http.agentcore_runtime` block of
/// `aws_bedrockagentcore_gateway_target` (derived from provider schema).
@immutable
final class BedrockagentcoreGatewayTargetAgentcoreRuntime {
  const BedrockagentcoreGatewayTargetAgentcoreRuntime({
    required this.arn,
    this.qualifier,
    this.schema,
  });

  final RefTo<AwsBedrockagentcoreAgentRuntime> arn;

  final TfArg<String>? qualifier;

  final List<BedrockagentcoreGatewayTargetSchema>? schema;

  @internal
  Map<String, Object?> encode() => {
    'arn': arn.encodeAs('agent_runtime_arn').toTfJson(),
    'qualifier': ?qualifier?.toTfJson(),
    if (schema != null) 'schema': [for (final e in schema!) e.encode()],
  };
}

/// Typed helper for the `target_configuration.http.agentcore_runtime.schema` block of
/// `aws_bedrockagentcore_gateway_target` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class BedrockagentcoreGatewayTargetSchema {
  const BedrockagentcoreGatewayTargetSchema({this.source});

  final List<BedrockagentcoreGatewayTargetSchemaSource>? source;

  @internal
  Map<String, Object?> encode() => {
    if (source != null) 'source': [for (final e in source!) e.encode()],
  };
}

/// Typed helper for the `target_configuration.http.agentcore_runtime.schema.source` block of
/// `aws_bedrockagentcore_gateway_target` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class BedrockagentcoreGatewayTargetSchemaSource {
  const BedrockagentcoreGatewayTargetSchemaSource({
    this.inlinePayload,
    this.s3,
  });

  final List<BedrockagentcoreGatewayTargetInlinePayload>? inlinePayload;

  final List<BedrockagentcoreGatewayTargetS3>? s3;

  @internal
  Map<String, Object?> encode() => {
    if (inlinePayload != null)
      'inline_payload': [for (final e in inlinePayload!) e.encode()],
    if (s3 != null) 's3': [for (final e in s3!) e.encode()],
  };
}

/// Typed helper for the `target_configuration.mcp.open_api_schema.inline_payload` block of
/// `aws_bedrockagentcore_gateway_target` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class BedrockagentcoreGatewayTargetInlinePayload {
  const BedrockagentcoreGatewayTargetInlinePayload({required this.payload});

  final TfArg<String> payload;

  @internal
  Map<String, Object?> encode() => {'payload': payload.toTfJson()};
}

/// Typed helper for the `target_configuration.mcp.open_api_schema.s3` block of
/// `aws_bedrockagentcore_gateway_target` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class BedrockagentcoreGatewayTargetS3 {
  const BedrockagentcoreGatewayTargetS3({this.bucketOwnerAccountId, this.uri});

  final TfArg<String>? bucketOwnerAccountId;

  final TfArg<String>? uri;

  @internal
  Map<String, Object?> encode() => {
    'bucket_owner_account_id': ?bucketOwnerAccountId?.toTfJson(),
    'uri': ?uri?.toTfJson(),
  };
}

/// Typed helper for the `target_configuration.http.passthrough` block of
/// `aws_bedrockagentcore_gateway_target` (derived from provider schema).
@immutable
final class BedrockagentcoreGatewayTargetPassthrough {
  const BedrockagentcoreGatewayTargetPassthrough({
    required this.endpoint,
    required this.protocolType,
    this.staticQueryParameterConflictResolution,
    this.staticQueryParameters,
    this.schema,
    this.stickinessConfiguration,
  });

  final TfArg<String> endpoint;

  final BedrockagentcoreGatewayTargetProtocolType protocolType;

  final BedrockagentcoreGatewayTargetStaticQueryParameterConflictResolution?
  staticQueryParameterConflictResolution;

  final TfArg<Map<String, String>>? staticQueryParameters;

  final List<BedrockagentcoreGatewayTargetSchema>? schema;

  final List<BedrockagentcoreGatewayTargetStickinessConfiguration>?
  stickinessConfiguration;

  @internal
  Map<String, Object?> encode() => {
    'endpoint': endpoint.toTfJson(),
    'protocol_type': protocolType.toTfJson(),
    'static_query_parameter_conflict_resolution':
        ?staticQueryParameterConflictResolution?.toTfJson(),
    'static_query_parameters': ?staticQueryParameters?.toTfJson(),
    if (schema != null) 'schema': [for (final e in schema!) e.encode()],
    if (stickinessConfiguration != null)
      'stickiness_configuration': [
        for (final e in stickinessConfiguration!) e.encode(),
      ],
  };
}

/// `protocol_type` — derived from the provider schema description.
extension type const BedrockagentcoreGatewayTargetProtocolType._(
  TfArg<String> _
)
    implements TfArg<String> {
  BedrockagentcoreGatewayTargetProtocolType.variable(String name)
    : this._(TfArg.variable(name));
  BedrockagentcoreGatewayTargetProtocolType.expression(String template)
    : this._(TfArg.expression(template));
  const BedrockagentcoreGatewayTargetProtocolType.arg(TfArg<String> arg)
    : this._(arg);

  static const mcp = BedrockagentcoreGatewayTargetProtocolType._(
    TfArgLiteral('MCP'),
  );
  static const a2a = BedrockagentcoreGatewayTargetProtocolType._(
    TfArgLiteral('A2A'),
  );
  static const inference = BedrockagentcoreGatewayTargetProtocolType._(
    TfArgLiteral('INFERENCE'),
  );
  static const custom = BedrockagentcoreGatewayTargetProtocolType._(
    TfArgLiteral('CUSTOM'),
  );

  static const List<BedrockagentcoreGatewayTargetProtocolType> values = [
    mcp,
    a2a,
    inference,
    custom,
  ];
}

/// `static_query_parameter_conflict_resolution` — derived from the provider schema description.
extension type const BedrockagentcoreGatewayTargetStaticQueryParameterConflictResolution._(
  TfArg<String> _
)
    implements TfArg<String> {
  BedrockagentcoreGatewayTargetStaticQueryParameterConflictResolution.variable(
    String name,
  ) : this._(TfArg.variable(name));
  BedrockagentcoreGatewayTargetStaticQueryParameterConflictResolution.expression(
    String template,
  ) : this._(TfArg.expression(template));
  const BedrockagentcoreGatewayTargetStaticQueryParameterConflictResolution.arg(
    TfArg<String> arg,
  ) : this._(arg);

  static const clientOverride =
      BedrockagentcoreGatewayTargetStaticQueryParameterConflictResolution._(
        TfArgLiteral('CLIENT_OVERRIDE'),
      );
  static const staticOverride =
      BedrockagentcoreGatewayTargetStaticQueryParameterConflictResolution._(
        TfArgLiteral('STATIC_OVERRIDE'),
      );

  static const List<
    BedrockagentcoreGatewayTargetStaticQueryParameterConflictResolution
  >
  values = [clientOverride, staticOverride];
}

/// Typed helper for the `target_configuration.http.passthrough.stickiness_configuration` block of
/// `aws_bedrockagentcore_gateway_target` (derived from provider schema).
@immutable
final class BedrockagentcoreGatewayTargetStickinessConfiguration {
  const BedrockagentcoreGatewayTargetStickinessConfiguration({
    this.compositeIdentifier,
    required this.identifier,
    this.timeout,
  });

  final TfArg<List<String>>? compositeIdentifier;

  final TfArg<String> identifier;

  final TfArg<num>? timeout;

  @internal
  Map<String, Object?> encode() => {
    'composite_identifier': ?compositeIdentifier?.toTfJson(),
    'identifier': identifier.toTfJson(),
    'timeout': ?timeout?.toTfJson(),
  };
}

/// Typed helper for the `target_configuration.inference` block of
/// `aws_bedrockagentcore_gateway_target` (derived from provider schema).
@immutable
final class BedrockagentcoreGatewayTargetInference {
  const BedrockagentcoreGatewayTargetInference({this.connector, this.provider});

  final List<BedrockagentcoreGatewayTargetInferenceConnector>? connector;

  final List<BedrockagentcoreGatewayTargetProvider>? provider;

  @internal
  Map<String, Object?> encode() => {
    if (connector != null)
      'connector': [for (final e in connector!) e.encode()],
    if (provider != null) 'provider': [for (final e in provider!) e.encode()],
  };
}

/// Typed helper for the `target_configuration.inference.connector` block of
/// `aws_bedrockagentcore_gateway_target` (derived from provider schema).
@immutable
final class BedrockagentcoreGatewayTargetInferenceConnector {
  const BedrockagentcoreGatewayTargetInferenceConnector({this.source});

  final List<BedrockagentcoreGatewayTargetInferenceSource>? source;

  @internal
  Map<String, Object?> encode() => {
    if (source != null) 'source': [for (final e in source!) e.encode()],
  };
}

/// Typed helper for the `target_configuration.inference.connector.source` block of
/// `aws_bedrockagentcore_gateway_target` (derived from provider schema).
@immutable
final class BedrockagentcoreGatewayTargetInferenceSource {
  const BedrockagentcoreGatewayTargetInferenceSource({
    required this.connectorId,
  });

  final TfArg<String> connectorId;

  @internal
  Map<String, Object?> encode() => {'connector_id': connectorId.toTfJson()};
}

/// Typed helper for the `target_configuration.inference.provider` block of
/// `aws_bedrockagentcore_gateway_target` (derived from provider schema).
@immutable
final class BedrockagentcoreGatewayTargetProvider {
  const BedrockagentcoreGatewayTargetProvider({
    required this.endpoint,
    this.modelMapping,
    this.operation,
  });

  final TfArg<String> endpoint;

  final List<BedrockagentcoreGatewayTargetModelMapping>? modelMapping;

  final List<BedrockagentcoreGatewayTargetOperation>? operation;

  @internal
  Map<String, Object?> encode() => {
    'endpoint': endpoint.toTfJson(),
    if (modelMapping != null)
      'model_mapping': [for (final e in modelMapping!) e.encode()],
    if (operation != null)
      'operation': [for (final e in operation!) e.encode()],
  };
}

/// Typed helper for the `target_configuration.inference.provider.model_mapping` block of
/// `aws_bedrockagentcore_gateway_target` (derived from provider schema).
@immutable
final class BedrockagentcoreGatewayTargetModelMapping {
  const BedrockagentcoreGatewayTargetModelMapping({this.providerPrefix});

  final List<BedrockagentcoreGatewayTargetProviderPrefix>? providerPrefix;

  @internal
  Map<String, Object?> encode() => {
    if (providerPrefix != null)
      'provider_prefix': [for (final e in providerPrefix!) e.encode()],
  };
}

/// Typed helper for the `target_configuration.inference.provider.model_mapping.provider_prefix` block of
/// `aws_bedrockagentcore_gateway_target` (derived from provider schema).
@immutable
final class BedrockagentcoreGatewayTargetProviderPrefix {
  const BedrockagentcoreGatewayTargetProviderPrefix({
    this.separator,
    this.strip,
  });

  final TfArg<String>? separator;

  final TfArg<bool>? strip;

  @internal
  Map<String, Object?> encode() => {
    'separator': ?separator?.toTfJson(),
    'strip': ?strip?.toTfJson(),
  };
}

/// Typed helper for the `target_configuration.inference.provider.operation` block of
/// `aws_bedrockagentcore_gateway_target` (derived from provider schema).
@immutable
final class BedrockagentcoreGatewayTargetOperation {
  const BedrockagentcoreGatewayTargetOperation({
    required this.path,
    this.providerPath,
    this.model,
  });

  final TfArg<String> path;

  final TfArg<String>? providerPath;

  final List<BedrockagentcoreGatewayTargetModel>? model;

  @internal
  Map<String, Object?> encode() => {
    'path': path.toTfJson(),
    'provider_path': ?providerPath?.toTfJson(),
    if (model != null) 'model': [for (final e in model!) e.encode()],
  };
}

/// Typed helper for the `target_configuration.inference.provider.operation.model` block of
/// `aws_bedrockagentcore_gateway_target` (derived from provider schema).
@immutable
final class BedrockagentcoreGatewayTargetModel {
  const BedrockagentcoreGatewayTargetModel({required this.model});

  final TfArg<String> model;

  @internal
  Map<String, Object?> encode() => {'model': model.toTfJson()};
}

/// Typed helper for the `target_configuration.mcp` block of
/// `aws_bedrockagentcore_gateway_target` (derived from provider schema).
@immutable
final class BedrockagentcoreGatewayTargetMcp {
  const BedrockagentcoreGatewayTargetMcp({
    this.apiGateway,
    this.connector,
    this.lambda,
    this.mcpServer,
    this.openApiSchema,
    this.smithyModel,
  });

  final List<BedrockagentcoreGatewayTargetApiGateway>? apiGateway;

  final List<BedrockagentcoreGatewayTargetMcpConnector>? connector;

  final List<BedrockagentcoreGatewayTargetLambda>? lambda;

  final List<BedrockagentcoreGatewayTargetMcpServer>? mcpServer;

  final List<BedrockagentcoreGatewayTargetOpenApiSchema>? openApiSchema;

  final List<BedrockagentcoreGatewayTargetSmithyModel>? smithyModel;

  @internal
  Map<String, Object?> encode() => {
    if (apiGateway != null)
      'api_gateway': [for (final e in apiGateway!) e.encode()],
    if (connector != null)
      'connector': [for (final e in connector!) e.encode()],
    if (lambda != null) 'lambda': [for (final e in lambda!) e.encode()],
    if (mcpServer != null)
      'mcp_server': [for (final e in mcpServer!) e.encode()],
    if (openApiSchema != null)
      'open_api_schema': [for (final e in openApiSchema!) e.encode()],
    if (smithyModel != null)
      'smithy_model': [for (final e in smithyModel!) e.encode()],
  };
}

/// Typed helper for the `target_configuration.mcp.api_gateway` block of
/// `aws_bedrockagentcore_gateway_target` (derived from provider schema).
@immutable
final class BedrockagentcoreGatewayTargetApiGateway {
  const BedrockagentcoreGatewayTargetApiGateway({
    required this.restApiId,
    required this.stage,
    this.apiGatewayToolConfiguration,
  });

  final RefTo<AwsApiGatewayRestApi> restApiId;

  final RefTo<AwsApiGatewayStage> stage;

  final List<BedrockagentcoreGatewayTargetApiGatewayToolConfiguration>?
  apiGatewayToolConfiguration;

  @internal
  Map<String, Object?> encode() => {
    'rest_api_id': restApiId.encodeAs('id').toTfJson(),
    'stage': stage.encodeAs('stage_name').toTfJson(),
    if (apiGatewayToolConfiguration != null)
      'api_gateway_tool_configuration': [
        for (final e in apiGatewayToolConfiguration!) e.encode(),
      ],
  };
}

/// Typed helper for the `target_configuration.mcp.api_gateway.api_gateway_tool_configuration` block of
/// `aws_bedrockagentcore_gateway_target` (derived from provider schema).
@immutable
final class BedrockagentcoreGatewayTargetApiGatewayToolConfiguration {
  const BedrockagentcoreGatewayTargetApiGatewayToolConfiguration({
    this.toolFilter,
    this.toolOverride,
  });

  final List<BedrockagentcoreGatewayTargetToolFilter>? toolFilter;

  final List<BedrockagentcoreGatewayTargetToolOverride>? toolOverride;

  @internal
  Map<String, Object?> encode() => {
    if (toolFilter != null)
      'tool_filter': [for (final e in toolFilter!) e.encode()],
    if (toolOverride != null)
      'tool_override': [for (final e in toolOverride!) e.encode()],
  };
}

/// Typed helper for the `target_configuration.mcp.api_gateway.api_gateway_tool_configuration.tool_filter` block of
/// `aws_bedrockagentcore_gateway_target` (derived from provider schema).
@immutable
final class BedrockagentcoreGatewayTargetToolFilter {
  const BedrockagentcoreGatewayTargetToolFilter({
    required this.filterPath,
    required this.methods,
  });

  final TfArg<String> filterPath;

  final List<BedrockagentcoreGatewayTargetMethods> methods;

  @internal
  Map<String, Object?> encode() => {
    'filter_path': filterPath.toTfJson(),
    'methods': methods.toTfJson(),
  };
}

/// `methods` — derived from the provider schema description.
extension type const BedrockagentcoreGatewayTargetMethods._(TfArg<String> _)
    implements TfArg<String> {
  BedrockagentcoreGatewayTargetMethods.variable(String name)
    : this._(TfArg.variable(name));
  BedrockagentcoreGatewayTargetMethods.expression(String template)
    : this._(TfArg.expression(template));
  const BedrockagentcoreGatewayTargetMethods.arg(TfArg<String> arg)
    : this._(arg);
  BedrockagentcoreGatewayTargetMethods.allOf(TfArg<List<String>> whole)
    : this._(TfArgAll(whole));

  static const get = BedrockagentcoreGatewayTargetMethods._(
    TfArgLiteral('GET'),
  );
  static const delete = BedrockagentcoreGatewayTargetMethods._(
    TfArgLiteral('DELETE'),
  );
  static const head = BedrockagentcoreGatewayTargetMethods._(
    TfArgLiteral('HEAD'),
  );
  static const options = BedrockagentcoreGatewayTargetMethods._(
    TfArgLiteral('OPTIONS'),
  );
  static const patch = BedrockagentcoreGatewayTargetMethods._(
    TfArgLiteral('PATCH'),
  );
  static const put = BedrockagentcoreGatewayTargetMethods._(
    TfArgLiteral('PUT'),
  );
  static const post = BedrockagentcoreGatewayTargetMethods._(
    TfArgLiteral('POST'),
  );

  static const List<BedrockagentcoreGatewayTargetMethods> values = [
    get,
    delete,
    head,
    options,
    patch,
    put,
    post,
  ];
}

/// Typed helper for the `target_configuration.mcp.api_gateway.api_gateway_tool_configuration.tool_override` block of
/// `aws_bedrockagentcore_gateway_target` (derived from provider schema).
@immutable
final class BedrockagentcoreGatewayTargetToolOverride {
  const BedrockagentcoreGatewayTargetToolOverride({
    this.description,
    required this.method,
    required this.name,
    required this.path,
  });

  final TfArg<String>? description;

  final BedrockagentcoreGatewayTargetMethod method;

  final TfArg<String> name;

  final TfArg<String> path;

  @internal
  Map<String, Object?> encode() => {
    'description': ?description?.toTfJson(),
    'method': method.toTfJson(),
    'name': name.toTfJson(),
    'path': path.toTfJson(),
  };
}

/// `method` — derived from the provider schema description.
extension type const BedrockagentcoreGatewayTargetMethod._(TfArg<String> _)
    implements TfArg<String> {
  BedrockagentcoreGatewayTargetMethod.variable(String name)
    : this._(TfArg.variable(name));
  BedrockagentcoreGatewayTargetMethod.expression(String template)
    : this._(TfArg.expression(template));
  const BedrockagentcoreGatewayTargetMethod.arg(TfArg<String> arg)
    : this._(arg);

  static const get = BedrockagentcoreGatewayTargetMethod._(TfArgLiteral('GET'));
  static const delete = BedrockagentcoreGatewayTargetMethod._(
    TfArgLiteral('DELETE'),
  );
  static const head = BedrockagentcoreGatewayTargetMethod._(
    TfArgLiteral('HEAD'),
  );
  static const options = BedrockagentcoreGatewayTargetMethod._(
    TfArgLiteral('OPTIONS'),
  );
  static const patch = BedrockagentcoreGatewayTargetMethod._(
    TfArgLiteral('PATCH'),
  );
  static const put = BedrockagentcoreGatewayTargetMethod._(TfArgLiteral('PUT'));
  static const post = BedrockagentcoreGatewayTargetMethod._(
    TfArgLiteral('POST'),
  );

  static const List<BedrockagentcoreGatewayTargetMethod> values = [
    get,
    delete,
    head,
    options,
    patch,
    put,
    post,
  ];
}

/// Typed helper for the `target_configuration.mcp.connector` block of
/// `aws_bedrockagentcore_gateway_target` (derived from provider schema).
@immutable
final class BedrockagentcoreGatewayTargetMcpConnector {
  const BedrockagentcoreGatewayTargetMcpConnector({
    this.enabled,
    this.configuration,
    this.source,
  });

  final TfArg<List<String>>? enabled;

  final List<BedrockagentcoreGatewayTargetConnectorConfiguration>?
  configuration;

  final List<BedrockagentcoreGatewayTargetMcpSource>? source;

  @internal
  Map<String, Object?> encode() => {
    'enabled': ?enabled?.toTfJson(),
    if (configuration != null)
      'configuration': [for (final e in configuration!) e.encode()],
    if (source != null) 'source': [for (final e in source!) e.encode()],
  };
}

/// Typed helper for the `target_configuration.mcp.connector.configuration` block of
/// `aws_bedrockagentcore_gateway_target` (derived from provider schema).
@immutable
final class BedrockagentcoreGatewayTargetConnectorConfiguration {
  const BedrockagentcoreGatewayTargetConnectorConfiguration({
    this.description,
    required this.name,
    this.parameterValues,
    this.parameterOverride,
  });

  final TfArg<String>? description;

  final TfArg<String> name;

  final TfArg<String>? parameterValues;

  final List<BedrockagentcoreGatewayTargetParameterOverride>? parameterOverride;

  @internal
  Map<String, Object?> encode() => {
    'description': ?description?.toTfJson(),
    'name': name.toTfJson(),
    'parameter_values': ?parameterValues?.toTfJson(),
    if (parameterOverride != null)
      'parameter_override': [for (final e in parameterOverride!) e.encode()],
  };
}

/// Typed helper for the `target_configuration.mcp.connector.configuration.parameter_override` block of
/// `aws_bedrockagentcore_gateway_target` (derived from provider schema).
@immutable
final class BedrockagentcoreGatewayTargetParameterOverride {
  const BedrockagentcoreGatewayTargetParameterOverride({
    this.description,
    required this.path,
    this.visible,
  });

  final TfArg<String>? description;

  final TfArg<String> path;

  final TfArg<bool>? visible;

  @internal
  Map<String, Object?> encode() => {
    'description': ?description?.toTfJson(),
    'path': path.toTfJson(),
    'visible': ?visible?.toTfJson(),
  };
}

/// Typed helper for the `target_configuration.mcp.connector.source` block of
/// `aws_bedrockagentcore_gateway_target` (derived from provider schema).
@immutable
final class BedrockagentcoreGatewayTargetMcpSource {
  const BedrockagentcoreGatewayTargetMcpSource({
    required this.connectorId,
    this.version,
  });

  final TfArg<String> connectorId;

  final TfArg<String>? version;

  @internal
  Map<String, Object?> encode() => {
    'connector_id': connectorId.toTfJson(),
    'version': ?version?.toTfJson(),
  };
}

/// Typed helper for the `target_configuration.mcp.lambda` block of
/// `aws_bedrockagentcore_gateway_target` (derived from provider schema).
@immutable
final class BedrockagentcoreGatewayTargetLambda {
  const BedrockagentcoreGatewayTargetLambda({
    required this.lambdaArn,
    this.toolSchema,
  });

  final RefTo<AwsLambdaFunction> lambdaArn;

  final List<BedrockagentcoreGatewayTargetToolSchema>? toolSchema;

  @internal
  Map<String, Object?> encode() => {
    'lambda_arn': lambdaArn.encodeAs('arn').toTfJson(),
    if (toolSchema != null)
      'tool_schema': [for (final e in toolSchema!) e.encode()],
  };
}

/// Typed helper for the `target_configuration.mcp.lambda.tool_schema` block of
/// `aws_bedrockagentcore_gateway_target` (derived from provider schema).
@immutable
final class BedrockagentcoreGatewayTargetToolSchema {
  const BedrockagentcoreGatewayTargetToolSchema({this.inlinePayload, this.s3});

  final List<BedrockagentcoreGatewayTargetToolSchemaInlinePayload>?
  inlinePayload;

  final List<BedrockagentcoreGatewayTargetS3>? s3;

  @internal
  Map<String, Object?> encode() => {
    if (inlinePayload != null)
      'inline_payload': [for (final e in inlinePayload!) e.encode()],
    if (s3 != null) 's3': [for (final e in s3!) e.encode()],
  };
}

/// Typed helper for the `target_configuration.mcp.lambda.tool_schema.inline_payload` block of
/// `aws_bedrockagentcore_gateway_target` (derived from provider schema).
@immutable
final class BedrockagentcoreGatewayTargetToolSchemaInlinePayload {
  const BedrockagentcoreGatewayTargetToolSchemaInlinePayload({
    required this.description,
    required this.name,
    this.inputSchema,
    this.outputSchema,
  });

  final TfArg<String> description;

  final TfArg<String> name;

  final List<BedrockagentcoreGatewayTargetInputSchema>? inputSchema;

  final List<BedrockagentcoreGatewayTargetOutputSchema>? outputSchema;

  @internal
  Map<String, Object?> encode() => {
    'description': description.toTfJson(),
    'name': name.toTfJson(),
    if (inputSchema != null)
      'input_schema': [for (final e in inputSchema!) e.encode()],
    if (outputSchema != null)
      'output_schema': [for (final e in outputSchema!) e.encode()],
  };
}

/// Typed helper for the `target_configuration.mcp.lambda.tool_schema.inline_payload.input_schema` block of
/// `aws_bedrockagentcore_gateway_target` (derived from provider schema).
@immutable
final class BedrockagentcoreGatewayTargetInputSchema {
  const BedrockagentcoreGatewayTargetInputSchema({
    this.description,
    required this.type,
    this.items,
    this.property,
  });

  final TfArg<String>? description;

  final BedrockagentcoreGatewayTargetType type;

  final List<BedrockagentcoreGatewayTargetItems>? items;

  final List<BedrockagentcoreGatewayTargetProperty>? property;

  @internal
  Map<String, Object?> encode() => {
    'description': ?description?.toTfJson(),
    'type': type.toTfJson(),
    if (items != null) 'items': [for (final e in items!) e.encode()],
    if (property != null) 'property': [for (final e in property!) e.encode()],
  };
}

/// `type` — derived from the provider schema description.
extension type const BedrockagentcoreGatewayTargetType._(TfArg<String> _)
    implements TfArg<String> {
  BedrockagentcoreGatewayTargetType.variable(String name)
    : this._(TfArg.variable(name));
  BedrockagentcoreGatewayTargetType.expression(String template)
    : this._(TfArg.expression(template));
  const BedrockagentcoreGatewayTargetType.arg(TfArg<String> arg) : this._(arg);

  static const string = BedrockagentcoreGatewayTargetType._(
    TfArgLiteral('string'),
  );
  static const number = BedrockagentcoreGatewayTargetType._(
    TfArgLiteral('number'),
  );
  static const object = BedrockagentcoreGatewayTargetType._(
    TfArgLiteral('object'),
  );
  static const array = BedrockagentcoreGatewayTargetType._(
    TfArgLiteral('array'),
  );
  static const boolean = BedrockagentcoreGatewayTargetType._(
    TfArgLiteral('boolean'),
  );
  static const integer = BedrockagentcoreGatewayTargetType._(
    TfArgLiteral('integer'),
  );

  static const List<BedrockagentcoreGatewayTargetType> values = [
    string,
    number,
    object,
    array,
    boolean,
    integer,
  ];
}

/// Typed helper for the `target_configuration.mcp.lambda.tool_schema.inline_payload.input_schema.items` block of
/// `aws_bedrockagentcore_gateway_target` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class BedrockagentcoreGatewayTargetItems {
  const BedrockagentcoreGatewayTargetItems({
    this.description,
    required this.type,
    this.items,
    this.property,
  });

  final TfArg<String>? description;

  final BedrockagentcoreGatewayTargetType type;

  final List<BedrockagentcoreGatewayTargetItemsItems>? items;

  final List<BedrockagentcoreGatewayTargetItemsProperty>? property;

  @internal
  Map<String, Object?> encode() => {
    'description': ?description?.toTfJson(),
    'type': type.toTfJson(),
    if (items != null) 'items': [for (final e in items!) e.encode()],
    if (property != null) 'property': [for (final e in property!) e.encode()],
  };
}

/// Typed helper for the `target_configuration.mcp.lambda.tool_schema.inline_payload.input_schema.items.items` block of
/// `aws_bedrockagentcore_gateway_target` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class BedrockagentcoreGatewayTargetItemsItems {
  const BedrockagentcoreGatewayTargetItemsItems({
    this.description,
    this.itemsJson,
    this.propertiesJson,
    required this.type,
  });

  final TfArg<String>? description;

  final TfArg<String>? itemsJson;

  final TfArg<String>? propertiesJson;

  final BedrockagentcoreGatewayTargetType type;

  @internal
  Map<String, Object?> encode() => {
    'description': ?description?.toTfJson(),
    'items_json': ?itemsJson?.toTfJson(),
    'properties_json': ?propertiesJson?.toTfJson(),
    'type': type.toTfJson(),
  };
}

/// Typed helper for the `target_configuration.mcp.lambda.tool_schema.inline_payload.input_schema.items.property` block of
/// `aws_bedrockagentcore_gateway_target` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class BedrockagentcoreGatewayTargetItemsProperty {
  const BedrockagentcoreGatewayTargetItemsProperty({
    this.description,
    this.itemsJson,
    required this.name,
    this.propertiesJson,
    this.required,
    required this.type,
  });

  final TfArg<String>? description;

  final TfArg<String>? itemsJson;

  final TfArg<String> name;

  final TfArg<String>? propertiesJson;

  final TfArg<bool>? required;

  final BedrockagentcoreGatewayTargetType type;

  @internal
  Map<String, Object?> encode() => {
    'description': ?description?.toTfJson(),
    'items_json': ?itemsJson?.toTfJson(),
    'name': name.toTfJson(),
    'properties_json': ?propertiesJson?.toTfJson(),
    'required': ?required?.toTfJson(),
    'type': type.toTfJson(),
  };
}

/// Typed helper for the `target_configuration.mcp.lambda.tool_schema.inline_payload.input_schema.property` block of
/// `aws_bedrockagentcore_gateway_target` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class BedrockagentcoreGatewayTargetProperty {
  const BedrockagentcoreGatewayTargetProperty({
    this.description,
    required this.name,
    this.required,
    required this.type,
    this.items,
    this.property,
  });

  final TfArg<String>? description;

  final TfArg<String> name;

  final TfArg<bool>? required;

  final BedrockagentcoreGatewayTargetType type;

  final List<BedrockagentcoreGatewayTargetItems>? items;

  final List<BedrockagentcoreGatewayTargetItemsProperty>? property;

  @internal
  Map<String, Object?> encode() => {
    'description': ?description?.toTfJson(),
    'name': name.toTfJson(),
    'required': ?required?.toTfJson(),
    'type': type.toTfJson(),
    if (items != null) 'items': [for (final e in items!) e.encode()],
    if (property != null) 'property': [for (final e in property!) e.encode()],
  };
}

/// Typed helper for the `target_configuration.mcp.lambda.tool_schema.inline_payload.output_schema` block of
/// `aws_bedrockagentcore_gateway_target` (derived from provider schema).
@immutable
final class BedrockagentcoreGatewayTargetOutputSchema {
  const BedrockagentcoreGatewayTargetOutputSchema({
    this.description,
    required this.type,
    this.items,
    this.property,
  });

  final TfArg<String>? description;

  final BedrockagentcoreGatewayTargetType type;

  final List<BedrockagentcoreGatewayTargetItems>? items;

  final List<BedrockagentcoreGatewayTargetProperty>? property;

  @internal
  Map<String, Object?> encode() => {
    'description': ?description?.toTfJson(),
    'type': type.toTfJson(),
    if (items != null) 'items': [for (final e in items!) e.encode()],
    if (property != null) 'property': [for (final e in property!) e.encode()],
  };
}

/// Typed helper for the `target_configuration.mcp.mcp_server` block of
/// `aws_bedrockagentcore_gateway_target` (derived from provider schema).
@immutable
final class BedrockagentcoreGatewayTargetMcpServer {
  const BedrockagentcoreGatewayTargetMcpServer({
    required this.endpoint,
    this.listingMode,
    this.resourcePriority,
    this.mcpToolSchema,
  });

  final TfArg<String> endpoint;

  final BedrockagentcoreGatewayTargetListingMode? listingMode;

  final TfArg<num>? resourcePriority;

  final List<BedrockagentcoreGatewayTargetMcpToolSchema>? mcpToolSchema;

  @internal
  Map<String, Object?> encode() => {
    'endpoint': endpoint.toTfJson(),
    'listing_mode': ?listingMode?.toTfJson(),
    'resource_priority': ?resourcePriority?.toTfJson(),
    if (mcpToolSchema != null)
      'mcp_tool_schema': [for (final e in mcpToolSchema!) e.encode()],
  };
}

/// `listing_mode` — derived from the provider schema description.
extension type const BedrockagentcoreGatewayTargetListingMode._(TfArg<String> _)
    implements TfArg<String> {
  BedrockagentcoreGatewayTargetListingMode.variable(String name)
    : this._(TfArg.variable(name));
  BedrockagentcoreGatewayTargetListingMode.expression(String template)
    : this._(TfArg.expression(template));
  const BedrockagentcoreGatewayTargetListingMode.arg(TfArg<String> arg)
    : this._(arg);

  static const defaultCase = BedrockagentcoreGatewayTargetListingMode._(
    TfArgLiteral('DEFAULT'),
  );
  static const dynamic = BedrockagentcoreGatewayTargetListingMode._(
    TfArgLiteral('DYNAMIC'),
  );

  static const List<BedrockagentcoreGatewayTargetListingMode> values = [
    defaultCase,
    dynamic,
  ];
}

/// Typed helper for the `target_configuration.mcp.mcp_server.mcp_tool_schema` block of
/// `aws_bedrockagentcore_gateway_target` (derived from provider schema).
@immutable
final class BedrockagentcoreGatewayTargetMcpToolSchema {
  const BedrockagentcoreGatewayTargetMcpToolSchema({
    this.inlinePayload,
    this.s3,
  });

  final List<BedrockagentcoreGatewayTargetInlinePayload>? inlinePayload;

  final List<BedrockagentcoreGatewayTargetMcpToolSchemaS3>? s3;

  @internal
  Map<String, Object?> encode() => {
    if (inlinePayload != null)
      'inline_payload': [for (final e in inlinePayload!) e.encode()],
    if (s3 != null) 's3': [for (final e in s3!) e.encode()],
  };
}

/// Typed helper for the `target_configuration.mcp.mcp_server.mcp_tool_schema.s3` block of
/// `aws_bedrockagentcore_gateway_target` (derived from provider schema).
@immutable
final class BedrockagentcoreGatewayTargetMcpToolSchemaS3 {
  const BedrockagentcoreGatewayTargetMcpToolSchemaS3({
    this.bucketOwnerAccountId,
    required this.uri,
  });

  final TfArg<String>? bucketOwnerAccountId;

  final TfArg<String> uri;

  @internal
  Map<String, Object?> encode() => {
    'bucket_owner_account_id': ?bucketOwnerAccountId?.toTfJson(),
    'uri': uri.toTfJson(),
  };
}

/// Typed helper for the `target_configuration.mcp.open_api_schema` block of
/// `aws_bedrockagentcore_gateway_target` (derived from provider schema).
@immutable
final class BedrockagentcoreGatewayTargetOpenApiSchema {
  const BedrockagentcoreGatewayTargetOpenApiSchema({
    this.inlinePayload,
    this.s3,
  });

  final List<BedrockagentcoreGatewayTargetInlinePayload>? inlinePayload;

  final List<BedrockagentcoreGatewayTargetS3>? s3;

  @internal
  Map<String, Object?> encode() => {
    if (inlinePayload != null)
      'inline_payload': [for (final e in inlinePayload!) e.encode()],
    if (s3 != null) 's3': [for (final e in s3!) e.encode()],
  };
}

/// Typed helper for the `target_configuration.mcp.smithy_model` block of
/// `aws_bedrockagentcore_gateway_target` (derived from provider schema).
@immutable
final class BedrockagentcoreGatewayTargetSmithyModel {
  const BedrockagentcoreGatewayTargetSmithyModel({this.inlinePayload, this.s3});

  final List<BedrockagentcoreGatewayTargetInlinePayload>? inlinePayload;

  final List<BedrockagentcoreGatewayTargetS3>? s3;

  @internal
  Map<String, Object?> encode() => {
    if (inlinePayload != null)
      'inline_payload': [for (final e in inlinePayload!) e.encode()],
    if (s3 != null) 's3': [for (final e in s3!) e.encode()],
  };
}

/// Factory wrapper for `aws_bedrockagentcore_gateway_target`.
final class AwsBedrockagentcoreGatewayTarget extends Resource {
  AwsBedrockagentcoreGatewayTarget(
    super.localName, {
    TfArg<String>? description,
    required RefTo<AwsBedrockagentcoreGateway> gatewayIdentifier,
    required TfArg<String> name,
    TfArg<String>? region,
    List<BedrockagentcoreGatewayTargetCredentialProviderConfiguration>?
    credentialProviderConfiguration,
    List<BedrockagentcoreGatewayTargetMetadataConfiguration>?
    metadataConfiguration,
    List<BedrockagentcoreGatewayTargetPrivateEndpoint>? privateEndpoint,
    List<BedrockagentcoreGatewayTargetConfiguration>? targetConfiguration,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'description': ?description,
           'gateway_identifier': gatewayIdentifier.encodeAs('gateway_id'),
           'name': name,
           'region': ?region,
           if (credentialProviderConfiguration != null)
             'credential_provider_configuration': TfArg.literal([
               for (final e in credentialProviderConfiguration) e.encode(),
             ]),
           if (metadataConfiguration != null)
             'metadata_configuration': TfArg.literal([
               for (final e in metadataConfiguration) e.encode(),
             ]),
           if (privateEndpoint != null)
             'private_endpoint': TfArg.literal([
               for (final e in privateEndpoint) e.encode(),
             ]),
           if (targetConfiguration != null)
             'target_configuration': TfArg.literal([
               for (final e in targetConfiguration) e.encode(),
             ]),
         },
       );

  static const String tfType = 'aws_bedrockagentcore_gateway_target';

  @override
  Set<String> get sensitiveFields => _awsBedrockagentcoreGatewayTargetSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsBedrockagentcoreGatewayTarget>`.
  RefTo<AwsBedrockagentcoreGatewayTarget> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `target_id` attribute.
  TfRef<String> get targetId => TfRef.attribute<String>(this, 'target_id');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `gateway_identifier` attribute.
  TfRef<String> get gatewayIdentifier =>
      TfRef.attribute<String>(this, 'gateway_identifier');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
