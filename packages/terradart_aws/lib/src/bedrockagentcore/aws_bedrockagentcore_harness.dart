// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../bedrockagentcore/aws_bedrockagentcore_browser.dart'
    show AwsBedrockagentcoreBrowser;
import '../bedrockagentcore/aws_bedrockagentcore_code_interpreter.dart'
    show AwsBedrockagentcoreCodeInterpreter;
import '../bedrockagentcore/aws_bedrockagentcore_gateway.dart'
    show AwsBedrockagentcoreGateway;
import '../bedrockagentcore/aws_bedrockagentcore_memory.dart'
    show AwsBedrockagentcoreMemory;
import '../bedrockagentcore/aws_bedrockagentcore_workload_identity.dart'
    show AwsBedrockagentcoreWorkloadIdentity;
import '../ec2/aws_security_group.dart' show AwsSecurityGroup;
import '../ec2/aws_subnet.dart' show AwsSubnet;
import '../efs/aws_efs_access_point.dart' show AwsEfsAccessPoint;
import '../iam/aws_iam_role.dart' show AwsIamRole;
import '../kms/aws_kms_key.dart' show AwsKmsKey;
import '../s3files/aws_s3files_access_point.dart' show AwsS3filesAccessPoint;

/// Sensitive field paths for `aws_bedrockagentcore_harness`.
const Set<String> _awsBedrockagentcoreHarnessSensitive = <String>{
  'environment_variables',
  'system_prompt.text',
  'tool.config.inline_function.input_schema',
  'tool.config.remote_mcp.headers',
  'tool.config.remote_mcp.url',
};

/// Typed helper for the `authorizer_configuration` block of
/// `aws_bedrockagentcore_harness` (derived from provider schema).
@immutable
final class BedrockagentcoreHarnessAuthorizerConfiguration {
  const BedrockagentcoreHarnessAuthorizerConfiguration({
    this.customJwtAuthorizer,
  });

  final List<BedrockagentcoreHarnessCustomJwtAuthorizer>? customJwtAuthorizer;

  @internal
  Map<String, Object?> encode() => {
    if (customJwtAuthorizer != null)
      'custom_jwt_authorizer': [
        for (final e in customJwtAuthorizer!) e.encode(),
      ],
  };
}

/// Typed helper for the `authorizer_configuration.custom_jwt_authorizer` block of
/// `aws_bedrockagentcore_harness` (derived from provider schema).
@immutable
final class BedrockagentcoreHarnessCustomJwtAuthorizer {
  const BedrockagentcoreHarnessCustomJwtAuthorizer({
    this.allowedAudience,
    this.allowedClients,
    this.allowedScopes,
    required this.discoveryUrl,
    this.allowedWorkloadConfiguration,
    this.customClaim,
    this.privateEndpoint,
    this.privateEndpointOverrides,
  });

  final TfArg<List<String>>? allowedAudience;

  final TfArg<List<String>>? allowedClients;

  final TfArg<List<String>>? allowedScopes;

  final TfArg<String> discoveryUrl;

  final List<BedrockagentcoreHarnessAllowedWorkloadConfiguration>?
  allowedWorkloadConfiguration;

  final List<BedrockagentcoreHarnessCustomClaim>? customClaim;

  final List<BedrockagentcoreHarnessPrivateEndpoint>? privateEndpoint;

  final List<BedrockagentcoreHarnessPrivateEndpointOverrides>?
  privateEndpointOverrides;

  @internal
  Map<String, Object?> encode() => {
    'allowed_audience': ?allowedAudience?.toTfJson(),
    'allowed_clients': ?allowedClients?.toTfJson(),
    'allowed_scopes': ?allowedScopes?.toTfJson(),
    'discovery_url': discoveryUrl.toTfJson(),
    if (allowedWorkloadConfiguration != null)
      'allowed_workload_configuration': [
        for (final e in allowedWorkloadConfiguration!) e.encode(),
      ],
    if (customClaim != null)
      'custom_claim': [for (final e in customClaim!) e.encode()],
    if (privateEndpoint != null)
      'private_endpoint': [for (final e in privateEndpoint!) e.encode()],
    if (privateEndpointOverrides != null)
      'private_endpoint_overrides': [
        for (final e in privateEndpointOverrides!) e.encode(),
      ],
  };
}

/// Typed helper for the `authorizer_configuration.custom_jwt_authorizer.allowed_workload_configuration` block of
/// `aws_bedrockagentcore_harness` (derived from provider schema).
@immutable
final class BedrockagentcoreHarnessAllowedWorkloadConfiguration {
  const BedrockagentcoreHarnessAllowedWorkloadConfiguration({
    this.workloadIdentities,
    this.hostingEnvironment,
  });

  final List<RefTo<AwsBedrockagentcoreWorkloadIdentity>>? workloadIdentities;

  final List<BedrockagentcoreHarnessHostingEnvironment>? hostingEnvironment;

  @internal
  Map<String, Object?> encode() => {
    'workload_identities': ?workloadIdentities?.encodeAs('name').toTfJson(),
    if (hostingEnvironment != null)
      'hosting_environment': [for (final e in hostingEnvironment!) e.encode()],
  };
}

/// Typed helper for the `authorizer_configuration.custom_jwt_authorizer.allowed_workload_configuration.hosting_environment` block of
/// `aws_bedrockagentcore_harness` (derived from provider schema).
@immutable
final class BedrockagentcoreHarnessHostingEnvironment {
  const BedrockagentcoreHarnessHostingEnvironment({required this.arn});

  final TfArg<String> arn;

  @internal
  Map<String, Object?> encode() => {'arn': arn.toTfJson()};
}

/// Typed helper for the `authorizer_configuration.custom_jwt_authorizer.custom_claim` block of
/// `aws_bedrockagentcore_harness` (derived from provider schema).
@immutable
final class BedrockagentcoreHarnessCustomClaim {
  const BedrockagentcoreHarnessCustomClaim({
    required this.inboundTokenClaimName,
    required this.inboundTokenClaimValueType,
    this.authorizingClaimMatchValue,
  });

  final TfArg<String> inboundTokenClaimName;

  final BedrockagentcoreHarnessInboundTokenClaimValueType
  inboundTokenClaimValueType;

  final List<BedrockagentcoreHarnessAuthorizingClaimMatchValue>?
  authorizingClaimMatchValue;

  @internal
  Map<String, Object?> encode() => {
    'inbound_token_claim_name': inboundTokenClaimName.toTfJson(),
    'inbound_token_claim_value_type': inboundTokenClaimValueType.toTfJson(),
    if (authorizingClaimMatchValue != null)
      'authorizing_claim_match_value': [
        for (final e in authorizingClaimMatchValue!) e.encode(),
      ],
  };
}

/// `inbound_token_claim_value_type` — derived from the provider schema description.
extension type const BedrockagentcoreHarnessInboundTokenClaimValueType._(
  TfArg<String> _
)
    implements TfArg<String> {
  BedrockagentcoreHarnessInboundTokenClaimValueType.variable(String name)
    : this._(TfArg.variable(name));
  BedrockagentcoreHarnessInboundTokenClaimValueType.expression(String template)
    : this._(TfArg.expression(template));
  const BedrockagentcoreHarnessInboundTokenClaimValueType.arg(TfArg<String> arg)
    : this._(arg);

  static const string = BedrockagentcoreHarnessInboundTokenClaimValueType._(
    TfArgLiteral('STRING'),
  );
  static const stringArray =
      BedrockagentcoreHarnessInboundTokenClaimValueType._(
        TfArgLiteral('STRING_ARRAY'),
      );

  static const List<BedrockagentcoreHarnessInboundTokenClaimValueType> values =
      [string, stringArray];
}

/// Typed helper for the `authorizer_configuration.custom_jwt_authorizer.custom_claim.authorizing_claim_match_value` block of
/// `aws_bedrockagentcore_harness` (derived from provider schema).
@immutable
final class BedrockagentcoreHarnessAuthorizingClaimMatchValue {
  const BedrockagentcoreHarnessAuthorizingClaimMatchValue({
    required this.claimMatchOperator,
    this.claimMatchValue,
  });

  final BedrockagentcoreHarnessClaimMatchOperator claimMatchOperator;

  final List<BedrockagentcoreHarnessClaimMatchValue>? claimMatchValue;

  @internal
  Map<String, Object?> encode() => {
    'claim_match_operator': claimMatchOperator.toTfJson(),
    if (claimMatchValue != null)
      'claim_match_value': [for (final e in claimMatchValue!) e.encode()],
  };
}

