// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../emr/aws_emr_cluster.dart' show AwsEmrCluster;

/// Sensitive field paths for `aws_emr_instance_group`.
const Set<String> _awsEmrInstanceGroupSensitive = <String>{};

/// Typed helper for the `ebs_config` block of
/// `aws_emr_instance_group` (derived from provider schema).
@immutable
final class EmrInstanceGroupEbsConfig {
  const EmrInstanceGroupEbsConfig({
    this.iops,
    required this.size,
    required this.type,
    this.volumesPerInstance,
  });

  final TfArg<num>? iops;

  final TfArg<num> size;

  final EmrInstanceGroupType type;

  final TfArg<num>? volumesPerInstance;

  @internal
  Map<String, Object?> encode() => {
    'iops': ?iops?.toTfJson(),
    'size': size.toTfJson(),
    'type': type.toTfJson(),
    'volumes_per_instance': ?volumesPerInstance?.toTfJson(),
  };
}

/// `type` — derived from the provider schema description.
extension type const EmrInstanceGroupType._(TfArg<String> _)
    implements TfArg<String> {
  EmrInstanceGroupType.variable(String name) : this._(TfArg.variable(name));
  EmrInstanceGroupType.expression(String template)
    : this._(TfArg.expression(template));
  const EmrInstanceGroupType.arg(TfArg<String> arg) : this._(arg);

  static const gp3 = EmrInstanceGroupType._(TfArgLiteral('gp3'));
  static const gp2 = EmrInstanceGroupType._(TfArgLiteral('gp2'));
  static const io1 = EmrInstanceGroupType._(TfArgLiteral('io1'));
  static const io2 = EmrInstanceGroupType._(TfArgLiteral('io2'));
  static const standard = EmrInstanceGroupType._(TfArgLiteral('standard'));
  static const st1 = EmrInstanceGroupType._(TfArgLiteral('st1'));
  static const sc1 = EmrInstanceGroupType._(TfArgLiteral('sc1'));

  static const List<EmrInstanceGroupType> values = [
    gp3,
    gp2,
    io1,
    io2,
    standard,
    st1,
    sc1,
  ];
}

/// Factory wrapper for `aws_emr_instance_group`.
final class AwsEmrInstanceGroup extends Resource {
  AwsEmrInstanceGroup(
    super.localName, {
    TfArg<String>? autoscalingPolicy,
    TfArg<String>? bidPrice,
    required RefTo<AwsEmrCluster> clusterId,
    TfArg<String>? configurationsJson,
    TfArg<bool>? ebsOptimized,
    TfArg<num>? instanceCount,
    required TfArg<String> instanceType,
    TfArg<String>? name,
    TfArg<String>? region,
    List<EmrInstanceGroupEbsConfig>? ebsConfig,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'autoscaling_policy': ?autoscalingPolicy,
           'bid_price': ?bidPrice,
           'cluster_id': clusterId.encodeAs('id'),
           'configurations_json': ?configurationsJson,
           'ebs_optimized': ?ebsOptimized,
           'instance_count': ?instanceCount,
           'instance_type': instanceType,
           'name': ?name,
           'region': ?region,
           if (ebsConfig != null)
             'ebs_config': TfArg.literal([
               for (final e in ebsConfig) e.encode(),
             ]),
         },
       );

  static const String tfType = 'aws_emr_instance_group';

  @override
  Set<String> get sensitiveFields => _awsEmrInstanceGroupSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsEmrInstanceGroup>`.
  RefTo<AwsEmrInstanceGroup> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `running_instance_count` attribute.
  TfRef<num> get runningInstanceCount =>
      TfRef.attribute<num>(this, 'running_instance_count');

  /// Reference to `status` attribute.
  TfRef<String> get status => TfRef.attribute<String>(this, 'status');

  /// Reference to `autoscaling_policy` attribute.
  TfRef<String> get autoscalingPolicy =>
      TfRef.attribute<String>(this, 'autoscaling_policy');

  /// Reference to `bid_price` attribute.
  TfRef<String> get bidPrice => TfRef.attribute<String>(this, 'bid_price');

  /// Reference to `cluster_id` attribute.
  TfRef<String> get clusterId => TfRef.attribute<String>(this, 'cluster_id');

  /// Reference to `configurations_json` attribute.
  TfRef<String> get configurationsJson =>
      TfRef.attribute<String>(this, 'configurations_json');

  /// Reference to `ebs_optimized` attribute.
  TfRef<bool> get ebsOptimized => TfRef.attribute<bool>(this, 'ebs_optimized');

  /// Reference to `instance_count` attribute.
  TfRef<num> get instanceCount => TfRef.attribute<num>(this, 'instance_count');

  /// Reference to `instance_type` attribute.
  TfRef<String> get instanceType =>
      TfRef.attribute<String>(this, 'instance_type');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
