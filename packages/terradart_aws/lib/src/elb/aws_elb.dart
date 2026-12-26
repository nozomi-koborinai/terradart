// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../ec2/aws_instance.dart' show AwsInstance;
import '../ec2/aws_security_group.dart' show AwsSecurityGroup;
import '../ec2/aws_subnet.dart' show AwsSubnet;
import '../iam/aws_iam_server_certificate.dart' show AwsIamServerCertificate;
import '../s3/aws_s3_bucket.dart' show AwsS3Bucket;

/// Sensitive field paths for `aws_elb`.
const Set<String> _awsElbSensitive = <String>{};

/// Elb Desync Mitigation enum for `desync_mitigation_mode`.
extension type const ElbDesyncMitigationMode._(TfArg<String> _)
    implements TfArg<String> {
  ElbDesyncMitigationMode.variable(String name) : this._(TfArg.variable(name));
  ElbDesyncMitigationMode.expression(String template)
    : this._(TfArg.expression(template));
  const ElbDesyncMitigationMode.arg(TfArg<String> arg) : this._(arg);

  static const monitor = ElbDesyncMitigationMode._(TfArgLiteral('monitor'));
  static const defensive = ElbDesyncMitigationMode._(TfArgLiteral('defensive'));
  static const strictest = ElbDesyncMitigationMode._(TfArgLiteral('strictest'));

  static const List<ElbDesyncMitigationMode> values = [
    monitor,
    defensive,
    strictest,
  ];
}

/// At most one of `name`, `name_prefix` on `aws_elb`: the provider rejects
/// more than one, so each variant sets one of them and a
/// null choice sets none.
///
/// Pick one with a dot shorthand: `.name(...)`.
sealed class ElbName {
  const ElbName();

  /// Sets `name`.
  const factory ElbName.name(TfArg<String> name) = ElbNameChoice;

  /// Sets `name_prefix`.
  const factory ElbName.namePrefix(TfArg<String> namePrefix) = ElbNamePrefix;

  /// The Terraform argument this choice sets.
  @internal
  String get blockKey;

  @internal
  Map<String, Object?> encode();

  /// The resource arguments behind [encode], as the caller's
  /// [TfArg]s.
  @internal
  Map<String, TfArg<Object?>> get argMap;
}

/// The [ElbName.name] choice: sets `name`.
final class ElbNameChoice extends ElbName {
  const ElbNameChoice(this.name);

  final TfArg<String> name;

  @internal
  @override
  String get blockKey => 'name';

  @internal
  @override
  Map<String, Object?> encode() => {'name': name.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'name': name};
}

/// The [ElbName.namePrefix] choice: sets `name_prefix`.
final class ElbNamePrefix extends ElbName {
  const ElbNamePrefix(this.namePrefix);

  final TfArg<String> namePrefix;

  @internal
  @override
  String get blockKey => 'name_prefix';

  @internal
  @override
  Map<String, Object?> encode() => {'name_prefix': namePrefix.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'name_prefix': namePrefix};
}

/// Typed helper for the `access_logs` block of
/// `aws_elb` (derived from provider schema).
@immutable
final class ElbAccessLogs {
  const ElbAccessLogs({
    required this.bucket,
    this.bucketPrefix,
    this.enabled,
    this.interval,
  });

  final RefTo<AwsS3Bucket> bucket;

  final TfArg<String>? bucketPrefix;

  final TfArg<bool>? enabled;

  final TfArg<num>? interval;

  @internal
  Map<String, Object?> encode() => {
    'bucket': bucket.encodeAs('id').toTfJson(),
    'bucket_prefix': ?bucketPrefix?.toTfJson(),
    'enabled': ?enabled?.toTfJson(),
    'interval': ?interval?.toTfJson(),
  };
}