/// `claim_match_operator` — derived from the provider schema description.
extension type const BedrockagentcoreHarnessClaimMatchOperator._(
  TfArg<String> _
)
    implements TfArg<String> {
  BedrockagentcoreHarnessClaimMatchOperator.variable(String name)
    : this._(TfArg.variable(name));
  BedrockagentcoreHarnessClaimMatchOperator.expression(String template)
    : this._(TfArg.expression(template));
  const BedrockagentcoreHarnessClaimMatchOperator.arg(TfArg<String> arg)
    : this._(arg);

  static const equals = BedrockagentcoreHarnessClaimMatchOperator._(
    TfArgLiteral('EQUALS'),
  );
  static const contains = BedrockagentcoreHarnessClaimMatchOperator._(
    TfArgLiteral('CONTAINS'),
  );
  static const containsAny = BedrockagentcoreHarnessClaimMatchOperator._(
    TfArgLiteral('CONTAINS_ANY'),
  );

  static const List<BedrockagentcoreHarnessClaimMatchOperator> values = [
    equals,
    contains,
    containsAny,
  ];
}

/// Typed helper for the `authorizer_configuration.custom_jwt_authorizer.custom_claim.authorizing_claim_match_value.claim_match_value` block of
/// `aws_bedrockagentcore_harness` (derived from provider schema).
@immutable
final class BedrockagentcoreHarnessClaimMatchValue {
  const BedrockagentcoreHarnessClaimMatchValue({
    this.matchValueString,
    this.matchValueStringList,
  });

  final TfArg<String>? matchValueString;

  final TfArg<List<String>>? matchValueStringList;

  @internal
  Map<String, Object?> encode() => {
    'match_value_string': ?matchValueString?.toTfJson(),
    'match_value_string_list': ?matchValueStringList?.toTfJson(),
  };
}

/// Exactly one of `managed_vpc_resource`, `self_managed_lattice_resource` on the `authorizer_configuration.custom_jwt_authorizer.private_endpoint` block of `aws_bedrockagentcore_harness`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.managedVpcResource(...)`.
sealed class BedrockagentcoreHarnessPrivateEndpoint {
  const BedrockagentcoreHarnessPrivateEndpoint();

  /// Sets `managed_vpc_resource`.
  const factory BedrockagentcoreHarnessPrivateEndpoint.managedVpcResource(
    List<BedrockagentcoreHarnessManagedVpcResource> managedVpcResource,
  ) = BedrockagentcoreHarnessPrivateEndpointManagedVpcResource;

  /// Sets `self_managed_lattice_resource`.
  const factory BedrockagentcoreHarnessPrivateEndpoint.selfManagedLatticeResource(
    List<BedrockagentcoreHarnessSelfManagedLatticeResource>
    selfManagedLatticeResource,
  ) = BedrockagentcoreHarnessPrivateEndpointSelfManagedLatticeResource;

  /// The Terraform argument this choice sets.
  @internal
  String get blockKey;

  @internal
  Map<String, Object?> encode();
}

/// The [BedrockagentcoreHarnessPrivateEndpoint.managedVpcResource] choice: sets `managed_vpc_resource`.
final class BedrockagentcoreHarnessPrivateEndpointManagedVpcResource
    extends BedrockagentcoreHarnessPrivateEndpoint {
  const BedrockagentcoreHarnessPrivateEndpointManagedVpcResource(
    this.managedVpcResource,
  );

  final List<BedrockagentcoreHarnessManagedVpcResource> managedVpcResource;

  @internal
  @override
  String get blockKey => 'managed_vpc_resource';

  @internal
  @override
  Map<String, Object?> encode() => {
    'managed_vpc_resource': [for (final e in managedVpcResource) e.encode()],
  };
}

/// The [BedrockagentcoreHarnessPrivateEndpoint.selfManagedLatticeResource] choice: sets `self_managed_lattice_resource`.
final class BedrockagentcoreHarnessPrivateEndpointSelfManagedLatticeResource
    extends BedrockagentcoreHarnessPrivateEndpoint {
  const BedrockagentcoreHarnessPrivateEndpointSelfManagedLatticeResource(
    this.selfManagedLatticeResource,
  );

  final List<BedrockagentcoreHarnessSelfManagedLatticeResource>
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

/// Typed helper for the `authorizer_configuration.custom_jwt_authorizer.private_endpoint.managed_vpc_resource` block of
/// `aws_bedrockagentcore_harness` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class BedrockagentcoreHarnessManagedVpcResource {
  const BedrockagentcoreHarnessManagedVpcResource({
    required this.endpointIpAddressType,
    this.routingDomain,
    this.securityGroupIds,
    required this.subnetIds,
    this.tags,
    required this.vpcIdentifier,
  });

  final BedrockagentcoreHarnessEndpointIpAddressType endpointIpAddressType;

  final TfArg<String>? routingDomain;

  final List<RefTo<AwsSecurityGroup>>? securityGroupIds;

  final List<RefTo<AwsSubnet>> subnetIds;

  final TfArg<Map<String, String>>? tags;

  final TfArg<String> vpcIdentifier;

  @internal
  Map<String, Object?> encode() => {
    'endpoint_ip_address_type': endpointIpAddressType.toTfJson(),
    'routing_domain': ?routingDomain?.toTfJson(),
    'security_group_ids': ?securityGroupIds?.encodeAs('id').toTfJson(),
    'subnet_ids': subnetIds.encodeAs('id').toTfJson(),
    'tags': ?tags?.toTfJson(),
    'vpc_identifier': vpcIdentifier.toTfJson(),
  };
}

/// `endpoint_ip_address_type` — derived from the provider schema description.
extension type const BedrockagentcoreHarnessEndpointIpAddressType._(
  TfArg<String> _
)
    implements TfArg<String> {
  BedrockagentcoreHarnessEndpointIpAddressType.variable(String name)
    : this._(TfArg.variable(name));
  BedrockagentcoreHarnessEndpointIpAddressType.expression(String template)
    : this._(TfArg.expression(template));
  const BedrockagentcoreHarnessEndpointIpAddressType.arg(TfArg<String> arg)
    : this._(arg);

  static const ipv4 = BedrockagentcoreHarnessEndpointIpAddressType._(
    TfArgLiteral('IPV4'),
  );
  static const ipv6 = BedrockagentcoreHarnessEndpointIpAddressType._(
    TfArgLiteral('IPV6'),
  );

  static const List<BedrockagentcoreHarnessEndpointIpAddressType> values = [
    ipv4,
    ipv6,
  ];
}

/// Typed helper for the `authorizer_configuration.custom_jwt_authorizer.private_endpoint.self_managed_lattice_resource` block of
/// `aws_bedrockagentcore_harness` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class BedrockagentcoreHarnessSelfManagedLatticeResource {
  const BedrockagentcoreHarnessSelfManagedLatticeResource({
    this.resourceConfigurationIdentifier,
  });

  final TfArg<String>? resourceConfigurationIdentifier;

  @internal
  Map<String, Object?> encode() => {
    'resource_configuration_identifier': ?resourceConfigurationIdentifier
        ?.toTfJson(),
  };
}

/// Typed helper for the `authorizer_configuration.custom_jwt_authorizer.private_endpoint_overrides` block of
/// `aws_bedrockagentcore_harness` (derived from provider schema).
@immutable
final class BedrockagentcoreHarnessPrivateEndpointOverrides {
  const BedrockagentcoreHarnessPrivateEndpointOverrides({
    required this.domain,
    this.privateEndpoint,
  });

  final TfArg<String> domain;

  final List<BedrockagentcoreHarnessPrivateEndpoint>? privateEndpoint;

  @internal
  Map<String, Object?> encode() => {
    'domain': domain.toTfJson(),
    if (privateEndpoint != null)
      'private_endpoint': [for (final e in privateEndpoint!) e.encode()],
  };
}

/// Typed helper for the `environment` block of
/// `aws_bedrockagentcore_harness` (derived from provider schema).
@immutable
final class BedrockagentcoreHarnessEnvironment {
  const BedrockagentcoreHarnessEnvironment({this.agentcoreRuntimeEnvironment});

  final List<BedrockagentcoreHarnessAgentcoreRuntimeEnvironment>?
  agentcoreRuntimeEnvironment;

  @internal
  Map<String, Object?> encode() => {
    if (agentcoreRuntimeEnvironment != null)
      'agentcore_runtime_environment': [
        for (final e in agentcoreRuntimeEnvironment!) e.encode(),
      ],
  };
}

/// Typed helper for the `environment.agentcore_runtime_environment` block of
/// `aws_bedrockagentcore_harness` (derived from provider schema).
@immutable
final class BedrockagentcoreHarnessAgentcoreRuntimeEnvironment {
  const BedrockagentcoreHarnessAgentcoreRuntimeEnvironment({
    this.lifecycleConfiguration,
    this.filesystemConfiguration,
    this.networkConfiguration,
  });

  final TfArg<List<Object?>>? lifecycleConfiguration;

  final List<BedrockagentcoreHarnessFilesystemConfiguration>?
  filesystemConfiguration;

  final List<BedrockagentcoreHarnessNetworkConfiguration>? networkConfiguration;

