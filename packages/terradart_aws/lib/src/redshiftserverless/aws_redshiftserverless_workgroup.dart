// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../ec2/aws_security_group.dart' show AwsSecurityGroup;
import '../ec2/aws_subnet.dart' show AwsSubnet;
import '../redshiftserverless/aws_redshiftserverless_namespace.dart'
    show AwsRedshiftserverlessNamespace;

/// Sensitive field paths for `aws_redshiftserverless_workgroup`.
const Set<String> _awsRedshiftserverlessWorkgroupSensitive = <String>{};

/// Typed helper for the `config_parameter` block of
/// `aws_redshiftserverless_workgroup` (derived from provider schema).
@immutable
final class RedshiftserverlessWorkgroupConfigParameter {
  const RedshiftserverlessWorkgroupConfigParameter({
    required this.parameterKey,
    required this.parameterValue,
  });

  final TfArg<String> parameterKey;

  final TfArg<String> parameterValue;

  @internal
  Map<String, Object?> encode() => {
    'parameter_key': parameterKey.toTfJson(),
    'parameter_value': parameterValue.toTfJson(),
  };
}

/// Typed helper for the `price_performance_target` block of
/// `aws_redshiftserverless_workgroup` (derived from provider schema).
@immutable
final class RedshiftserverlessWorkgroupPricePerformanceTarget {
  const RedshiftserverlessWorkgroupPricePerformanceTarget({
    required this.enabled,
    this.level,
  });

  final TfArg<bool> enabled;

  final TfArg<num>? level;

  @internal
  Map<String, Object?> encode() => {
    'enabled': enabled.toTfJson(),
    'level': ?level?.toTfJson(),
  };
}

/// Factory wrapper for `aws_redshiftserverless_workgroup`.
final class AwsRedshiftserverlessWorkgroup extends Resource {
  AwsRedshiftserverlessWorkgroup(
    super.localName, {
    TfArg<num>? baseCapacity,
    TfArg<bool>? enhancedVpcRouting,
    TfArg<num>? maxCapacity,
    required RefTo<AwsRedshiftserverlessNamespace> namespaceName,
    TfArg<num>? port,
    TfArg<bool>? publiclyAccessible,
    TfArg<String>? region,
    TfArg<List<RefTo<AwsSecurityGroup>>>? securityGroupIds,
    TfArg<List<RefTo<AwsSubnet>>>? subnetIds,
    TfArg<Map<String, String>>? tags,
    TfArg<String>? trackName,
    required TfArg<String> workgroupName,
    List<RedshiftserverlessWorkgroupConfigParameter>? configParameter,
    RedshiftserverlessWorkgroupPricePerformanceTarget? pricePerformanceTarget,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'base_capacity': ?baseCapacity,
           'enhanced_vpc_routing': ?enhancedVpcRouting,
           'max_capacity': ?maxCapacity,
           'namespace_name': namespaceName.encodeAs('namespace_name'),
           'port': ?port,
           'publicly_accessible': ?publiclyAccessible,
           'region': ?region,
           'security_group_ids': ?securityGroupIds?.encodeAs('id'),
           'subnet_ids': ?subnetIds?.encodeAs('id'),
           'tags': ?tags,
           'track_name': ?trackName,
           'workgroup_name': workgroupName,
           if (configParameter != null)
             'config_parameter': TfArg.literal([
               for (final e in configParameter) e.encode(),
             ]),
           if (pricePerformanceTarget != null)
             'price_performance_target': TfArg.literal(
               pricePerformanceTarget.encode(),
             ),
         },
       );

  static const String tfType = 'aws_redshiftserverless_workgroup';

  @override
  Set<String> get sensitiveFields => _awsRedshiftserverlessWorkgroupSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsRedshiftserverlessWorkgroup>`.
  RefTo<AwsRedshiftserverlessWorkgroup> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `endpoint` attribute.
  TfRef<List<Map<String, Object?>>> get endpoint =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'endpoint');

  /// Reference to `workgroup_id` attribute.
  TfRef<String> get workgroupId =>
      TfRef.attribute<String>(this, 'workgroup_id');

  /// Reference to `base_capacity` attribute.
  TfRef<num> get baseCapacity => TfRef.attribute<num>(this, 'base_capacity');

  /// Reference to `enhanced_vpc_routing` attribute.
  TfRef<bool> get enhancedVpcRouting =>
      TfRef.attribute<bool>(this, 'enhanced_vpc_routing');

  /// Reference to `max_capacity` attribute.
  TfRef<num> get maxCapacity => TfRef.attribute<num>(this, 'max_capacity');

  /// Reference to `namespace_name` attribute.
  TfRef<String> get namespaceName =>
      TfRef.attribute<String>(this, 'namespace_name');

  /// Reference to `port` attribute.
  TfRef<num> get port => TfRef.attribute<num>(this, 'port');

  /// Reference to `publicly_accessible` attribute.
  TfRef<bool> get publiclyAccessible =>
      TfRef.attribute<bool>(this, 'publicly_accessible');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `security_group_ids` attribute.
  TfRef<List<String>> get securityGroupIds =>
      TfRef.attribute<List<String>>(this, 'security_group_ids');

  /// Reference to `subnet_ids` attribute.
  TfRef<List<String>> get subnetIds =>
      TfRef.attribute<List<String>>(this, 'subnet_ids');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');

  /// Reference to `track_name` attribute.
  TfRef<String> get trackName => TfRef.attribute<String>(this, 'track_name');

  /// Reference to `workgroup_name` attribute.
  TfRef<String> get workgroupName =>
      TfRef.attribute<String>(this, 'workgroup_name');
}
