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

/// Exactly one of `api_key`, `caller_iam_credentials`, `gateway_iam_role`, `jwt_passthrough`, `oauth` on the `credential_provider_configuration` block of `aws_bedrockagentcore_gateway_target`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.apiKey(...)`.
sealed class BedrockagentcoreGatewayTargetCredentialProviderConfiguration {
  const BedrockagentcoreGatewayTargetCredentialProviderConfiguration();

  /// Sets `api_key`.
  const factory BedrockagentcoreGatewayTargetCredentialProviderConfiguration.apiKey(
    List<BedrockagentcoreGatewayTargetApiKey> apiKey,
  ) = BedrockagentcoreGatewayTargetCredentialProviderConfigurationApiKey;

  /// Sets `caller_iam_credentials`.
  const factory BedrockagentcoreGatewayTargetCredentialProviderConfiguration.callerIamCredentials(
    List<BedrockagentcoreGatewayTargetCallerIamCredentials>
    callerIamCredentials,
  ) = BedrockagentcoreGatewayTargetCredentialProviderConfigurationCallerIamCredentials;

  /// Sets `gateway_iam_role`.
  const factory BedrockagentcoreGatewayTargetCredentialProviderConfiguration.gatewayIamRole(
    List<BedrockagentcoreGatewayTargetGatewayIamRole> gatewayIamRole,
  ) = BedrockagentcoreGatewayTargetCredentialProviderConfigurationGatewayIamRole;

  /// Sets `jwt_passthrough`.
  const factory BedrockagentcoreGatewayTargetCredentialProviderConfiguration.jwtPassthrough(
    List<BedrockagentcoreGatewayTargetJwtPassthrough> jwtPassthrough,
  ) = BedrockagentcoreGatewayTargetCredentialProviderConfigurationJwtPassthrough;

  /// Sets `oauth`.
  const factory BedrockagentcoreGatewayTargetCredentialProviderConfiguration.oauth(
    List<BedrockagentcoreGatewayTargetOauth> oauth,
  ) = BedrockagentcoreGatewayTargetCredentialProviderConfigurationOauth;

  /// The Terraform argument this choice sets.
  @internal
  String get blockKey;

  @internal
  Map<String, Object?> encode();
}

/// The [BedrockagentcoreGatewayTargetCredentialProviderConfiguration.apiKey] choice: sets `api_key`.
final class BedrockagentcoreGatewayTargetCredentialProviderConfigurationApiKey
    extends BedrockagentcoreGatewayTargetCredentialProviderConfiguration {
  const BedrockagentcoreGatewayTargetCredentialProviderConfigurationApiKey(
    this.apiKey,
  );

  final List<BedrockagentcoreGatewayTargetApiKey> apiKey;

  @internal
  @override
  String get blockKey => 'api_key';

  @internal
  @override
  Map<String, Object?> encode() => {
    'api_key': [for (final e in apiKey) e.encode()],
  };
}

/// The [BedrockagentcoreGatewayTargetCredentialProviderConfiguration.callerIamCredentials] choice: sets `caller_iam_credentials`.
final class BedrockagentcoreGatewayTargetCredentialProviderConfigurationCallerIamCredentials
    extends BedrockagentcoreGatewayTargetCredentialProviderConfiguration {
  const BedrockagentcoreGatewayTargetCredentialProviderConfigurationCallerIamCredentials(
    this.callerIamCredentials,
  );

  final List<BedrockagentcoreGatewayTargetCallerIamCredentials>
  callerIamCredentials;

  @internal
  @override
  String get blockKey => 'caller_iam_credentials';

  @internal
  @override
  Map<String, Object?> encode() => {
    'caller_iam_credentials': [
      for (final e in callerIamCredentials) e.encode(),
    ],
  };
}

/// The [BedrockagentcoreGatewayTargetCredentialProviderConfiguration.gatewayIamRole] choice: sets `gateway_iam_role`.
final class BedrockagentcoreGatewayTargetCredentialProviderConfigurationGatewayIamRole
    extends BedrockagentcoreGatewayTargetCredentialProviderConfiguration {
  const BedrockagentcoreGatewayTargetCredentialProviderConfigurationGatewayIamRole(
    this.gatewayIamRole,
  );

  final List<BedrockagentcoreGatewayTargetGatewayIamRole> gatewayIamRole;

  @internal
  @override
  String get blockKey => 'gateway_iam_role';

  @internal
  @override
  Map<String, Object?> encode() => {
    'gateway_iam_role': [for (final e in gatewayIamRole) e.encode()],
  };
}

/// The [BedrockagentcoreGatewayTargetCredentialProviderConfiguration.jwtPassthrough] choice: sets `jwt_passthrough`.
final class BedrockagentcoreGatewayTargetCredentialProviderConfigurationJwtPassthrough
    extends BedrockagentcoreGatewayTargetCredentialProviderConfiguration {
  const BedrockagentcoreGatewayTargetCredentialProviderConfigurationJwtPassthrough(
    this.jwtPassthrough,
  );

  final List<BedrockagentcoreGatewayTargetJwtPassthrough> jwtPassthrough;

  @internal
  @override
  String get blockKey => 'jwt_passthrough';

  @internal
  @override
  Map<String, Object?> encode() => {
    'jwt_passthrough': [for (final e in jwtPassthrough) e.encode()],
  };
}