  @internal
  Map<String, Object?> encode() => {
    'lifecycle_configuration': ?lifecycleConfiguration?.toTfJson(),
    if (filesystemConfiguration != null)
      'filesystem_configuration': [
        for (final e in filesystemConfiguration!) e.encode(),
      ],
    if (networkConfiguration != null)
      'network_configuration': [
        for (final e in networkConfiguration!) e.encode(),
      ],
  };
}

/// Exactly one of `efs_access_point`, `s3_files_access_point`, `session_storage` on the `environment.agentcore_runtime_environment.filesystem_configuration` block of `aws_bedrockagentcore_harness`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.efsAccessPoint(...)`.
sealed class BedrockagentcoreHarnessFilesystemConfiguration {
  const BedrockagentcoreHarnessFilesystemConfiguration();

  /// Sets `efs_access_point`.
  const factory BedrockagentcoreHarnessFilesystemConfiguration.efsAccessPoint(
    List<BedrockagentcoreHarnessEfsAccessPoint> efsAccessPoint,
  ) = BedrockagentcoreHarnessFilesystemConfigurationEfsAccessPoint;

  /// Sets `s3_files_access_point`.
  const factory BedrockagentcoreHarnessFilesystemConfiguration.s3FilesAccessPoint(
    List<BedrockagentcoreHarnessS3FilesAccessPoint> s3FilesAccessPoint,
  ) = BedrockagentcoreHarnessFilesystemConfigurationS3FilesAccessPoint;

  /// Sets `session_storage`.
  const factory BedrockagentcoreHarnessFilesystemConfiguration.sessionStorage(
    List<BedrockagentcoreHarnessSessionStorage> sessionStorage,
  ) = BedrockagentcoreHarnessFilesystemConfigurationSessionStorage;

  /// The Terraform argument this choice sets.
  @internal
  String get blockKey;

  @internal
  Map<String, Object?> encode();
}

/// The [BedrockagentcoreHarnessFilesystemConfiguration.efsAccessPoint] choice: sets `efs_access_point`.
final class BedrockagentcoreHarnessFilesystemConfigurationEfsAccessPoint
    extends BedrockagentcoreHarnessFilesystemConfiguration {
  const BedrockagentcoreHarnessFilesystemConfigurationEfsAccessPoint(
    this.efsAccessPoint,
  );

  final List<BedrockagentcoreHarnessEfsAccessPoint> efsAccessPoint;

  @internal
  @override
  String get blockKey => 'efs_access_point';

  @internal
  @override
  Map<String, Object?> encode() => {
    'efs_access_point': [for (final e in efsAccessPoint) e.encode()],
  };
}

/// The [BedrockagentcoreHarnessFilesystemConfiguration.s3FilesAccessPoint] choice: sets `s3_files_access_point`.
final class BedrockagentcoreHarnessFilesystemConfigurationS3FilesAccessPoint
    extends BedrockagentcoreHarnessFilesystemConfiguration {
  const BedrockagentcoreHarnessFilesystemConfigurationS3FilesAccessPoint(
    this.s3FilesAccessPoint,
  );

  final List<BedrockagentcoreHarnessS3FilesAccessPoint> s3FilesAccessPoint;

  @internal
  @override
  String get blockKey => 's3_files_access_point';

  @internal
  @override
  Map<String, Object?> encode() => {
    's3_files_access_point': [for (final e in s3FilesAccessPoint) e.encode()],
  };
}

/// The [BedrockagentcoreHarnessFilesystemConfiguration.sessionStorage] choice: sets `session_storage`.
final class BedrockagentcoreHarnessFilesystemConfigurationSessionStorage
    extends BedrockagentcoreHarnessFilesystemConfiguration {
  const BedrockagentcoreHarnessFilesystemConfigurationSessionStorage(
    this.sessionStorage,
  );

  final List<BedrockagentcoreHarnessSessionStorage> sessionStorage;

  @internal
  @override
  String get blockKey => 'session_storage';

  @internal
  @override
  Map<String, Object?> encode() => {
    'session_storage': [for (final e in sessionStorage) e.encode()],
  };
}

/// Typed helper for the `environment.agentcore_runtime_environment.filesystem_configuration.efs_access_point` block of
/// `aws_bedrockagentcore_harness` (derived from provider schema).
@immutable
final class BedrockagentcoreHarnessEfsAccessPoint {
  const BedrockagentcoreHarnessEfsAccessPoint({
    required this.accessPointArn,
    required this.mountPath,
  });

  final RefTo<AwsEfsAccessPoint> accessPointArn;

  final TfArg<String> mountPath;

  @internal
  Map<String, Object?> encode() => {
    'access_point_arn': accessPointArn.encodeAs('arn').toTfJson(),
    'mount_path': mountPath.toTfJson(),
  };
}

/// Typed helper for the `environment.agentcore_runtime_environment.filesystem_configuration.s3_files_access_point` block of
/// `aws_bedrockagentcore_harness` (derived from provider schema).
@immutable
final class BedrockagentcoreHarnessS3FilesAccessPoint {
  const BedrockagentcoreHarnessS3FilesAccessPoint({
    required this.accessPointArn,
    required this.mountPath,
  });

  final RefTo<AwsS3filesAccessPoint> accessPointArn;

  final TfArg<String> mountPath;

  @internal
  Map<String, Object?> encode() => {
    'access_point_arn': accessPointArn.encodeAs('arn').toTfJson(),
    'mount_path': mountPath.toTfJson(),
  };
}

/// Typed helper for the `environment.agentcore_runtime_environment.filesystem_configuration.session_storage` block of
/// `aws_bedrockagentcore_harness` (derived from provider schema).
@immutable
final class BedrockagentcoreHarnessSessionStorage {
  const BedrockagentcoreHarnessSessionStorage({required this.mountPath});

  final TfArg<String> mountPath;

  @internal
  Map<String, Object?> encode() => {'mount_path': mountPath.toTfJson()};
}

/// Typed helper for the `environment.agentcore_runtime_environment.network_configuration` block of
/// `aws_bedrockagentcore_harness` (derived from provider schema).
@immutable
final class BedrockagentcoreHarnessNetworkConfiguration {
  const BedrockagentcoreHarnessNetworkConfiguration({
    required this.networkMode,
    this.networkModeConfig,
  });

  final BedrockagentcoreHarnessNetworkMode networkMode;

  final List<BedrockagentcoreHarnessNetworkModeConfig>? networkModeConfig;

  @internal
  Map<String, Object?> encode() => {
    'network_mode': networkMode.toTfJson(),
    if (networkModeConfig != null)
      'network_mode_config': [for (final e in networkModeConfig!) e.encode()],
  };
}

/// `network_mode` — derived from the provider schema description.
extension type const BedrockagentcoreHarnessNetworkMode._(TfArg<String> _)
    implements TfArg<String> {
  BedrockagentcoreHarnessNetworkMode.variable(String name)
    : this._(TfArg.variable(name));
  BedrockagentcoreHarnessNetworkMode.expression(String template)
    : this._(TfArg.expression(template));
  const BedrockagentcoreHarnessNetworkMode.arg(TfArg<String> arg) : this._(arg);

  static const public = BedrockagentcoreHarnessNetworkMode._(
    TfArgLiteral('PUBLIC'),
  );
  static const vpc = BedrockagentcoreHarnessNetworkMode._(TfArgLiteral('VPC'));

  static const List<BedrockagentcoreHarnessNetworkMode> values = [public, vpc];
}

/// Typed helper for the `environment.agentcore_runtime_environment.network_configuration.network_mode_config` block of
/// `aws_bedrockagentcore_harness` (derived from provider schema).
@immutable
final class BedrockagentcoreHarnessNetworkModeConfig {
  const BedrockagentcoreHarnessNetworkModeConfig({
    required this.securityGroups,
    required this.subnets,
  });

  final List<RefTo<AwsSecurityGroup>> securityGroups;

  final List<RefTo<AwsSubnet>> subnets;

  @internal
  Map<String, Object?> encode() => {
    'security_groups': securityGroups.encodeAs('id').toTfJson(),
    'subnets': subnets.encodeAs('id').toTfJson(),
  };
}

/// Typed helper for the `environment_artifact` block of
/// `aws_bedrockagentcore_harness` (derived from provider schema).
@immutable
final class BedrockagentcoreHarnessEnvironmentArtifact {
  const BedrockagentcoreHarnessEnvironmentArtifact({
    this.containerConfiguration,
  });

  final List<BedrockagentcoreHarnessContainerConfiguration>?
  containerConfiguration;

  @internal
  Map<String, Object?> encode() => {
    if (containerConfiguration != null)
      'container_configuration': [
        for (final e in containerConfiguration!) e.encode(),
      ],
  };
}