/// Typed helper for the `health_check` block of
/// `aws_elb` (derived from provider schema).
@immutable
final class ElbHealthCheck {
  const ElbHealthCheck({
    required this.healthyThreshold,
    required this.interval,
    required this.target,
    required this.timeout,
    required this.unhealthyThreshold,
  });

  final TfArg<num> healthyThreshold;

  final TfArg<num> interval;

  final TfArg<String> target;

  final TfArg<num> timeout;

  final TfArg<num> unhealthyThreshold;

  @internal
  Map<String, Object?> encode() => {
    'healthy_threshold': healthyThreshold.toTfJson(),
    'interval': interval.toTfJson(),
    'target': target.toTfJson(),
    'timeout': timeout.toTfJson(),
    'unhealthy_threshold': unhealthyThreshold.toTfJson(),
  };
}

/// Typed helper for the `listener` block of
/// `aws_elb` (derived from provider schema).
@immutable
final class ElbListener {
  const ElbListener({
    required this.instancePort,
    required this.instanceProtocol,
    required this.lbPort,
    required this.lbProtocol,
    this.sslCertificateId,
  });

  final TfArg<num> instancePort;

  final ElbInstanceProtocol instanceProtocol;

  final TfArg<num> lbPort;

  final ElbLbProtocol lbProtocol;

  final RefTo<AwsIamServerCertificate>? sslCertificateId;

  @internal
  Map<String, Object?> encode() => {
    'instance_port': instancePort.toTfJson(),
    'instance_protocol': instanceProtocol.toTfJson(),
    'lb_port': lbPort.toTfJson(),
    'lb_protocol': lbProtocol.toTfJson(),
    'ssl_certificate_id': ?sslCertificateId?.encodeAs('arn').toTfJson(),
  };
}

/// `instance_protocol` — derived from the provider schema description.
extension type const ElbInstanceProtocol._(TfArg<String> _)
    implements TfArg<String> {
  ElbInstanceProtocol.variable(String name) : this._(TfArg.variable(name));
  ElbInstanceProtocol.expression(String template)
    : this._(TfArg.expression(template));
  const ElbInstanceProtocol.arg(TfArg<String> arg) : this._(arg);

  static const http = ElbInstanceProtocol._(TfArgLiteral('HTTP'));
  static const https = ElbInstanceProtocol._(TfArgLiteral('HTTPS'));
  static const ssl = ElbInstanceProtocol._(TfArgLiteral('SSL'));
  static const tcp = ElbInstanceProtocol._(TfArgLiteral('TCP'));

  static const List<ElbInstanceProtocol> values = [http, https, ssl, tcp];
}

/// `lb_protocol` — derived from the provider schema description.
extension type const ElbLbProtocol._(TfArg<String> _) implements TfArg<String> {
  ElbLbProtocol.variable(String name) : this._(TfArg.variable(name));
  ElbLbProtocol.expression(String template)
    : this._(TfArg.expression(template));
  const ElbLbProtocol.arg(TfArg<String> arg) : this._(arg);

  static const http = ElbLbProtocol._(TfArgLiteral('HTTP'));
  static const https = ElbLbProtocol._(TfArgLiteral('HTTPS'));
  static const ssl = ElbLbProtocol._(TfArgLiteral('SSL'));
  static const tcp = ElbLbProtocol._(TfArgLiteral('TCP'));

  static const List<ElbLbProtocol> values = [http, https, ssl, tcp];
}

