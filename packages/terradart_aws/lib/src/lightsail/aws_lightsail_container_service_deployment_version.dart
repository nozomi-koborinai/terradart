// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../lightsail/aws_lightsail_container_service.dart'
    show AwsLightsailContainerService;

/// Sensitive field paths for `aws_lightsail_container_service_deployment_version`.
const Set<String> _awsLightsailContainerServiceDeploymentVersionSensitive =
    <String>{};

/// Typed helper for the `container` block of
/// `aws_lightsail_container_service_deployment_version` (derived from provider schema).
@immutable
final class LightsailContainerServiceDeploymentVersionContainer {
  const LightsailContainerServiceDeploymentVersionContainer({
    this.command,
    required this.containerName,
    this.environment,
    required this.image,
    this.ports,
  });

  final TfArg<List<String>>? command;

  final TfArg<String> containerName;

  final TfArg<Map<String, String>>? environment;

  final TfArg<String> image;

  final TfArg<Map<String, String>>? ports;

  @internal
  Map<String, Object?> encode() => {
    'command': ?command?.toTfJson(),
    'container_name': containerName.toTfJson(),
    'environment': ?environment?.toTfJson(),
    'image': image.toTfJson(),
    'ports': ?ports?.toTfJson(),
  };
}

/// Typed helper for the `public_endpoint` block of
/// `aws_lightsail_container_service_deployment_version` (derived from provider schema).
@immutable
final class LightsailContainerServiceDeploymentVersionPublicEndpoint {
  const LightsailContainerServiceDeploymentVersionPublicEndpoint({
    required this.containerName,
    required this.containerPort,
    required this.healthCheck,
  });

  final TfArg<String> containerName;

  final TfArg<num> containerPort;

  final LightsailContainerServiceDeploymentVersionHealthCheck healthCheck;

  @internal
  Map<String, Object?> encode() => {
    'container_name': containerName.toTfJson(),
    'container_port': containerPort.toTfJson(),
    'health_check': healthCheck.encode(),
  };
}

/// Typed helper for the `public_endpoint.health_check` block of
/// `aws_lightsail_container_service_deployment_version` (derived from provider schema).
@immutable
final class LightsailContainerServiceDeploymentVersionHealthCheck {
  const LightsailContainerServiceDeploymentVersionHealthCheck({
    this.healthyThreshold,
    this.intervalSeconds,
    this.path,
    this.successCodes,
    this.timeoutSeconds,
    this.unhealthyThreshold,
  });

  final TfArg<num>? healthyThreshold;

  final TfArg<num>? intervalSeconds;

  final TfArg<String>? path;

  final TfArg<String>? successCodes;

  final TfArg<num>? timeoutSeconds;

  final TfArg<num>? unhealthyThreshold;

  @internal
  Map<String, Object?> encode() => {
    'healthy_threshold': ?healthyThreshold?.toTfJson(),
    'interval_seconds': ?intervalSeconds?.toTfJson(),
    'path': ?path?.toTfJson(),
    'success_codes': ?successCodes?.toTfJson(),
    'timeout_seconds': ?timeoutSeconds?.toTfJson(),
    'unhealthy_threshold': ?unhealthyThreshold?.toTfJson(),
  };
}

/// Factory wrapper for `aws_lightsail_container_service_deployment_version`.
final class AwsLightsailContainerServiceDeploymentVersion extends Resource {
  AwsLightsailContainerServiceDeploymentVersion(
    super.localName, {
    TfArg<String>? region,
    required RefTo<AwsLightsailContainerService> serviceName,
    required List<LightsailContainerServiceDeploymentVersionContainer>
    container,
    LightsailContainerServiceDeploymentVersionPublicEndpoint? publicEndpoint,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'region': ?region,
           'service_name': serviceName.encodeAs('name'),
           'container': TfArg.literal([for (final e in container) e.encode()]),
           if (publicEndpoint != null)
             'public_endpoint': TfArg.literal(publicEndpoint.encode()),
         },
       );

  static const String tfType =
      'aws_lightsail_container_service_deployment_version';

  @override
  Set<String> get sensitiveFields =>
      _awsLightsailContainerServiceDeploymentVersionSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsLightsailContainerServiceDeploymentVersion>`.
  RefTo<AwsLightsailContainerServiceDeploymentVersion> get ref =>
      RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `created_at` attribute.
  TfRef<String> get createdAt => TfRef.attribute<String>(this, 'created_at');

  /// Reference to `state` attribute.
  TfRef<String> get state => TfRef.attribute<String>(this, 'state');

  /// Reference to `version` attribute.
  TfRef<num> get version => TfRef.attribute<num>(this, 'version');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `service_name` attribute.
  TfRef<String> get serviceName =>
      TfRef.attribute<String>(this, 'service_name');
}