/// Typed helper for the `environment_artifact.container_configuration` block of
/// `aws_bedrockagentcore_harness` (derived from provider schema).
@immutable
final class BedrockagentcoreHarnessContainerConfiguration {
  const BedrockagentcoreHarnessContainerConfiguration({
    required this.containerUri,
  });

  final TfArg<String> containerUri;

  @internal
  Map<String, Object?> encode() => {'container_uri': containerUri.toTfJson()};
}

/// Exactly one of `agentcore_memory_configuration`, `disabled`, `managed_memory_configuration` on the `memory` block of `aws_bedrockagentcore_harness`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.agentcoreMemoryConfiguration(...)`.
sealed class BedrockagentcoreHarnessMemory {
  const BedrockagentcoreHarnessMemory();

  /// Sets `agentcore_memory_configuration`.
  const factory BedrockagentcoreHarnessMemory.agentcoreMemoryConfiguration(
    List<BedrockagentcoreHarnessAgentcoreMemoryConfiguration>
    agentcoreMemoryConfiguration,
  ) = BedrockagentcoreHarnessMemoryAgentcoreMemoryConfiguration;

  /// Sets `disabled`.
  const factory BedrockagentcoreHarnessMemory.disabled(
    List<BedrockagentcoreHarnessDisabled> disabled,
  ) = BedrockagentcoreHarnessMemoryDisabled;

  /// Sets `managed_memory_configuration`.
  const factory BedrockagentcoreHarnessMemory.managedMemoryConfiguration(
    List<BedrockagentcoreHarnessManagedMemoryConfiguration>
    managedMemoryConfiguration,
  ) = BedrockagentcoreHarnessMemoryManagedMemoryConfiguration;

  /// The Terraform argument this choice sets.
  @internal
  String get blockKey;

  @internal
  Map<String, Object?> encode();
}

/// The [BedrockagentcoreHarnessMemory.agentcoreMemoryConfiguration] choice: sets `agentcore_memory_configuration`.
final class BedrockagentcoreHarnessMemoryAgentcoreMemoryConfiguration
    extends BedrockagentcoreHarnessMemory {
  const BedrockagentcoreHarnessMemoryAgentcoreMemoryConfiguration(
    this.agentcoreMemoryConfiguration,
  );

  final List<BedrockagentcoreHarnessAgentcoreMemoryConfiguration>
  agentcoreMemoryConfiguration;

  @internal
  @override
  String get blockKey => 'agentcore_memory_configuration';

  @internal
  @override
  Map<String, Object?> encode() => {
    'agentcore_memory_configuration': [
      for (final e in agentcoreMemoryConfiguration) e.encode(),
    ],
  };
}

/// The [BedrockagentcoreHarnessMemory.disabled] choice: sets `disabled`.
final class BedrockagentcoreHarnessMemoryDisabled
    extends BedrockagentcoreHarnessMemory {
  const BedrockagentcoreHarnessMemoryDisabled(this.disabled);

  final List<BedrockagentcoreHarnessDisabled> disabled;

  @internal
  @override
  String get blockKey => 'disabled';

  @internal
  @override
  Map<String, Object?> encode() => {
    'disabled': [for (final e in disabled) e.encode()],
  };
}

/// The [BedrockagentcoreHarnessMemory.managedMemoryConfiguration] choice: sets `managed_memory_configuration`.
final class BedrockagentcoreHarnessMemoryManagedMemoryConfiguration
    extends BedrockagentcoreHarnessMemory {
  const BedrockagentcoreHarnessMemoryManagedMemoryConfiguration(
    this.managedMemoryConfiguration,
  );

  final List<BedrockagentcoreHarnessManagedMemoryConfiguration>
  managedMemoryConfiguration;

  @internal
  @override
  String get blockKey => 'managed_memory_configuration';

  @internal
  @override
  Map<String, Object?> encode() => {
    'managed_memory_configuration': [
      for (final e in managedMemoryConfiguration) e.encode(),
    ],
  };
}

/// Typed helper for the `memory.agentcore_memory_configuration` block of
/// `aws_bedrockagentcore_harness` (derived from provider schema).
@immutable
final class BedrockagentcoreHarnessAgentcoreMemoryConfiguration {
  const BedrockagentcoreHarnessAgentcoreMemoryConfiguration({
    this.actorId,
    required this.arn,
    this.messagesCount,
    this.retrievalConfig,
  });

  final TfArg<String>? actorId;

  final RefTo<AwsBedrockagentcoreMemory> arn;

  final TfArg<num>? messagesCount;

  final List<BedrockagentcoreHarnessRetrievalConfig>? retrievalConfig;

  @internal
  Map<String, Object?> encode() => {
    'actor_id': ?actorId?.toTfJson(),
    'arn': arn.encodeAs('arn').toTfJson(),
    'messages_count': ?messagesCount?.toTfJson(),
    if (retrievalConfig != null)
      'retrieval_config': [for (final e in retrievalConfig!) e.encode()],
  };
}

/// Typed helper for the `memory.agentcore_memory_configuration.retrieval_config` block of
/// `aws_bedrockagentcore_harness` (derived from provider schema).
@immutable
final class BedrockagentcoreHarnessRetrievalConfig {
  const BedrockagentcoreHarnessRetrievalConfig({
    required this.mapBlockKey,
    this.relevanceScore,
    this.strategyId,
    this.topK,
  });

  final TfArg<String> mapBlockKey;

  final TfArg<num>? relevanceScore;

  final TfArg<String>? strategyId;

  final TfArg<num>? topK;

  @internal
  Map<String, Object?> encode() => {
    'map_block_key': mapBlockKey.toTfJson(),
    'relevance_score': ?relevanceScore?.toTfJson(),
    'strategy_id': ?strategyId?.toTfJson(),
    'top_k': ?topK?.toTfJson(),
  };
}

/// Typed helper for the `memory.disabled` block of
/// `aws_bedrockagentcore_harness` (derived from provider schema).
@immutable
final class BedrockagentcoreHarnessDisabled {
  const BedrockagentcoreHarnessDisabled();

  @internal
  Map<String, Object?> encode() => {};
}

/// Typed helper for the `memory.managed_memory_configuration` block of
/// `aws_bedrockagentcore_harness` (derived from provider schema).
@immutable
final class BedrockagentcoreHarnessManagedMemoryConfiguration {
  const BedrockagentcoreHarnessManagedMemoryConfiguration({
    this.encryptionKeyArn,
    this.eventExpiryDuration,
    this.strategies,
  });

  final RefTo<AwsKmsKey>? encryptionKeyArn;

  final TfArg<num>? eventExpiryDuration;

  final List<BedrockagentcoreHarnessStrategies>? strategies;

  @internal
  Map<String, Object?> encode() => {
    'encryption_key_arn': ?encryptionKeyArn?.encodeAs('arn').toTfJson(),
    'event_expiry_duration': ?eventExpiryDuration?.toTfJson(),
    'strategies': ?strategies?.toTfJson(),
  };
}

/// `strategies` — derived from the provider schema description.
extension type const BedrockagentcoreHarnessStrategies._(TfArg<String> _)
    implements TfArg<String> {
  BedrockagentcoreHarnessStrategies.variable(String name)
    : this._(TfArg.variable(name));
  BedrockagentcoreHarnessStrategies.expression(String template)
    : this._(TfArg.expression(template));
  const BedrockagentcoreHarnessStrategies.arg(TfArg<String> arg) : this._(arg);
  BedrockagentcoreHarnessStrategies.allOf(TfArg<List<String>> whole)
    : this._(TfArgAll(whole));

  static const semantic = BedrockagentcoreHarnessStrategies._(
    TfArgLiteral('SEMANTIC'),
  );
  static const summarization = BedrockagentcoreHarnessStrategies._(
    TfArgLiteral('SUMMARIZATION'),
  );
  static const userPreference = BedrockagentcoreHarnessStrategies._(
    TfArgLiteral('USER_PREFERENCE'),
  );
  static const episodic = BedrockagentcoreHarnessStrategies._(
    TfArgLiteral('EPISODIC'),
  );

  static const List<BedrockagentcoreHarnessStrategies> values = [
    semantic,
    summarization,
    userPreference,
    episodic,
  ];
}

/// Exactly one of `bedrock_model_config`, `gemini_model_config`, `litellm_model_config`, `openai_model_config` on the `model` block of `aws_bedrockagentcore_harness`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.bedrockModelConfig(...)`.
sealed class BedrockagentcoreHarnessModel {
  const BedrockagentcoreHarnessModel();

  /// Sets `bedrock_model_config`.
  const factory BedrockagentcoreHarnessModel.bedrockModelConfig(
    List<BedrockagentcoreHarnessBedrockModelConfig> bedrockModelConfig,
  ) = BedrockagentcoreHarnessModelBedrockModelConfig;