/// The [BedrockagentcoreGatewayTargetCredentialProviderConfiguration.oauth] choice: sets `oauth`.
final class BedrockagentcoreGatewayTargetCredentialProviderConfigurationOauth
    extends BedrockagentcoreGatewayTargetCredentialProviderConfiguration {
  const BedrockagentcoreGatewayTargetCredentialProviderConfigurationOauth(
    this.oauth,
  );

  final List<BedrockagentcoreGatewayTargetOauth> oauth;

  @internal
  @override
  String get blockKey => 'oauth';

  @internal
  @override
  Map<String, Object?> encode() => {
    'oauth': [for (final e in oauth) e.encode()],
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

/// Exactly one of `managed_vpc_resource`, `self_managed_lattice_resource` on the `private_endpoint` block of `aws_bedrockagentcore_gateway_target`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.managedVpcResource(...)`.
sealed class BedrockagentcoreGatewayTargetPrivateEndpoint {
  const BedrockagentcoreGatewayTargetPrivateEndpoint();

  /// Sets `managed_vpc_resource`.
  const factory BedrockagentcoreGatewayTargetPrivateEndpoint.managedVpcResource(
    List<BedrockagentcoreGatewayTargetManagedVpcResource> managedVpcResource,
  ) = BedrockagentcoreGatewayTargetPrivateEndpointManagedVpcResource;

  /// Sets `self_managed_lattice_resource`.
  const factory BedrockagentcoreGatewayTargetPrivateEndpoint.selfManagedLatticeResource(
    List<BedrockagentcoreGatewayTargetSelfManagedLatticeResource>
    selfManagedLatticeResource,
  ) = BedrockagentcoreGatewayTargetPrivateEndpointSelfManagedLatticeResource;

  /// The Terraform argument this choice sets.
  @internal
  String get blockKey;

  @internal
  Map<String, Object?> encode();
}

/// The [BedrockagentcoreGatewayTargetPrivateEndpoint.managedVpcResource] choice: sets `managed_vpc_resource`.
final class BedrockagentcoreGatewayTargetPrivateEndpointManagedVpcResource
    extends BedrockagentcoreGatewayTargetPrivateEndpoint {
  const BedrockagentcoreGatewayTargetPrivateEndpointManagedVpcResource(
    this.managedVpcResource,
  );

  final List<BedrockagentcoreGatewayTargetManagedVpcResource>
  managedVpcResource;

  @internal
  @override
  String get blockKey => 'managed_vpc_resource';

  @internal
  @override
  Map<String, Object?> encode() => {
    'managed_vpc_resource': [for (final e in managedVpcResource) e.encode()],
  };
}

/// The [BedrockagentcoreGatewayTargetPrivateEndpoint.selfManagedLatticeResource] choice: sets `self_managed_lattice_resource`.
final class BedrockagentcoreGatewayTargetPrivateEndpointSelfManagedLatticeResource
    extends BedrockagentcoreGatewayTargetPrivateEndpoint {
  const BedrockagentcoreGatewayTargetPrivateEndpointSelfManagedLatticeResource(
    this.selfManagedLatticeResource,
  );

  final List<BedrockagentcoreGatewayTargetSelfManagedLatticeResource>
  selfManagedLatticeResource;

  @internal
  @override
  String get blockKey => 'self_managed_lattice_resource';

  @internal
  @override
  Map<String, Object?> encode() => {
    'self_managed_lattice_resource': [
      for (final e in selfManagedLatticeResource) e.encode(),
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

/// Exactly one of `http`, `inference`, `mcp` on the `target_configuration` block of `aws_bedrockagentcore_gateway_target`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.http(...)`.
sealed class BedrockagentcoreGatewayTargetConfiguration {
  const BedrockagentcoreGatewayTargetConfiguration();

  /// Sets `http`.
  const factory BedrockagentcoreGatewayTargetConfiguration.http(
    List<BedrockagentcoreGatewayTargetHttp> http,
  ) = BedrockagentcoreGatewayTargetConfigurationHttp;

  /// Sets `inference`.
  const factory BedrockagentcoreGatewayTargetConfiguration.inference(
    List<BedrockagentcoreGatewayTargetInference> inference,
  ) = BedrockagentcoreGatewayTargetConfigurationInference;

  /// Sets `mcp`.
  const factory BedrockagentcoreGatewayTargetConfiguration.mcp(
    List<BedrockagentcoreGatewayTargetMcp> mcp,
  ) = BedrockagentcoreGatewayTargetConfigurationMcp;

  /// The Terraform argument this choice sets.
  @internal
  String get blockKey;

  @internal
  Map<String, Object?> encode();
}

/// The [BedrockagentcoreGatewayTargetConfiguration.http] choice: sets `http`.
final class BedrockagentcoreGatewayTargetConfigurationHttp
    extends BedrockagentcoreGatewayTargetConfiguration {
  const BedrockagentcoreGatewayTargetConfigurationHttp(this.http);

  final List<BedrockagentcoreGatewayTargetHttp> http;

  @internal
  @override
  String get blockKey => 'http';

  @internal
  @override
  Map<String, Object?> encode() => {
    'http': [for (final e in http) e.encode()],
  };
}

/// The [BedrockagentcoreGatewayTargetConfiguration.inference] choice: sets `inference`.
final class BedrockagentcoreGatewayTargetConfigurationInference
    extends BedrockagentcoreGatewayTargetConfiguration {
  const BedrockagentcoreGatewayTargetConfigurationInference(this.inference);

  final List<BedrockagentcoreGatewayTargetInference> inference;

  @internal
  @override
  String get blockKey => 'inference';

  @internal
  @override
  Map<String, Object?> encode() => {
    'inference': [for (final e in inference) e.encode()],
  };
}

/// The [BedrockagentcoreGatewayTargetConfiguration.mcp] choice: sets `mcp`.
final class BedrockagentcoreGatewayTargetConfigurationMcp
    extends BedrockagentcoreGatewayTargetConfiguration {
  const BedrockagentcoreGatewayTargetConfigurationMcp(this.mcp);

  final List<BedrockagentcoreGatewayTargetMcp> mcp;

  @internal
  @override
  String get blockKey => 'mcp';

  @internal
  @override
  Map<String, Object?> encode() => {
    'mcp': [for (final e in mcp) e.encode()],
  };
}

/// Exactly one of `agentcore_runtime`, `passthrough` on the `target_configuration.http` block of `aws_bedrockagentcore_gateway_target`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.agentcoreRuntime(...)`.
sealed class BedrockagentcoreGatewayTargetHttp {
  const BedrockagentcoreGatewayTargetHttp();

  /// Sets `agentcore_runtime`.
  const factory BedrockagentcoreGatewayTargetHttp.agentcoreRuntime(
    List<BedrockagentcoreGatewayTargetAgentcoreRuntime> agentcoreRuntime,
  ) = BedrockagentcoreGatewayTargetHttpAgentcoreRuntime;

  /// Sets `passthrough`.
  const factory BedrockagentcoreGatewayTargetHttp.passthrough(
    List<BedrockagentcoreGatewayTargetPassthrough> passthrough,
  ) = BedrockagentcoreGatewayTargetHttpPassthrough;

  /// The Terraform argument this choice sets.
  @internal
  String get blockKey;

  @internal
  Map<String, Object?> encode();
}

/// The [BedrockagentcoreGatewayTargetHttp.agentcoreRuntime] choice: sets `agentcore_runtime`.
final class BedrockagentcoreGatewayTargetHttpAgentcoreRuntime
    extends BedrockagentcoreGatewayTargetHttp {
  const BedrockagentcoreGatewayTargetHttpAgentcoreRuntime(
    this.agentcoreRuntime,
  );

  final List<BedrockagentcoreGatewayTargetAgentcoreRuntime> agentcoreRuntime;

  @internal
  @override
  String get blockKey => 'agentcore_runtime';

  @internal
  @override
  Map<String, Object?> encode() => {
    'agentcore_runtime': [for (final e in agentcoreRuntime) e.encode()],
  };
}

/// The [BedrockagentcoreGatewayTargetHttp.passthrough] choice: sets `passthrough`.
final class BedrockagentcoreGatewayTargetHttpPassthrough
    extends BedrockagentcoreGatewayTargetHttp {
  const BedrockagentcoreGatewayTargetHttpPassthrough(this.passthrough);

  final List<BedrockagentcoreGatewayTargetPassthrough> passthrough;

  @internal
  @override
  String get blockKey => 'passthrough';

  @internal
  @override
  Map<String, Object?> encode() => {
    'passthrough': [for (final e in passthrough) e.encode()],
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

/// Exactly one of `inline_payload`, `s3` on the `target_configuration.http.agentcore_runtime.schema.source` block of `aws_bedrockagentcore_gateway_target`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.inlinePayload(...)`.
sealed class BedrockagentcoreGatewayTargetSchemaSource {
  const BedrockagentcoreGatewayTargetSchemaSource();

  /// Sets `inline_payload`.
  const factory BedrockagentcoreGatewayTargetSchemaSource.inlinePayload(
    List<BedrockagentcoreGatewayTargetInlinePayload> inlinePayload,
  ) = BedrockagentcoreGatewayTargetSchemaSourceInlinePayload;

  /// Sets `s3`.
  const factory BedrockagentcoreGatewayTargetSchemaSource.s3(
    List<BedrockagentcoreGatewayTargetS3> s3,
  ) = BedrockagentcoreGatewayTargetSchemaSourceS3;

  /// The Terraform argument this choice sets.
  @internal
  String get blockKey;

  @internal
  Map<String, Object?> encode();
}

/// The [BedrockagentcoreGatewayTargetSchemaSource.inlinePayload] choice: sets `inline_payload`.
final class BedrockagentcoreGatewayTargetSchemaSourceInlinePayload
    extends BedrockagentcoreGatewayTargetSchemaSource {
  const BedrockagentcoreGatewayTargetSchemaSourceInlinePayload(
    this.inlinePayload,
  );

  final List<BedrockagentcoreGatewayTargetInlinePayload> inlinePayload;

  @internal
  @override
  String get blockKey => 'inline_payload';

  @internal
  @override
  Map<String, Object?> encode() => {
    'inline_payload': [for (final e in inlinePayload) e.encode()],
  };
}

/// The [BedrockagentcoreGatewayTargetSchemaSource.s3] choice: sets `s3`.
final class BedrockagentcoreGatewayTargetSchemaSourceS3
    extends BedrockagentcoreGatewayTargetSchemaSource {
  const BedrockagentcoreGatewayTargetSchemaSourceS3(this.s3);

  final List<BedrockagentcoreGatewayTargetS3> s3;

  @internal
  @override
  String get blockKey => 's3';

  @internal
  @override
  Map<String, Object?> encode() => {
    's3': [for (final e in s3) e.encode()],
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

/// Exactly one of `connector`, `provider` on the `target_configuration.inference` block of `aws_bedrockagentcore_gateway_target`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.connector(...)`.
sealed class BedrockagentcoreGatewayTargetInference {
  const BedrockagentcoreGatewayTargetInference();

  /// Sets `connector`.
  const factory BedrockagentcoreGatewayTargetInference.connector(
    List<BedrockagentcoreGatewayTargetInferenceConnector> connector,
  ) = BedrockagentcoreGatewayTargetInferenceConnectorChoice;

  /// Sets `provider`.
  const factory BedrockagentcoreGatewayTargetInference.provider(
    List<BedrockagentcoreGatewayTargetProvider> provider,
  ) = BedrockagentcoreGatewayTargetInferenceProvider;

  /// The Terraform argument this choice sets.
  @internal
  String get blockKey;

  @internal
  Map<String, Object?> encode();
}

/// The [BedrockagentcoreGatewayTargetInference.connector] choice: sets `connector`.
final class BedrockagentcoreGatewayTargetInferenceConnectorChoice
    extends BedrockagentcoreGatewayTargetInference {
  const BedrockagentcoreGatewayTargetInferenceConnectorChoice(this.connector);

  final List<BedrockagentcoreGatewayTargetInferenceConnector> connector;

  @internal
  @override
  String get blockKey => 'connector';

  @internal
  @override
  Map<String, Object?> encode() => {
    'connector': [for (final e in connector) e.encode()],
  };
}

/// The [BedrockagentcoreGatewayTargetInference.provider] choice: sets `provider`.
final class BedrockagentcoreGatewayTargetInferenceProvider
    extends BedrockagentcoreGatewayTargetInference {
  const BedrockagentcoreGatewayTargetInferenceProvider(this.provider);

  final List<BedrockagentcoreGatewayTargetProvider> provider;

  @internal
  @override
  String get blockKey => 'provider';

  @internal
  @override
  Map<String, Object?> encode() => {
    'provider': [for (final e in provider) e.encode()],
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

/// Exactly one of `api_gateway`, `connector`, `lambda`, `mcp_server`, `open_api_schema`, `smithy_model` on the `target_configuration.mcp` block of `aws_bedrockagentcore_gateway_target`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.apiGateway(...)`.
sealed class BedrockagentcoreGatewayTargetMcp {
  const BedrockagentcoreGatewayTargetMcp();

  /// Sets `api_gateway`.
  const factory BedrockagentcoreGatewayTargetMcp.apiGateway(
    List<BedrockagentcoreGatewayTargetApiGateway> apiGateway,
  ) = BedrockagentcoreGatewayTargetMcpApiGateway;

  /// Sets `connector`.
  const factory BedrockagentcoreGatewayTargetMcp.connector(
    List<BedrockagentcoreGatewayTargetMcpConnector> connector,
  ) = BedrockagentcoreGatewayTargetMcpConnectorChoice;

  /// Sets `lambda`.
  const factory BedrockagentcoreGatewayTargetMcp.lambda(
    List<BedrockagentcoreGatewayTargetLambda> lambda,
  ) = BedrockagentcoreGatewayTargetMcpLambda;

  /// Sets `mcp_server`.
  const factory BedrockagentcoreGatewayTargetMcp.mcpServer(
    List<BedrockagentcoreGatewayTargetMcpServer> mcpServer,
  ) = BedrockagentcoreGatewayTargetMcpServerChoice;

  /// Sets `open_api_schema`.
  const factory BedrockagentcoreGatewayTargetMcp.openApiSchema(
    List<BedrockagentcoreGatewayTargetOpenApiSchema> openApiSchema,
  ) = BedrockagentcoreGatewayTargetMcpOpenApiSchema;

  /// Sets `smithy_model`.
  const factory BedrockagentcoreGatewayTargetMcp.smithyModel(
    List<BedrockagentcoreGatewayTargetSmithyModel> smithyModel,
  ) = BedrockagentcoreGatewayTargetMcpSmithyModel;

  /// The Terraform argument this choice sets.
  @internal
  String get blockKey;

  @internal
  Map<String, Object?> encode();
}

/// The [BedrockagentcoreGatewayTargetMcp.apiGateway] choice: sets `api_gateway`.
final class BedrockagentcoreGatewayTargetMcpApiGateway
    extends BedrockagentcoreGatewayTargetMcp {
  const BedrockagentcoreGatewayTargetMcpApiGateway(this.apiGateway);

  final List<BedrockagentcoreGatewayTargetApiGateway> apiGateway;

  @internal
  @override
  String get blockKey => 'api_gateway';

  @internal
  @override
  Map<String, Object?> encode() => {
    'api_gateway': [for (final e in apiGateway) e.encode()],
  };
}

/// The [BedrockagentcoreGatewayTargetMcp.connector] choice: sets `connector`.
final class BedrockagentcoreGatewayTargetMcpConnectorChoice
    extends BedrockagentcoreGatewayTargetMcp {
  const BedrockagentcoreGatewayTargetMcpConnectorChoice(this.connector);

  final List<BedrockagentcoreGatewayTargetMcpConnector> connector;

  @internal
  @override
  String get blockKey => 'connector';

  @internal
  @override
  Map<String, Object?> encode() => {
    'connector': [for (final e in connector) e.encode()],
  };
}

/// The [BedrockagentcoreGatewayTargetMcp.lambda] choice: sets `lambda`.
final class BedrockagentcoreGatewayTargetMcpLambda
    extends BedrockagentcoreGatewayTargetMcp {
  const BedrockagentcoreGatewayTargetMcpLambda(this.lambda);

  final List<BedrockagentcoreGatewayTargetLambda> lambda;

  @internal
  @override
  String get blockKey => 'lambda';

  @internal
  @override
  Map<String, Object?> encode() => {
    'lambda': [for (final e in lambda) e.encode()],
  };
}

/// The [BedrockagentcoreGatewayTargetMcp.mcpServer] choice: sets `mcp_server`.
final class BedrockagentcoreGatewayTargetMcpServerChoice
    extends BedrockagentcoreGatewayTargetMcp {
  const BedrockagentcoreGatewayTargetMcpServerChoice(this.mcpServer);

  final List<BedrockagentcoreGatewayTargetMcpServer> mcpServer;

  @internal
  @override
  String get blockKey => 'mcp_server';

  @internal
  @override
  Map<String, Object?> encode() => {
    'mcp_server': [for (final e in mcpServer) e.encode()],
  };
}

/// The [BedrockagentcoreGatewayTargetMcp.openApiSchema] choice: sets `open_api_schema`.
final class BedrockagentcoreGatewayTargetMcpOpenApiSchema
    extends BedrockagentcoreGatewayTargetMcp {
  const BedrockagentcoreGatewayTargetMcpOpenApiSchema(this.openApiSchema);

  final List<BedrockagentcoreGatewayTargetOpenApiSchema> openApiSchema;

  @internal
  @override
  String get blockKey => 'open_api_schema';

  @internal
  @override
  Map<String, Object?> encode() => {
    'open_api_schema': [for (final e in openApiSchema) e.encode()],
  };
}

/// The [BedrockagentcoreGatewayTargetMcp.smithyModel] choice: sets `smithy_model`.
final class BedrockagentcoreGatewayTargetMcpSmithyModel
    extends BedrockagentcoreGatewayTargetMcp {
  const BedrockagentcoreGatewayTargetMcpSmithyModel(this.smithyModel);

  final List<BedrockagentcoreGatewayTargetSmithyModel> smithyModel;

  @internal
  @override
  String get blockKey => 'smithy_model';

  @internal
  @override
  Map<String, Object?> encode() => {
    'smithy_model': [for (final e in smithyModel) e.encode()],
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

/// Exactly one of `inline_payload`, `s3` on the `target_configuration.mcp.lambda.tool_schema` block of `aws_bedrockagentcore_gateway_target`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.inlinePayload(...)`.
sealed class BedrockagentcoreGatewayTargetToolSchema {
  const BedrockagentcoreGatewayTargetToolSchema();

  /// Sets `inline_payload`.
  const factory BedrockagentcoreGatewayTargetToolSchema.inlinePayload(
    List<BedrockagentcoreGatewayTargetToolSchemaInlinePayload> inlinePayload,
  ) = BedrockagentcoreGatewayTargetToolSchemaInlinePayloadChoice;

  /// Sets `s3`.
  const factory BedrockagentcoreGatewayTargetToolSchema.s3(
    List<BedrockagentcoreGatewayTargetS3> s3,
  ) = BedrockagentcoreGatewayTargetToolSchemaS3;

  /// The Terraform argument this choice sets.
  @internal
  String get blockKey;

  @internal
  Map<String, Object?> encode();
}

/// The [BedrockagentcoreGatewayTargetToolSchema.inlinePayload] choice: sets `inline_payload`.
final class BedrockagentcoreGatewayTargetToolSchemaInlinePayloadChoice
    extends BedrockagentcoreGatewayTargetToolSchema {
  const BedrockagentcoreGatewayTargetToolSchemaInlinePayloadChoice(
    this.inlinePayload,
  );

  final List<BedrockagentcoreGatewayTargetToolSchemaInlinePayload>
  inlinePayload;

  @internal
  @override
  String get blockKey => 'inline_payload';

  @internal
  @override
  Map<String, Object?> encode() => {
    'inline_payload': [for (final e in inlinePayload) e.encode()],
  };
}

/// The [BedrockagentcoreGatewayTargetToolSchema.s3] choice: sets `s3`.
final class BedrockagentcoreGatewayTargetToolSchemaS3
    extends BedrockagentcoreGatewayTargetToolSchema {
  const BedrockagentcoreGatewayTargetToolSchemaS3(this.s3);

  final List<BedrockagentcoreGatewayTargetS3> s3;

  @internal
  @override
  String get blockKey => 's3';

  @internal
  @override
  Map<String, Object?> encode() => {
    's3': [for (final e in s3) e.encode()],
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
    this.nestedSchema,
  });

  final TfArg<String>? description;

  final BedrockagentcoreGatewayTargetType type;

  final BedrockagentcoreGatewayTargetInputSchemaNestedSchema? nestedSchema;

  @internal
  Map<String, Object?> encode() => {
    'description': ?description?.toTfJson(),
    'type': type.toTfJson(),
    ...?nestedSchema?.encode(),
  };
}

/// At most one of `items`, `property` on the `target_configuration.mcp.lambda.tool_schema.inline_payload.input_schema` block of `aws_bedrockagentcore_gateway_target`: the provider rejects
/// more than one, so each variant sets one of them and a
/// null choice sets none.
///
/// Pick one with a dot shorthand: `.items(...)`.
sealed class BedrockagentcoreGatewayTargetInputSchemaNestedSchema {
  const BedrockagentcoreGatewayTargetInputSchemaNestedSchema();

  /// Sets `items`.
  const factory BedrockagentcoreGatewayTargetInputSchemaNestedSchema.items(
    List<BedrockagentcoreGatewayTargetItems> items,
  ) = BedrockagentcoreGatewayTargetInputSchemaNestedSchemaItems;

  /// Sets `property`.
  const factory BedrockagentcoreGatewayTargetInputSchemaNestedSchema.property(
    List<BedrockagentcoreGatewayTargetProperty> property,
  ) = BedrockagentcoreGatewayTargetInputSchemaNestedSchemaProperty;

  /// The Terraform argument this choice sets.
  @internal
  String get blockKey;

  @internal
  Map<String, Object?> encode();
}

/// The [BedrockagentcoreGatewayTargetInputSchemaNestedSchema.items] choice: sets `items`.
final class BedrockagentcoreGatewayTargetInputSchemaNestedSchemaItems
    extends BedrockagentcoreGatewayTargetInputSchemaNestedSchema {
  const BedrockagentcoreGatewayTargetInputSchemaNestedSchemaItems(this.items);

  final List<BedrockagentcoreGatewayTargetItems> items;

  @internal
  @override
  String get blockKey => 'items';

  @internal
  @override
  Map<String, Object?> encode() => {
    'items': [for (final e in items) e.encode()],
  };
}

/// The [BedrockagentcoreGatewayTargetInputSchemaNestedSchema.property] choice: sets `property`.
final class BedrockagentcoreGatewayTargetInputSchemaNestedSchemaProperty
    extends BedrockagentcoreGatewayTargetInputSchemaNestedSchema {
  const BedrockagentcoreGatewayTargetInputSchemaNestedSchemaProperty(
    this.property,
  );

  final List<BedrockagentcoreGatewayTargetProperty> property;

  @internal
  @override
  String get blockKey => 'property';

  @internal
  @override
  Map<String, Object?> encode() => {
    'property': [for (final e in property) e.encode()],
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
    this.nestedSchema,
  });

  final TfArg<String>? description;

  final BedrockagentcoreGatewayTargetType type;

  final BedrockagentcoreGatewayTargetItemsNestedSchema? nestedSchema;

  @internal
  Map<String, Object?> encode() => {
    'description': ?description?.toTfJson(),
    'type': type.toTfJson(),
    ...?nestedSchema?.encode(),
  };
}

/// At most one of `items`, `property` on the `target_configuration.mcp.lambda.tool_schema.inline_payload.input_schema.items` block of `aws_bedrockagentcore_gateway_target`: the provider rejects
/// more than one, so each variant sets one of them and a
/// null choice sets none.
///
/// Pick one with a dot shorthand: `.items(...)`.
sealed class BedrockagentcoreGatewayTargetItemsNestedSchema {
  const BedrockagentcoreGatewayTargetItemsNestedSchema();

  /// Sets `items`.
  const factory BedrockagentcoreGatewayTargetItemsNestedSchema.items(
    List<BedrockagentcoreGatewayTargetItemsItems> items,
  ) = BedrockagentcoreGatewayTargetItemsNestedSchemaItems;

  /// Sets `property`.
  const factory BedrockagentcoreGatewayTargetItemsNestedSchema.property(
    List<BedrockagentcoreGatewayTargetItemsProperty> property,
  ) = BedrockagentcoreGatewayTargetItemsNestedSchemaProperty;

  /// The Terraform argument this choice sets.
  @internal
  String get blockKey;

  @internal
  Map<String, Object?> encode();
}

/// The [BedrockagentcoreGatewayTargetItemsNestedSchema.items] choice: sets `items`.
final class BedrockagentcoreGatewayTargetItemsNestedSchemaItems
    extends BedrockagentcoreGatewayTargetItemsNestedSchema {
  const BedrockagentcoreGatewayTargetItemsNestedSchemaItems(this.items);

  final List<BedrockagentcoreGatewayTargetItemsItems> items;

  @internal
  @override
  String get blockKey => 'items';

  @internal
  @override
  Map<String, Object?> encode() => {
    'items': [for (final e in items) e.encode()],
  };
}

/// The [BedrockagentcoreGatewayTargetItemsNestedSchema.property] choice: sets `property`.
final class BedrockagentcoreGatewayTargetItemsNestedSchemaProperty
    extends BedrockagentcoreGatewayTargetItemsNestedSchema {
  const BedrockagentcoreGatewayTargetItemsNestedSchemaProperty(this.property);

  final List<BedrockagentcoreGatewayTargetItemsProperty> property;

  @internal
  @override
  String get blockKey => 'property';

  @internal
  @override
  Map<String, Object?> encode() => {
    'property': [for (final e in property) e.encode()],
  };
}

/// Typed helper for the `target_configuration.mcp.lambda.tool_schema.inline_payload.input_schema.items.items` block of
/// `aws_bedrockagentcore_gateway_target` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class BedrockagentcoreGatewayTargetItemsItems {
  const BedrockagentcoreGatewayTargetItemsItems({
    this.description,
    this.json,
    required this.type,
  });

  final TfArg<String>? description;

  final BedrockagentcoreGatewayTargetItemsJson? json;

  final BedrockagentcoreGatewayTargetType type;

  @internal
  Map<String, Object?> encode() => {
    'description': ?description?.toTfJson(),
    ...?json?.encode(),
    'type': type.toTfJson(),
  };
}

/// At most one of `items_json`, `properties_json` on the `target_configuration.mcp.lambda.tool_schema.inline_payload.input_schema.items.items` block of `aws_bedrockagentcore_gateway_target`: the provider rejects
/// more than one, so each variant sets one of them and a
/// null choice sets none.
///
/// Pick one with a dot shorthand: `.itemsJson(...)`.
sealed class BedrockagentcoreGatewayTargetItemsJson {
  const BedrockagentcoreGatewayTargetItemsJson();

  /// Sets `items_json`.
  const factory BedrockagentcoreGatewayTargetItemsJson.itemsJson(
    TfArg<String> itemsJson,
  ) = BedrockagentcoreGatewayTargetItemsJsonChoice;

  /// Sets `properties_json`.
  const factory BedrockagentcoreGatewayTargetItemsJson.propertiesJson(
    TfArg<String> propertiesJson,
  ) = BedrockagentcoreGatewayTargetItemsPropertiesJson;

  /// The Terraform argument this choice sets.
  @internal
  String get blockKey;

  @internal
  Map<String, Object?> encode();
}

/// The [BedrockagentcoreGatewayTargetItemsJson.itemsJson] choice: sets `items_json`.
final class BedrockagentcoreGatewayTargetItemsJsonChoice
    extends BedrockagentcoreGatewayTargetItemsJson {
  const BedrockagentcoreGatewayTargetItemsJsonChoice(this.itemsJson);

  final TfArg<String> itemsJson;

  @internal
  @override
  String get blockKey => 'items_json';

  @internal
  @override
  Map<String, Object?> encode() => {'items_json': itemsJson.toTfJson()};
}

/// The [BedrockagentcoreGatewayTargetItemsJson.propertiesJson] choice: sets `properties_json`.
final class BedrockagentcoreGatewayTargetItemsPropertiesJson
    extends BedrockagentcoreGatewayTargetItemsJson {
  const BedrockagentcoreGatewayTargetItemsPropertiesJson(this.propertiesJson);

  final TfArg<String> propertiesJson;

  @internal
  @override
  String get blockKey => 'properties_json';

  @internal
  @override
  Map<String, Object?> encode() => {
    'properties_json': propertiesJson.toTfJson(),
  };
}

/// Typed helper for the `target_configuration.mcp.lambda.tool_schema.inline_payload.input_schema.items.property` block of
/// `aws_bedrockagentcore_gateway_target` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class BedrockagentcoreGatewayTargetItemsProperty {
  const BedrockagentcoreGatewayTargetItemsProperty({
    this.description,
    this.json,
    required this.name,
    this.required,
    required this.type,
  });

  final TfArg<String>? description;

  final BedrockagentcoreGatewayTargetPropertyJson? json;

  final TfArg<String> name;

  final TfArg<bool>? required;

  final BedrockagentcoreGatewayTargetType type;

  @internal
  Map<String, Object?> encode() => {
    'description': ?description?.toTfJson(),
    ...?json?.encode(),
    'name': name.toTfJson(),
    'required': ?required?.toTfJson(),
    'type': type.toTfJson(),
  };
}

/// At most one of `items_json`, `properties_json` on the `target_configuration.mcp.lambda.tool_schema.inline_payload.input_schema.items.property` block of `aws_bedrockagentcore_gateway_target`: the provider rejects
/// more than one, so each variant sets one of them and a
/// null choice sets none.
///
/// Pick one with a dot shorthand: `.itemsJson(...)`.
sealed class BedrockagentcoreGatewayTargetPropertyJson {
  const BedrockagentcoreGatewayTargetPropertyJson();

  /// Sets `items_json`.
  const factory BedrockagentcoreGatewayTargetPropertyJson.itemsJson(
    TfArg<String> itemsJson,
  ) = BedrockagentcoreGatewayTargetPropertyItemsJson;

  /// Sets `properties_json`.
  const factory BedrockagentcoreGatewayTargetPropertyJson.propertiesJson(
    TfArg<String> propertiesJson,
  ) = BedrockagentcoreGatewayTargetPropertyPropertiesJson;

  /// The Terraform argument this choice sets.
  @internal
  String get blockKey;

  @internal
  Map<String, Object?> encode();
}

/// The [BedrockagentcoreGatewayTargetPropertyJson.itemsJson] choice: sets `items_json`.
final class BedrockagentcoreGatewayTargetPropertyItemsJson
    extends BedrockagentcoreGatewayTargetPropertyJson {
  const BedrockagentcoreGatewayTargetPropertyItemsJson(this.itemsJson);

  final TfArg<String> itemsJson;

  @internal
  @override
  String get blockKey => 'items_json';

  @internal
  @override
  Map<String, Object?> encode() => {'items_json': itemsJson.toTfJson()};
}

/// The [BedrockagentcoreGatewayTargetPropertyJson.propertiesJson] choice: sets `properties_json`.
final class BedrockagentcoreGatewayTargetPropertyPropertiesJson
    extends BedrockagentcoreGatewayTargetPropertyJson {
  const BedrockagentcoreGatewayTargetPropertyPropertiesJson(
    this.propertiesJson,
  );

  final TfArg<String> propertiesJson;

  @internal
  @override
  String get blockKey => 'properties_json';

  @internal
  @override
  Map<String, Object?> encode() => {
    'properties_json': propertiesJson.toTfJson(),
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
    this.nestedSchema,
  });

  final TfArg<String>? description;

  final TfArg<String> name;

  final TfArg<bool>? required;

  final BedrockagentcoreGatewayTargetType type;

  final BedrockagentcoreGatewayTargetPropertyNestedSchema? nestedSchema;

  @internal
  Map<String, Object?> encode() => {
    'description': ?description?.toTfJson(),
    'name': name.toTfJson(),
    'required': ?required?.toTfJson(),
    'type': type.toTfJson(),
    ...?nestedSchema?.encode(),
  };
}

/// At most one of `items`, `property` on the `target_configuration.mcp.lambda.tool_schema.inline_payload.input_schema.property` block of `aws_bedrockagentcore_gateway_target`: the provider rejects
/// more than one, so each variant sets one of them and a
/// null choice sets none.
///
/// Pick one with a dot shorthand: `.items(...)`.
sealed class BedrockagentcoreGatewayTargetPropertyNestedSchema {
  const BedrockagentcoreGatewayTargetPropertyNestedSchema();

  /// Sets `items`.
  const factory BedrockagentcoreGatewayTargetPropertyNestedSchema.items(
    List<BedrockagentcoreGatewayTargetPropertyItems> items,
  ) = BedrockagentcoreGatewayTargetPropertyNestedSchemaItems;

  /// Sets `property`.
  const factory BedrockagentcoreGatewayTargetPropertyNestedSchema.property(
    List<BedrockagentcoreGatewayTargetItemsProperty> property,
  ) = BedrockagentcoreGatewayTargetPropertyNestedSchemaProperty;

  /// The Terraform argument this choice sets.
  @internal
  String get blockKey;

  @internal
  Map<String, Object?> encode();
}

/// The [BedrockagentcoreGatewayTargetPropertyNestedSchema.items] choice: sets `items`.
final class BedrockagentcoreGatewayTargetPropertyNestedSchemaItems
    extends BedrockagentcoreGatewayTargetPropertyNestedSchema {
  const BedrockagentcoreGatewayTargetPropertyNestedSchemaItems(this.items);

  final List<BedrockagentcoreGatewayTargetPropertyItems> items;

  @internal
  @override
  String get blockKey => 'items';

  @internal
  @override
  Map<String, Object?> encode() => {
    'items': [for (final e in items) e.encode()],
  };
}

/// The [BedrockagentcoreGatewayTargetPropertyNestedSchema.property] choice: sets `property`.
final class BedrockagentcoreGatewayTargetPropertyNestedSchemaProperty
    extends BedrockagentcoreGatewayTargetPropertyNestedSchema {
  const BedrockagentcoreGatewayTargetPropertyNestedSchemaProperty(
    this.property,
  );

  final List<BedrockagentcoreGatewayTargetItemsProperty> property;

  @internal
  @override
  String get blockKey => 'property';

  @internal
  @override
  Map<String, Object?> encode() => {
    'property': [for (final e in property) e.encode()],
  };
}

/// Typed helper for the `target_configuration.mcp.lambda.tool_schema.inline_payload.input_schema.property.items` block of
/// `aws_bedrockagentcore_gateway_target` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class BedrockagentcoreGatewayTargetPropertyItems {
  const BedrockagentcoreGatewayTargetPropertyItems({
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

/// Typed helper for the `target_configuration.mcp.lambda.tool_schema.inline_payload.output_schema` block of
/// `aws_bedrockagentcore_gateway_target` (derived from provider schema).
@immutable
final class BedrockagentcoreGatewayTargetOutputSchema {
  const BedrockagentcoreGatewayTargetOutputSchema({
    this.description,
    required this.type,
    this.nestedSchema,
  });

  final TfArg<String>? description;

  final BedrockagentcoreGatewayTargetType type;

  final BedrockagentcoreGatewayTargetOutputSchemaNestedSchema? nestedSchema;

  @internal
  Map<String, Object?> encode() => {
    'description': ?description?.toTfJson(),
    'type': type.toTfJson(),
    ...?nestedSchema?.encode(),
  };
}

/// At most one of `items`, `property` on the `target_configuration.mcp.lambda.tool_schema.inline_payload.output_schema` block of `aws_bedrockagentcore_gateway_target`: the provider rejects
/// more than one, so each variant sets one of them and a
/// null choice sets none.
///
/// Pick one with a dot shorthand: `.items(...)`.
sealed class BedrockagentcoreGatewayTargetOutputSchemaNestedSchema {
  const BedrockagentcoreGatewayTargetOutputSchemaNestedSchema();

  /// Sets `items`.
  const factory BedrockagentcoreGatewayTargetOutputSchemaNestedSchema.items(
    List<BedrockagentcoreGatewayTargetItems> items,
  ) = BedrockagentcoreGatewayTargetOutputSchemaNestedSchemaItems;

  /// Sets `property`.
  const factory BedrockagentcoreGatewayTargetOutputSchemaNestedSchema.property(
    List<BedrockagentcoreGatewayTargetProperty> property,
  ) = BedrockagentcoreGatewayTargetOutputSchemaNestedSchemaProperty;

  /// The Terraform argument this choice sets.
  @internal
  String get blockKey;

  @internal
  Map<String, Object?> encode();
}

/// The [BedrockagentcoreGatewayTargetOutputSchemaNestedSchema.items] choice: sets `items`.
final class BedrockagentcoreGatewayTargetOutputSchemaNestedSchemaItems
    extends BedrockagentcoreGatewayTargetOutputSchemaNestedSchema {
  const BedrockagentcoreGatewayTargetOutputSchemaNestedSchemaItems(this.items);

  final List<BedrockagentcoreGatewayTargetItems> items;

  @internal
  @override
  String get blockKey => 'items';

  @internal
  @override
  Map<String, Object?> encode() => {
    'items': [for (final e in items) e.encode()],
  };
}

/// The [BedrockagentcoreGatewayTargetOutputSchemaNestedSchema.property] choice: sets `property`.
final class BedrockagentcoreGatewayTargetOutputSchemaNestedSchemaProperty
    extends BedrockagentcoreGatewayTargetOutputSchemaNestedSchema {
  const BedrockagentcoreGatewayTargetOutputSchemaNestedSchemaProperty(
    this.property,
  );

  final List<BedrockagentcoreGatewayTargetProperty> property;

  @internal
  @override
  String get blockKey => 'property';

  @internal
  @override
  Map<String, Object?> encode() => {
    'property': [for (final e in property) e.encode()],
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

/// Exactly one of `inline_payload`, `s3` on the `target_configuration.mcp.mcp_server.mcp_tool_schema` block of `aws_bedrockagentcore_gateway_target`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.inlinePayload(...)`.
sealed class BedrockagentcoreGatewayTargetMcpToolSchema {
  const BedrockagentcoreGatewayTargetMcpToolSchema();

  /// Sets `inline_payload`.
  const factory BedrockagentcoreGatewayTargetMcpToolSchema.inlinePayload(
    List<BedrockagentcoreGatewayTargetInlinePayload> inlinePayload,
  ) = BedrockagentcoreGatewayTargetMcpToolSchemaInlinePayload;

  /// Sets `s3`.
  const factory BedrockagentcoreGatewayTargetMcpToolSchema.s3(
    List<BedrockagentcoreGatewayTargetMcpToolSchemaS3> s3,
  ) = BedrockagentcoreGatewayTargetMcpToolSchemaS3Choice;

  /// The Terraform argument this choice sets.
  @internal
  String get blockKey;

  @internal
  Map<String, Object?> encode();
}

/// The [BedrockagentcoreGatewayTargetMcpToolSchema.inlinePayload] choice: sets `inline_payload`.
final class BedrockagentcoreGatewayTargetMcpToolSchemaInlinePayload
    extends BedrockagentcoreGatewayTargetMcpToolSchema {
  const BedrockagentcoreGatewayTargetMcpToolSchemaInlinePayload(
    this.inlinePayload,
  );

  final List<BedrockagentcoreGatewayTargetInlinePayload> inlinePayload;

  @internal
  @override
  String get blockKey => 'inline_payload';

  @internal
  @override
  Map<String, Object?> encode() => {
    'inline_payload': [for (final e in inlinePayload) e.encode()],
  };
}

/// The [BedrockagentcoreGatewayTargetMcpToolSchema.s3] choice: sets `s3`.
final class BedrockagentcoreGatewayTargetMcpToolSchemaS3Choice
    extends BedrockagentcoreGatewayTargetMcpToolSchema {
  const BedrockagentcoreGatewayTargetMcpToolSchemaS3Choice(this.s3);

  final List<BedrockagentcoreGatewayTargetMcpToolSchemaS3> s3;

  @internal
  @override
  String get blockKey => 's3';

  @internal
  @override
  Map<String, Object?> encode() => {
    's3': [for (final e in s3) e.encode()],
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

/// Exactly one of `inline_payload`, `s3` on the `target_configuration.mcp.open_api_schema` block of `aws_bedrockagentcore_gateway_target`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.inlinePayload(...)`.
sealed class BedrockagentcoreGatewayTargetOpenApiSchema {
  const BedrockagentcoreGatewayTargetOpenApiSchema();

  /// Sets `inline_payload`.
  const factory BedrockagentcoreGatewayTargetOpenApiSchema.inlinePayload(
    List<BedrockagentcoreGatewayTargetInlinePayload> inlinePayload,
  ) = BedrockagentcoreGatewayTargetOpenApiSchemaInlinePayload;

  /// Sets `s3`.
  const factory BedrockagentcoreGatewayTargetOpenApiSchema.s3(
    List<BedrockagentcoreGatewayTargetS3> s3,
  ) = BedrockagentcoreGatewayTargetOpenApiSchemaS3;

  /// The Terraform argument this choice sets.
  @internal
  String get blockKey;

  @internal
  Map<String, Object?> encode();
}

/// The [BedrockagentcoreGatewayTargetOpenApiSchema.inlinePayload] choice: sets `inline_payload`.
final class BedrockagentcoreGatewayTargetOpenApiSchemaInlinePayload
    extends BedrockagentcoreGatewayTargetOpenApiSchema {
  const BedrockagentcoreGatewayTargetOpenApiSchemaInlinePayload(
    this.inlinePayload,
  );

  final List<BedrockagentcoreGatewayTargetInlinePayload> inlinePayload;

  @internal
  @override
  String get blockKey => 'inline_payload';

  @internal
  @override
  Map<String, Object?> encode() => {
    'inline_payload': [for (final e in inlinePayload) e.encode()],
  };
}

/// The [BedrockagentcoreGatewayTargetOpenApiSchema.s3] choice: sets `s3`.
final class BedrockagentcoreGatewayTargetOpenApiSchemaS3
    extends BedrockagentcoreGatewayTargetOpenApiSchema {
  const BedrockagentcoreGatewayTargetOpenApiSchemaS3(this.s3);

  final List<BedrockagentcoreGatewayTargetS3> s3;

  @internal
  @override
  String get blockKey => 's3';

  @internal
  @override
  Map<String, Object?> encode() => {
    's3': [for (final e in s3) e.encode()],
  };
}

/// Exactly one of `inline_payload`, `s3` on the `target_configuration.mcp.smithy_model` block of `aws_bedrockagentcore_gateway_target`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.inlinePayload(...)`.
sealed class BedrockagentcoreGatewayTargetSmithyModel {
  const BedrockagentcoreGatewayTargetSmithyModel();

  /// Sets `inline_payload`.
  const factory BedrockagentcoreGatewayTargetSmithyModel.inlinePayload(
    List<BedrockagentcoreGatewayTargetInlinePayload> inlinePayload,
  ) = BedrockagentcoreGatewayTargetSmithyModelInlinePayload;

  /// Sets `s3`.
  const factory BedrockagentcoreGatewayTargetSmithyModel.s3(
    List<BedrockagentcoreGatewayTargetS3> s3,
  ) = BedrockagentcoreGatewayTargetSmithyModelS3;

  /// The Terraform argument this choice sets.
  @internal
  String get blockKey;

  @internal
  Map<String, Object?> encode();
}

/// The [BedrockagentcoreGatewayTargetSmithyModel.inlinePayload] choice: sets `inline_payload`.
final class BedrockagentcoreGatewayTargetSmithyModelInlinePayload
    extends BedrockagentcoreGatewayTargetSmithyModel {
  const BedrockagentcoreGatewayTargetSmithyModelInlinePayload(
    this.inlinePayload,
  );

  final List<BedrockagentcoreGatewayTargetInlinePayload> inlinePayload;

  @internal
  @override
  String get blockKey => 'inline_payload';

  @internal
  @override
  Map<String, Object?> encode() => {
    'inline_payload': [for (final e in inlinePayload) e.encode()],
  };
}

/// The [BedrockagentcoreGatewayTargetSmithyModel.s3] choice: sets `s3`.
final class BedrockagentcoreGatewayTargetSmithyModelS3
    extends BedrockagentcoreGatewayTargetSmithyModel {
  const BedrockagentcoreGatewayTargetSmithyModelS3(this.s3);

  final List<BedrockagentcoreGatewayTargetS3> s3;

  @internal
  @override
  String get blockKey => 's3';

  @internal
  @override
  Map<String, Object?> encode() => {
    's3': [for (final e in s3) e.encode()],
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
