// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../cloudwatch/aws_cloudwatch_event_bus.dart' show AwsCloudwatchEventBus;
import '../iam/aws_iam_role.dart' show AwsIamRole;
import '../route53/aws_route53_health_check.dart' show AwsRoute53HealthCheck;

/// Sensitive field paths for `aws_cloudwatch_event_endpoint`.
const Set<String> _awsCloudwatchEventEndpointSensitive = <String>{};

/// Typed helper for the `event_bus` block of
/// `aws_cloudwatch_event_endpoint` (derived from provider schema).
@immutable
final class CloudwatchEventEndpointEventBus {
  const CloudwatchEventEndpointEventBus({required this.eventBusArn});

  final RefTo<AwsCloudwatchEventBus> eventBusArn;

  @internal
  Map<String, Object?> encode() => {
    'event_bus_arn': eventBusArn.encodeAs('arn').toTfJson(),
  };
}

/// Typed helper for the `replication_config` block of
/// `aws_cloudwatch_event_endpoint` (derived from provider schema).
@immutable
final class CloudwatchEventEndpointReplicationConfig {
  const CloudwatchEventEndpointReplicationConfig({this.state});

  final CloudwatchEventEndpointState? state;

  @internal
  Map<String, Object?> encode() => {'state': ?state?.toTfJson()};
}

/// `state` — derived from the provider schema description.
extension type const CloudwatchEventEndpointState._(TfArg<String> _)
    implements TfArg<String> {
  CloudwatchEventEndpointState.variable(String name)
    : this._(TfArg.variable(name));
  CloudwatchEventEndpointState.expression(String template)
    : this._(TfArg.expression(template));
  const CloudwatchEventEndpointState.arg(TfArg<String> arg) : this._(arg);

  static const enabled = CloudwatchEventEndpointState._(
    TfArgLiteral('ENABLED'),
  );
  static const disabled = CloudwatchEventEndpointState._(
    TfArgLiteral('DISABLED'),
  );

  static const List<CloudwatchEventEndpointState> values = [enabled, disabled];
}

/// Typed helper for the `routing_config` block of
/// `aws_cloudwatch_event_endpoint` (derived from provider schema).
@immutable
final class CloudwatchEventEndpointRoutingConfig {
  const CloudwatchEventEndpointRoutingConfig({required this.failoverConfig});

  final CloudwatchEventEndpointFailoverConfig failoverConfig;

  @internal
  Map<String, Object?> encode() => {'failover_config': failoverConfig.encode()};
}

/// Typed helper for the `routing_config.failover_config` block of
/// `aws_cloudwatch_event_endpoint` (derived from provider schema).
@immutable
final class CloudwatchEventEndpointFailoverConfig {
  const CloudwatchEventEndpointFailoverConfig({
    required this.primary,
    required this.secondary,
  });

  final CloudwatchEventEndpointPrimary primary;

  final CloudwatchEventEndpointSecondary secondary;

  @internal
  Map<String, Object?> encode() => {
    'primary': primary.encode(),
    'secondary': secondary.encode(),
  };
}

/// Typed helper for the `routing_config.failover_config.primary` block of
/// `aws_cloudwatch_event_endpoint` (derived from provider schema).
@immutable
final class CloudwatchEventEndpointPrimary {
  const CloudwatchEventEndpointPrimary({this.healthCheck});

  final RefTo<AwsRoute53HealthCheck>? healthCheck;

  @internal
  Map<String, Object?> encode() => {
    'health_check': ?healthCheck?.encodeAs('arn').toTfJson(),
  };
}

/// Typed helper for the `routing_config.failover_config.secondary` block of
/// `aws_cloudwatch_event_endpoint` (derived from provider schema).
@immutable
final class CloudwatchEventEndpointSecondary {
  const CloudwatchEventEndpointSecondary({this.route});

  final TfArg<String>? route;

  @internal
  Map<String, Object?> encode() => {'route': ?route?.toTfJson()};
}

/// Factory wrapper for `aws_cloudwatch_event_endpoint`.
final class AwsCloudwatchEventEndpoint extends Resource {
  AwsCloudwatchEventEndpoint(
    super.localName, {
    TfArg<String>? description,
    required TfArg<String> name,
    TfArg<String>? region,
    RefTo<AwsIamRole>? roleArn,
    required List<CloudwatchEventEndpointEventBus> eventBus,
    CloudwatchEventEndpointReplicationConfig? replicationConfig,
    required CloudwatchEventEndpointRoutingConfig routingConfig,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'description': ?description,
           'name': name,
           'region': ?region,
           'role_arn': ?roleArn?.encodeAs('arn'),
           'event_bus': TfArg.literal([for (final e in eventBus) e.encode()]),
           if (replicationConfig != null)
             'replication_config': TfArg.literal(replicationConfig.encode()),
           'routing_config': TfArg.literal(routingConfig.encode()),
         },
       );

  static const String tfType = 'aws_cloudwatch_event_endpoint';

  @override
  Set<String> get sensitiveFields => _awsCloudwatchEventEndpointSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsCloudwatchEventEndpoint>`.
  RefTo<AwsCloudwatchEventEndpoint> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `endpoint_url` attribute.
  TfRef<String> get endpointUrl =>
      TfRef.attribute<String>(this, 'endpoint_url');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `role_arn` attribute.
  TfRef<String> get roleArn => TfRef.attribute<String>(this, 'role_arn');
}