  /// Sets `gemini_model_config`.
  const factory BedrockagentcoreHarnessModel.geminiModelConfig(
    List<BedrockagentcoreHarnessGeminiModelConfig> geminiModelConfig,
  ) = BedrockagentcoreHarnessModelGeminiModelConfig;

  /// Sets `litellm_model_config`.
  const factory BedrockagentcoreHarnessModel.litellmModelConfig(
    List<BedrockagentcoreHarnessLitellmModelConfig> litellmModelConfig,
  ) = BedrockagentcoreHarnessModelLitellmModelConfig;

  /// Sets `openai_model_config`.
  const factory BedrockagentcoreHarnessModel.openaiModelConfig(
    List<BedrockagentcoreHarnessOpenaiModelConfig> openaiModelConfig,
  ) = BedrockagentcoreHarnessModelOpenaiModelConfig;

  /// The Terraform argument this choice sets.
  @internal
  String get blockKey;

  @internal
  Map<String, Object?> encode();
}

/// The [BedrockagentcoreHarnessModel.bedrockModelConfig] choice: sets `bedrock_model_config`.
final class BedrockagentcoreHarnessModelBedrockModelConfig
    extends BedrockagentcoreHarnessModel {
  const BedrockagentcoreHarnessModelBedrockModelConfig(this.bedrockModelConfig);

  final List<BedrockagentcoreHarnessBedrockModelConfig> bedrockModelConfig;

  @internal
  @override
  String get blockKey => 'bedrock_model_config';

  @internal
  @override
  Map<String, Object?> encode() => {
    'bedrock_model_config': [for (final e in bedrockModelConfig) e.encode()],
  };
}

/// The [BedrockagentcoreHarnessModel.geminiModelConfig] choice: sets `gemini_model_config`.
final class BedrockagentcoreHarnessModelGeminiModelConfig
    extends BedrockagentcoreHarnessModel {
  const BedrockagentcoreHarnessModelGeminiModelConfig(this.geminiModelConfig);

  final List<BedrockagentcoreHarnessGeminiModelConfig> geminiModelConfig;

  @internal
  @override
  String get blockKey => 'gemini_model_config';

  @internal
  @override
  Map<String, Object?> encode() => {
    'gemini_model_config': [for (final e in geminiModelConfig) e.encode()],
  };
}

/// The [BedrockagentcoreHarnessModel.litellmModelConfig] choice: sets `litellm_model_config`.
final class BedrockagentcoreHarnessModelLitellmModelConfig
    extends BedrockagentcoreHarnessModel {
  const BedrockagentcoreHarnessModelLitellmModelConfig(this.litellmModelConfig);

  final List<BedrockagentcoreHarnessLitellmModelConfig> litellmModelConfig;

  @internal
  @override
  String get blockKey => 'litellm_model_config';

  @internal
  @override
  Map<String, Object?> encode() => {
    'litellm_model_config': [for (final e in litellmModelConfig) e.encode()],
  };
}

/// The [BedrockagentcoreHarnessModel.openaiModelConfig] choice: sets `openai_model_config`.
final class BedrockagentcoreHarnessModelOpenaiModelConfig
    extends BedrockagentcoreHarnessModel {
  const BedrockagentcoreHarnessModelOpenaiModelConfig(this.openaiModelConfig);

  final List<BedrockagentcoreHarnessOpenaiModelConfig> openaiModelConfig;

  @internal
  @override
  String get blockKey => 'openai_model_config';

  @internal
  @override
  Map<String, Object?> encode() => {
    'openai_model_config': [for (final e in openaiModelConfig) e.encode()],
  };
}

/// Typed helper for the `model.bedrock_model_config` block of
/// `aws_bedrockagentcore_harness` (derived from provider schema).
@immutable
final class BedrockagentcoreHarnessBedrockModelConfig {
  const BedrockagentcoreHarnessBedrockModelConfig({
    this.additionalParams,
    this.apiFormat,
    this.maxTokens,
    required this.modelId,
    this.temperature,
    this.topP,
  });

  final TfArg<String>? additionalParams;

  final BedrockagentcoreHarnessBedrockModelConfigApiFormat? apiFormat;

  final TfArg<num>? maxTokens;

  final TfArg<String> modelId;

  final TfArg<num>? temperature;

  final TfArg<num>? topP;

  @internal
  Map<String, Object?> encode() => {
    'additional_params': ?additionalParams?.toTfJson(),
    'api_format': ?apiFormat?.toTfJson(),
    'max_tokens': ?maxTokens?.toTfJson(),
    'model_id': modelId.toTfJson(),
    'temperature': ?temperature?.toTfJson(),
    'top_p': ?topP?.toTfJson(),
  };
}

/// `api_format` — derived from the provider schema description.
extension type const BedrockagentcoreHarnessBedrockModelConfigApiFormat._(
  TfArg<String> _
)
    implements TfArg<String> {
  BedrockagentcoreHarnessBedrockModelConfigApiFormat.variable(String name)
    : this._(TfArg.variable(name));
  BedrockagentcoreHarnessBedrockModelConfigApiFormat.expression(String template)
    : this._(TfArg.expression(template));
  const BedrockagentcoreHarnessBedrockModelConfigApiFormat.arg(
    TfArg<String> arg,
  ) : this._(arg);

  static const converseStream =
      BedrockagentcoreHarnessBedrockModelConfigApiFormat._(
        TfArgLiteral('converse_stream'),
      );
  static const responses = BedrockagentcoreHarnessBedrockModelConfigApiFormat._(
    TfArgLiteral('responses'),
  );
  static const chatCompletions =
      BedrockagentcoreHarnessBedrockModelConfigApiFormat._(
        TfArgLiteral('chat_completions'),
      );

  static const List<BedrockagentcoreHarnessBedrockModelConfigApiFormat> values =
      [converseStream, responses, chatCompletions];
}

/// Typed helper for the `model.gemini_model_config` block of
/// `aws_bedrockagentcore_harness` (derived from provider schema).
@immutable
final class BedrockagentcoreHarnessGeminiModelConfig {
  const BedrockagentcoreHarnessGeminiModelConfig({
    this.additionalParams,
    required this.apiKeyArn,
    this.maxTokens,
    required this.modelId,
    this.temperature,
    this.topK,
    this.topP,
  });

  final TfArg<String>? additionalParams;

  final TfArg<String> apiKeyArn;

  final TfArg<num>? maxTokens;

  final TfArg<String> modelId;

  final TfArg<num>? temperature;

  final TfArg<num>? topK;

  final TfArg<num>? topP;

  @internal
  Map<String, Object?> encode() => {
    'additional_params': ?additionalParams?.toTfJson(),
    'api_key_arn': apiKeyArn.toTfJson(),
    'max_tokens': ?maxTokens?.toTfJson(),
    'model_id': modelId.toTfJson(),
    'temperature': ?temperature?.toTfJson(),
    'top_k': ?topK?.toTfJson(),
    'top_p': ?topP?.toTfJson(),
  };
}

/// Typed helper for the `model.litellm_model_config` block of
/// `aws_bedrockagentcore_harness` (derived from provider schema).
@immutable
final class BedrockagentcoreHarnessLitellmModelConfig {
  const BedrockagentcoreHarnessLitellmModelConfig({
    this.additionalParams,
    this.apiBase,
    this.apiKeyArn,
    this.maxTokens,
    required this.modelId,
    this.temperature,
    this.topP,
  });

  final TfArg<String>? additionalParams;

  final TfArg<String>? apiBase;

  final TfArg<String>? apiKeyArn;

  final TfArg<num>? maxTokens;

  final TfArg<String> modelId;

  final TfArg<num>? temperature;

  final TfArg<num>? topP;

  @internal
  Map<String, Object?> encode() => {
    'additional_params': ?additionalParams?.toTfJson(),
    'api_base': ?apiBase?.toTfJson(),
    'api_key_arn': ?apiKeyArn?.toTfJson(),
    'max_tokens': ?maxTokens?.toTfJson(),
    'model_id': modelId.toTfJson(),
    'temperature': ?temperature?.toTfJson(),
    'top_p': ?topP?.toTfJson(),
  };
}

/// Typed helper for the `model.openai_model_config` block of
/// `aws_bedrockagentcore_harness` (derived from provider schema).
@immutable
final class BedrockagentcoreHarnessOpenaiModelConfig {
  const BedrockagentcoreHarnessOpenaiModelConfig({
    this.additionalParams,
    this.apiFormat,
    required this.apiKeyArn,
    this.maxTokens,
    required this.modelId,
    this.temperature,
    this.topP,
  });

  final TfArg<String>? additionalParams;

  final BedrockagentcoreHarnessOpenaiModelConfigApiFormat? apiFormat;

  final TfArg<String> apiKeyArn;

  final TfArg<num>? maxTokens;

  final TfArg<String> modelId;

  final TfArg<num>? temperature;

  final TfArg<num>? topP;