/// Factory wrapper for `aws_elb`.
final class AwsElb extends Resource {
  AwsElb(
    super.localName, {
    TfArg<List<String>>? availabilityZones,
    TfArg<bool>? connectionDraining,
    TfArg<num>? connectionDrainingTimeout,
    TfArg<bool>? crossZoneLoadBalancing,
    ElbDesyncMitigationMode? desyncMitigationMode,
    TfArg<num>? idleTimeout,
    TfArg<List<RefTo<AwsInstance>>>? instances,
    TfArg<bool>? internal,
    ElbName? name,
    TfArg<String>? region,
    TfArg<List<RefTo<AwsSecurityGroup>>>? securityGroups,
    TfArg<String>? sourceSecurityGroup,
    TfArg<List<RefTo<AwsSubnet>>>? subnets,
    TfArg<Map<String, String>>? tags,
    ElbAccessLogs? accessLogs,
    ElbHealthCheck? healthCheck,
    required List<ElbListener> listener,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'availability_zones': ?availabilityZones,
           'connection_draining': ?connectionDraining,
           'connection_draining_timeout': ?connectionDrainingTimeout,
           'cross_zone_load_balancing': ?crossZoneLoadBalancing,
           'desync_mitigation_mode': ?desyncMitigationMode,
           'idle_timeout': ?idleTimeout,
           'instances': ?instances?.encodeAs('id'),
           'internal': ?internal,
           ...?name?.argMap,
           'region': ?region,
           'security_groups': ?securityGroups?.encodeAs('id'),
           'source_security_group': ?sourceSecurityGroup,
           'subnets': ?subnets?.encodeAs('id'),
           'tags': ?tags,
           if (accessLogs != null)
             'access_logs': TfArg.literal(accessLogs.encode()),
           if (healthCheck != null)
             'health_check': TfArg.literal(healthCheck.encode()),
           'listener': TfArg.literal([for (final e in listener) e.encode()]),
         },
       );

  static const String tfType = 'aws_elb';

  @override
  Set<String> get sensitiveFields => _awsElbSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsElb>`.
  RefTo<AwsElb> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `dns_name` attribute.
  TfRef<String> get dnsName => TfRef.attribute<String>(this, 'dns_name');

  /// Reference to `source_security_group_id` attribute.
  TfRef<String> get sourceSecurityGroupId =>
      TfRef.attribute<String>(this, 'source_security_group_id');

  /// Reference to `zone_id` attribute.
  TfRef<String> get zoneId => TfRef.attribute<String>(this, 'zone_id');

  /// Reference to `availability_zones` attribute.
  TfRef<List<String>> get availabilityZones =>
      TfRef.attribute<List<String>>(this, 'availability_zones');

  /// Reference to `connection_draining` attribute.
  TfRef<bool> get connectionDraining =>
      TfRef.attribute<bool>(this, 'connection_draining');

  /// Reference to `connection_draining_timeout` attribute.
  TfRef<num> get connectionDrainingTimeout =>
      TfRef.attribute<num>(this, 'connection_draining_timeout');

  /// Reference to `cross_zone_load_balancing` attribute.
  TfRef<bool> get crossZoneLoadBalancing =>
      TfRef.attribute<bool>(this, 'cross_zone_load_balancing');

  /// Reference to `desync_mitigation_mode` attribute.
  TfRef<String> get desyncMitigationMode =>
      TfRef.attribute<String>(this, 'desync_mitigation_mode');

  /// Reference to `idle_timeout` attribute.
  TfRef<num> get idleTimeout => TfRef.attribute<num>(this, 'idle_timeout');

  /// Reference to `instances` attribute.
  TfRef<List<String>> get instances =>
      TfRef.attribute<List<String>>(this, 'instances');

  /// Reference to `internal` attribute.
  TfRef<bool> get internal => TfRef.attribute<bool>(this, 'internal');

  /// Reference to `name_prefix` attribute.
  TfRef<String> get namePrefix => TfRef.attribute<String>(this, 'name_prefix');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `security_groups` attribute.
  TfRef<List<String>> get securityGroups =>
      TfRef.attribute<List<String>>(this, 'security_groups');

  /// Reference to `source_security_group` attribute.
  TfRef<String> get sourceSecurityGroup =>
      TfRef.attribute<String>(this, 'source_security_group');

  /// Reference to `subnets` attribute.
  TfRef<List<String>> get subnets =>
      TfRef.attribute<List<String>>(this, 'subnets');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');
}