  @internal
  Map<String, Object?> encode() => {
    'additional_params': ?additionalParams?.toTfJson(),
    'api_format': ?apiFormat?.toTfJson(),
    'api_key_arn': apiKeyArn.toTfJson(),
    'max_tokens': ?maxTokens?.toTfJson(),
    'model_id': modelId.toTfJson(),
    'temperature': ?temperature?.toTfJson(),
    'top_p': ?topP?.toTfJson(),
  };
}

/// `api_format` — derived from the provider schema description.
extension type const BedrockagentcoreHarnessOpenaiModelConfigApiFormat._(
  TfArg<String> _
)
    implements TfArg<String> {
  BedrockagentcoreHarnessOpenaiModelConfigApiFormat.variable(String name)
    : this._(TfArg.variable(name));
  BedrockagentcoreHarnessOpenaiModelConfigApiFormat.expression(String template)
    : this._(TfArg.expression(template));
  const BedrockagentcoreHarnessOpenaiModelConfigApiFormat.arg(TfArg<String> arg)
    : this._(arg);

  static const chatCompletions =
      BedrockagentcoreHarnessOpenaiModelConfigApiFormat._(
        TfArgLiteral('chat_completions'),
      );
  static const responses = BedrockagentcoreHarnessOpenaiModelConfigApiFormat._(
    TfArgLiteral('responses'),
  );

  static const List<BedrockagentcoreHarnessOpenaiModelConfigApiFormat> values =
      [chatCompletions, responses];
}

/// Exactly one of `aws_skills`, `git`, `path`, `s3` on the `skill` block of `aws_bedrockagentcore_harness`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.awsSkills(...)`.
sealed class BedrockagentcoreHarnessSkill {
  const BedrockagentcoreHarnessSkill();

  /// Sets `aws_skills`.
  const factory BedrockagentcoreHarnessSkill.awsSkills(
    List<BedrockagentcoreHarnessAwsSkills> awsSkills,
  ) = BedrockagentcoreHarnessSkillAwsSkills;

  /// Sets `git`.
  const factory BedrockagentcoreHarnessSkill.git(
    List<BedrockagentcoreHarnessGit> git,
  ) = BedrockagentcoreHarnessSkillGit;

  /// Sets `path`.
  const factory BedrockagentcoreHarnessSkill.path(TfArg<String> path) =
      BedrockagentcoreHarnessSkillPath;

  /// Sets `s3`.
  const factory BedrockagentcoreHarnessSkill.s3(
    List<BedrockagentcoreHarnessS3> s3,
  ) = BedrockagentcoreHarnessSkillS3;

  /// The Terraform argument this choice sets.
  @internal
  String get blockKey;

  @internal
  Map<String, Object?> encode();
}

/// The [BedrockagentcoreHarnessSkill.awsSkills] choice: sets `aws_skills`.
final class BedrockagentcoreHarnessSkillAwsSkills
    extends BedrockagentcoreHarnessSkill {
  const BedrockagentcoreHarnessSkillAwsSkills(this.awsSkills);

  final List<BedrockagentcoreHarnessAwsSkills> awsSkills;

  @internal
  @override
  String get blockKey => 'aws_skills';

  @internal
  @override
  Map<String, Object?> encode() => {
    'aws_skills': [for (final e in awsSkills) e.encode()],
  };
}

/// The [BedrockagentcoreHarnessSkill.git] choice: sets `git`.
final class BedrockagentcoreHarnessSkillGit
    extends BedrockagentcoreHarnessSkill {
  const BedrockagentcoreHarnessSkillGit(this.git);

  final List<BedrockagentcoreHarnessGit> git;

  @internal
  @override
  String get blockKey => 'git';

  @internal
  @override
  Map<String, Object?> encode() => {
    'git': [for (final e in git) e.encode()],
  };
}

/// The [BedrockagentcoreHarnessSkill.path] choice: sets `path`.
final class BedrockagentcoreHarnessSkillPath
    extends BedrockagentcoreHarnessSkill {
  const BedrockagentcoreHarnessSkillPath(this.path);

  final TfArg<String> path;

  @internal
  @override
  String get blockKey => 'path';

  @internal
  @override
  Map<String, Object?> encode() => {'path': path.toTfJson()};
}

/// The [BedrockagentcoreHarnessSkill.s3] choice: sets `s3`.
final class BedrockagentcoreHarnessSkillS3
    extends BedrockagentcoreHarnessSkill {
  const BedrockagentcoreHarnessSkillS3(this.s3);

  final List<BedrockagentcoreHarnessS3> s3;

  @internal
  @override
  String get blockKey => 's3';

  @internal
  @override
  Map<String, Object?> encode() => {
    's3': [for (final e in s3) e.encode()],
  };
}

/// Typed helper for the `skill.aws_skills` block of
/// `aws_bedrockagentcore_harness` (derived from provider schema).
@immutable
final class BedrockagentcoreHarnessAwsSkills {
  const BedrockagentcoreHarnessAwsSkills({this.paths});

  final TfArg<List<String>>? paths;

  @internal
  Map<String, Object?> encode() => {'paths': ?paths?.toTfJson()};
}

/// Typed helper for the `skill.git` block of
/// `aws_bedrockagentcore_harness` (derived from provider schema).
@immutable
final class BedrockagentcoreHarnessGit {
  const BedrockagentcoreHarnessGit({this.path, required this.url, this.auth});

  final TfArg<String>? path;

  final TfArg<String> url;

  final List<BedrockagentcoreHarnessAuth>? auth;

  @internal
  Map<String, Object?> encode() => {
    'path': ?path?.toTfJson(),
    'url': url.toTfJson(),
    if (auth != null) 'auth': [for (final e in auth!) e.encode()],
  };
}

/// Typed helper for the `skill.git.auth` block of
/// `aws_bedrockagentcore_harness` (derived from provider schema).
@immutable
final class BedrockagentcoreHarnessAuth {
  const BedrockagentcoreHarnessAuth({
    required this.credentialArn,
    this.username,
  });

  final TfArg<String> credentialArn;

  final TfArg<String>? username;

  @internal
  Map<String, Object?> encode() => {
    'credential_arn': credentialArn.toTfJson(),
    'username': ?username?.toTfJson(),
  };
}

/// Typed helper for the `skill.s3` block of
/// `aws_bedrockagentcore_harness` (derived from provider schema).
@immutable
final class BedrockagentcoreHarnessS3 {
  const BedrockagentcoreHarnessS3({required this.uri});

  final TfArg<String> uri;

  @internal
  Map<String, Object?> encode() => {'uri': uri.toTfJson()};
}

/// Typed helper for the `system_prompt` block of
/// `aws_bedrockagentcore_harness` (derived from provider schema).
@immutable
final class BedrockagentcoreHarnessSystemPrompt {
  const BedrockagentcoreHarnessSystemPrompt({this.text});

  final Sensitive<String>? text;

  @internal
  Map<String, Object?> encode() => {'text': ?text?.toTfJson()};
}

/// Typed helper for the `tool` block of
/// `aws_bedrockagentcore_harness` (derived from provider schema).
@immutable
final class BedrockagentcoreHarnessTool {
  const BedrockagentcoreHarnessTool({
    this.name,
    required this.type,
    this.config,
  });

  final TfArg<String>? name;

  final BedrockagentcoreHarnessType type;

  final List<BedrockagentcoreHarnessConfig>? config;

  @internal
  Map<String, Object?> encode() => {
    'name': ?name?.toTfJson(),
    'type': type.toTfJson(),
    if (config != null) 'config': [for (final e in config!) e.encode()],
  };
}

/// `type` — derived from the provider schema description.
extension type const BedrockagentcoreHarnessType._(TfArg<String> _)
    implements TfArg<String> {
  BedrockagentcoreHarnessType.variable(String name)
    : this._(TfArg.variable(name));
  BedrockagentcoreHarnessType.expression(String template)
    : this._(TfArg.expression(template));
  const BedrockagentcoreHarnessType.arg(TfArg<String> arg) : this._(arg);

  static const remoteMcp = BedrockagentcoreHarnessType._(
    TfArgLiteral('remote_mcp'),
  );
  static const agentcoreBrowser = BedrockagentcoreHarnessType._(
    TfArgLiteral('agentcore_browser'),
  );
  static const agentcoreGateway = BedrockagentcoreHarnessType._(
    TfArgLiteral('agentcore_gateway'),
  );
  static const inlineFunction = BedrockagentcoreHarnessType._(
    TfArgLiteral('inline_function'),
  );
  static const agentcoreCodeInterpreter = BedrockagentcoreHarnessType._(
    TfArgLiteral('agentcore_code_interpreter'),
  );

  static const List<BedrockagentcoreHarnessType> values = [
    remoteMcp,
    agentcoreBrowser,
    agentcoreGateway,
    inlineFunction,
    agentcoreCodeInterpreter,
  ];
}

/// Exactly one of `agentcore_browser`, `agentcore_code_interpreter`, `agentcore_gateway`, `inline_function`, `remote_mcp` on the `tool.config` block of `aws_bedrockagentcore_harness`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.agentcoreBrowser(...)`.
sealed class BedrockagentcoreHarnessConfig {
  const BedrockagentcoreHarnessConfig();

  /// Sets `agentcore_browser`.
  const factory BedrockagentcoreHarnessConfig.agentcoreBrowser(
    List<BedrockagentcoreHarnessAgentcoreBrowser> agentcoreBrowser,
  ) = BedrockagentcoreHarnessConfigAgentcoreBrowser;

  /// Sets `agentcore_code_interpreter`.
  const factory BedrockagentcoreHarnessConfig.agentcoreCodeInterpreter(
    List<BedrockagentcoreHarnessAgentcoreCodeInterpreter>
    agentcoreCodeInterpreter,
  ) = BedrockagentcoreHarnessConfigAgentcoreCodeInterpreter;

  /// Sets `agentcore_gateway`.
  const factory BedrockagentcoreHarnessConfig.agentcoreGateway(
    List<BedrockagentcoreHarnessAgentcoreGateway> agentcoreGateway,
  ) = BedrockagentcoreHarnessConfigAgentcoreGateway;

  /// Sets `inline_function`.
  const factory BedrockagentcoreHarnessConfig.inlineFunction(
    List<BedrockagentcoreHarnessInlineFunction> inlineFunction,
  ) = BedrockagentcoreHarnessConfigInlineFunction;

  /// Sets `remote_mcp`.
  const factory BedrockagentcoreHarnessConfig.remoteMcp(
    List<BedrockagentcoreHarnessRemoteMcp> remoteMcp,
  ) = BedrockagentcoreHarnessConfigRemoteMcp;

  /// The Terraform argument this choice sets.
  @internal
  String get blockKey;

  @internal
  Map<String, Object?> encode();
}

/// The [BedrockagentcoreHarnessConfig.agentcoreBrowser] choice: sets `agentcore_browser`.
final class BedrockagentcoreHarnessConfigAgentcoreBrowser
    extends BedrockagentcoreHarnessConfig {
  const BedrockagentcoreHarnessConfigAgentcoreBrowser(this.agentcoreBrowser);

  final List<BedrockagentcoreHarnessAgentcoreBrowser> agentcoreBrowser;

  @internal
  @override
  String get blockKey => 'agentcore_browser';

  @internal
  @override
  Map<String, Object?> encode() => {
    'agentcore_browser': [for (final e in agentcoreBrowser) e.encode()],
  };
}

/// The [BedrockagentcoreHarnessConfig.agentcoreCodeInterpreter] choice: sets `agentcore_code_interpreter`.
final class BedrockagentcoreHarnessConfigAgentcoreCodeInterpreter
    extends BedrockagentcoreHarnessConfig {
  const BedrockagentcoreHarnessConfigAgentcoreCodeInterpreter(
    this.agentcoreCodeInterpreter,
  );

  final List<BedrockagentcoreHarnessAgentcoreCodeInterpreter>
  agentcoreCodeInterpreter;

  @internal
  @override
  String get blockKey => 'agentcore_code_interpreter';

  @internal
  @override
  Map<String, Object?> encode() => {
    'agentcore_code_interpreter': [
      for (final e in agentcoreCodeInterpreter) e.encode(),
    ],
  };
}

/// The [BedrockagentcoreHarnessConfig.agentcoreGateway] choice: sets `agentcore_gateway`.
final class BedrockagentcoreHarnessConfigAgentcoreGateway
    extends BedrockagentcoreHarnessConfig {
  const BedrockagentcoreHarnessConfigAgentcoreGateway(this.agentcoreGateway);

  final List<BedrockagentcoreHarnessAgentcoreGateway> agentcoreGateway;

  @internal
  @override
  String get blockKey => 'agentcore_gateway';

  @internal
  @override
  Map<String, Object?> encode() => {
    'agentcore_gateway': [for (final e in agentcoreGateway) e.encode()],
  };
}

/// The [BedrockagentcoreHarnessConfig.inlineFunction] choice: sets `inline_function`.
final class BedrockagentcoreHarnessConfigInlineFunction
    extends BedrockagentcoreHarnessConfig {
  const BedrockagentcoreHarnessConfigInlineFunction(this.inlineFunction);

  final List<BedrockagentcoreHarnessInlineFunction> inlineFunction;

  @internal
  @override
  String get blockKey => 'inline_function';

  @internal
  @override
  Map<String, Object?> encode() => {
    'inline_function': [for (final e in inlineFunction) e.encode()],
  };
}

/// The [BedrockagentcoreHarnessConfig.remoteMcp] choice: sets `remote_mcp`.
final class BedrockagentcoreHarnessConfigRemoteMcp
    extends BedrockagentcoreHarnessConfig {
  const BedrockagentcoreHarnessConfigRemoteMcp(this.remoteMcp);

  final List<BedrockagentcoreHarnessRemoteMcp> remoteMcp;

  @internal
  @override
  String get blockKey => 'remote_mcp';

  @internal
  @override
  Map<String, Object?> encode() => {
    'remote_mcp': [for (final e in remoteMcp) e.encode()],
  };
}

/// Typed helper for the `tool.config.agentcore_browser` block of
/// `aws_bedrockagentcore_harness` (derived from provider schema).
@immutable
final class BedrockagentcoreHarnessAgentcoreBrowser {
  const BedrockagentcoreHarnessAgentcoreBrowser({this.browserArn});

  final RefTo<AwsBedrockagentcoreBrowser>? browserArn;

  @internal
  Map<String, Object?> encode() => {
    'browser_arn': ?browserArn?.encodeAs('browser_arn').toTfJson(),
  };
}

/// Typed helper for the `tool.config.agentcore_code_interpreter` block of
/// `aws_bedrockagentcore_harness` (derived from provider schema).
@immutable
final class BedrockagentcoreHarnessAgentcoreCodeInterpreter {
  const BedrockagentcoreHarnessAgentcoreCodeInterpreter({
    this.codeInterpreterArn,
  });

  final RefTo<AwsBedrockagentcoreCodeInterpreter>? codeInterpreterArn;

  @internal
  Map<String, Object?> encode() => {
    'code_interpreter_arn': ?codeInterpreterArn
        ?.encodeAs('code_interpreter_arn')
        .toTfJson(),
  };
}

/// Typed helper for the `tool.config.agentcore_gateway` block of
/// `aws_bedrockagentcore_harness` (derived from provider schema).
@immutable
final class BedrockagentcoreHarnessAgentcoreGateway {
  const BedrockagentcoreHarnessAgentcoreGateway({
    required this.gatewayArn,
    this.outboundAuth,
  });

  final RefTo<AwsBedrockagentcoreGateway> gatewayArn;

  final List<BedrockagentcoreHarnessOutboundAuth>? outboundAuth;

  @internal
  Map<String, Object?> encode() => {
    'gateway_arn': gatewayArn.encodeAs('gateway_arn').toTfJson(),
    if (outboundAuth != null)
      'outbound_auth': [for (final e in outboundAuth!) e.encode()],
  };
}

/// Exactly one of `aws_iam`, `none`, `oauth` on the `tool.config.agentcore_gateway.outbound_auth` block of `aws_bedrockagentcore_harness`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.awsIam(...)`.
sealed class BedrockagentcoreHarnessOutboundAuth {
  const BedrockagentcoreHarnessOutboundAuth();

  /// Sets `aws_iam`.
  const factory BedrockagentcoreHarnessOutboundAuth.awsIam(TfArg<bool> awsIam) =
      BedrockagentcoreHarnessOutboundAuthAwsIam;

  /// Sets `none`.
  const factory BedrockagentcoreHarnessOutboundAuth.none(TfArg<bool> none) =
      BedrockagentcoreHarnessOutboundAuthNone;

  /// Sets `oauth`.
  const factory BedrockagentcoreHarnessOutboundAuth.oauth(
    List<BedrockagentcoreHarnessOauth> oauth,
  ) = BedrockagentcoreHarnessOutboundAuthOauth;

  /// The Terraform argument this choice sets.
  @internal
  String get blockKey;

  @internal
  Map<String, Object?> encode();
}

/// The [BedrockagentcoreHarnessOutboundAuth.awsIam] choice: sets `aws_iam`.
final class BedrockagentcoreHarnessOutboundAuthAwsIam
    extends BedrockagentcoreHarnessOutboundAuth {
  const BedrockagentcoreHarnessOutboundAuthAwsIam(this.awsIam);

  final TfArg<bool> awsIam;

  @internal
  @override
  String get blockKey => 'aws_iam';

  @internal
  @override
  Map<String, Object?> encode() => {'aws_iam': awsIam.toTfJson()};
}

/// The [BedrockagentcoreHarnessOutboundAuth.none] choice: sets `none`.
final class BedrockagentcoreHarnessOutboundAuthNone
    extends BedrockagentcoreHarnessOutboundAuth {
  const BedrockagentcoreHarnessOutboundAuthNone(this.none);

  final TfArg<bool> none;

  @internal
  @override
  String get blockKey => 'none';

  @internal
  @override
  Map<String, Object?> encode() => {'none': none.toTfJson()};
}

/// The [BedrockagentcoreHarnessOutboundAuth.oauth] choice: sets `oauth`.
final class BedrockagentcoreHarnessOutboundAuthOauth
    extends BedrockagentcoreHarnessOutboundAuth {
  const BedrockagentcoreHarnessOutboundAuthOauth(this.oauth);

  final List<BedrockagentcoreHarnessOauth> oauth;

  @internal
  @override
  String get blockKey => 'oauth';

  @internal
  @override
  Map<String, Object?> encode() => {
    'oauth': [for (final e in oauth) e.encode()],
  };
}

/// Typed helper for the `tool.config.agentcore_gateway.outbound_auth.oauth` block of
/// `aws_bedrockagentcore_harness` (derived from provider schema).
@immutable
final class BedrockagentcoreHarnessOauth {
  const BedrockagentcoreHarnessOauth({
    this.customParameters,
    this.defaultReturnUrl,
    this.grantType,
    required this.providerArn,
    required this.scopes,
  });

  final TfArg<Map<String, String>>? customParameters;

  final TfArg<String>? defaultReturnUrl;

  final BedrockagentcoreHarnessGrantType? grantType;

  final TfArg<String> providerArn;

  final TfArg<List<String>> scopes;

  @internal
  Map<String, Object?> encode() => {
    'custom_parameters': ?customParameters?.toTfJson(),
    'default_return_url': ?defaultReturnUrl?.toTfJson(),
    'grant_type': ?grantType?.toTfJson(),
    'provider_arn': providerArn.toTfJson(),
    'scopes': scopes.toTfJson(),
  };
}

/// `grant_type` — derived from the provider schema description.
extension type const BedrockagentcoreHarnessGrantType._(TfArg<String> _)
    implements TfArg<String> {
  BedrockagentcoreHarnessGrantType.variable(String name)
    : this._(TfArg.variable(name));
  BedrockagentcoreHarnessGrantType.expression(String template)
    : this._(TfArg.expression(template));
  const BedrockagentcoreHarnessGrantType.arg(TfArg<String> arg) : this._(arg);

  static const clientCredentials = BedrockagentcoreHarnessGrantType._(
    TfArgLiteral('CLIENT_CREDENTIALS'),
  );
  static const authorizationCode = BedrockagentcoreHarnessGrantType._(
    TfArgLiteral('AUTHORIZATION_CODE'),
  );
  static const tokenExchange = BedrockagentcoreHarnessGrantType._(
    TfArgLiteral('TOKEN_EXCHANGE'),
  );

  static const List<BedrockagentcoreHarnessGrantType> values = [
    clientCredentials,
    authorizationCode,
    tokenExchange,
  ];
}

/// Typed helper for the `tool.config.inline_function` block of
/// `aws_bedrockagentcore_harness` (derived from provider schema).
@immutable
final class BedrockagentcoreHarnessInlineFunction {
  const BedrockagentcoreHarnessInlineFunction({
    required this.description,
    required this.inputSchema,
  });

  final TfArg<String> description;

  final Sensitive<String> inputSchema;

  @internal
  Map<String, Object?> encode() => {
    'description': description.toTfJson(),
    'input_schema': inputSchema.toTfJson(),
  };
}

/// Typed helper for the `tool.config.remote_mcp` block of
/// `aws_bedrockagentcore_harness` (derived from provider schema).
@immutable
final class BedrockagentcoreHarnessRemoteMcp {
  const BedrockagentcoreHarnessRemoteMcp({this.headers, required this.url});

  final Sensitive<Map<String, String>>? headers;

  final Sensitive<String> url;

  @internal
  Map<String, Object?> encode() => {
    'headers': ?headers?.toTfJson(),
    'url': url.toTfJson(),
  };
}

/// Factory wrapper for `aws_bedrockagentcore_harness`.
final class AwsBedrockagentcoreHarness extends Resource {
  AwsBedrockagentcoreHarness(
    super.localName, {
    TfArg<List<String>>? allowedTools,
    Sensitive<Map<String, String>>? environmentVariables,
    required RefTo<AwsIamRole> executionRoleArn,
    required TfArg<String> harnessName,
    TfArg<num>? maxIterations,
    TfArg<num>? maxTokens,
    TfArg<String>? region,
    TfArg<Map<String, String>>? tags,
    TfArg<num>? timeoutSeconds,
    TfArg<List<Map<String, Object?>>>? truncation,
    List<BedrockagentcoreHarnessAuthorizerConfiguration>?
    authorizerConfiguration,
    List<BedrockagentcoreHarnessEnvironment>? environment,
    List<BedrockagentcoreHarnessEnvironmentArtifact>? environmentArtifact,
    List<BedrockagentcoreHarnessMemory>? memory,
    List<BedrockagentcoreHarnessModel>? model,
    List<BedrockagentcoreHarnessSkill>? skill,
    List<BedrockagentcoreHarnessSystemPrompt>? systemPrompt,
    List<BedrockagentcoreHarnessTool>? tool,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'allowed_tools': ?allowedTools,
           'environment_variables': ?environmentVariables,
           'execution_role_arn': executionRoleArn.encodeAs('arn'),
           'harness_name': harnessName,
           'max_iterations': ?maxIterations,
           'max_tokens': ?maxTokens,
           'region': ?region,
           'tags': ?tags,
           'timeout_seconds': ?timeoutSeconds,
           'truncation': ?truncation,
           if (authorizerConfiguration != null)
             'authorizer_configuration': TfArg.literal([
               for (final e in authorizerConfiguration) e.encode(),
             ]),
           if (environment != null)
             'environment': TfArg.literal([
               for (final e in environment) e.encode(),
             ]),
           if (environmentArtifact != null)
             'environment_artifact': TfArg.literal([
               for (final e in environmentArtifact) e.encode(),
             ]),
           if (memory != null)
             'memory': TfArg.literal([for (final e in memory) e.encode()]),
           if (model != null)
             'model': TfArg.literal([for (final e in model) e.encode()]),
           if (skill != null)
             'skill': TfArg.literal([for (final e in skill) e.encode()]),
           if (systemPrompt != null)
             'system_prompt': TfArg.literal([
               for (final e in systemPrompt) e.encode(),
             ]),
           if (tool != null)
             'tool': TfArg.literal([for (final e in tool) e.encode()]),
         },
       );

  static const String tfType = 'aws_bedrockagentcore_harness';

  @override
  Set<String> get sensitiveFields => _awsBedrockagentcoreHarnessSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsBedrockagentcoreHarness>`.
  RefTo<AwsBedrockagentcoreHarness> get ref => RefTo.of(this);

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `environment_actual` attribute.
  TfRef<List<Map<String, Object?>>> get environmentActual =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'environment_actual');

  /// Reference to `harness_id` attribute.
  TfRef<String> get harnessId => TfRef.attribute<String>(this, 'harness_id');

  /// Reference to `memory_actual` attribute.
  TfRef<List<Map<String, Object?>>> get memoryActual =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'memory_actual');

  /// Reference to `tags_all` attribute.
  TfRef<Map<String, String>> get tagsAll =>
      TfRef.attribute<Map<String, String>>(this, 'tags_all');

  /// Reference to `allowed_tools` attribute.
  TfRef<List<String>> get allowedTools =>
      TfRef.attribute<List<String>>(this, 'allowed_tools');

  /// Reference to `environment_variables` attribute.
  TfRef<Map<String, String>> get environmentVariables =>
      TfRef.attribute<Map<String, String>>(this, 'environment_variables');

  /// Reference to `execution_role_arn` attribute.
  TfRef<String> get executionRoleArn =>
      TfRef.attribute<String>(this, 'execution_role_arn');

  /// Reference to `harness_name` attribute.
  TfRef<String> get harnessName =>
      TfRef.attribute<String>(this, 'harness_name');

  /// Reference to `max_iterations` attribute.
  TfRef<num> get maxIterations => TfRef.attribute<num>(this, 'max_iterations');

  /// Reference to `max_tokens` attribute.
  TfRef<num> get maxTokens => TfRef.attribute<num>(this, 'max_tokens');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');

  /// Reference to `timeout_seconds` attribute.
  TfRef<num> get timeoutSeconds =>
      TfRef.attribute<num>(this, 'timeout_seconds');

  /// Reference to `truncation` attribute.
  TfRef<List<Map<String, Object?>>> get truncation =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'truncation');
}
