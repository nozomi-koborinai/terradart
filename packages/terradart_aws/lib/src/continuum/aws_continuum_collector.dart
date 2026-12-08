// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
// ignore_for_file: prefer_relative_imports
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../iam/aws_iam_role.dart' show AwsIamRole;

/// Sensitive field paths for `aws_continuum_collector`.
const Set<String> _awsContinuumCollectorSensitive = <String>{
  'kubernetes_cluster_role.external_id',
};

/// Continuum Collector enum for `type`.
extension type const ContinuumCollectorType._(TfArg<String> _)
    implements TfArg<String> {
  ContinuumCollectorType.variable(String name) : this._(TfArg.variable(name));
  ContinuumCollectorType.expression(String template)
    : this._(TfArg.expression(template));
  const ContinuumCollectorType.arg(TfArg<String> arg) : this._(arg);

  static const awsCollector = ContinuumCollectorType._(
    TfArgLiteral('AWS_COLLECTOR'),
  );

  static const List<ContinuumCollectorType> values = [awsCollector];
}

/// Typed helper for the `kubernetes_cluster_role` block of
/// `aws_continuum_collector` (derived from provider schema).
@immutable
final class ContinuumCollectorKubernetesClusterRole {
  const ContinuumCollectorKubernetesClusterRole({
    this.externalId,
    required this.roleArn,
  });

  final Sensitive<String>? externalId;

  final RefTo<AwsIamRole> roleArn;

  @internal
  Map<String, Object?> encode() => {
    'external_id': ?externalId?.toTfJson(),
    'role_arn': roleArn.encodeAs('arn').toTfJson(),
  };
}

/// Factory wrapper for `aws_continuum_collector`.
final class AwsContinuumCollector extends Resource {
  static const String tfType = 'aws_continuum_collector';

  AwsContinuumCollector(
    super.localName, {
    TfArg<String>? region,
    ContinuumCollectorType? type,
    List<ContinuumCollectorKubernetesClusterRole>? kubernetesClusterRole,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'region': ?region,
           'type': ?type,
           if (kubernetesClusterRole != null)
             'kubernetes_cluster_role': TfArg.literal([
               for (final e in kubernetesClusterRole) e.encode(),
             ]),
         },
       );

  @override
  Set<String> get sensitiveFields => _awsContinuumCollectorSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsContinuumCollector>`.
  RefTo<AwsContinuumCollector> get ref => RefTo.of(this);

  /// Reference to `collector_arn` attribute.
  TfRef<String> get collectorArn =>
      TfRef.attribute<String>(this, 'collector_arn');

  /// Reference to `collector_id` attribute.
  TfRef<String> get collectorId =>
      TfRef.attribute<String>(this, 'collector_id');

  /// Reference to `config_recorder_arn` attribute.
  TfRef<String> get configRecorderArn =>
      TfRef.attribute<String>(this, 'config_recorder_arn');

  /// Reference to `created_at` attribute.
  TfRef<String> get createdAt => TfRef.attribute<String>(this, 'created_at');

  /// Reference to `status` attribute.
  TfRef<String> get status => TfRef.attribute<String>(this, 'status');

  /// Reference to `updated_at` attribute.
  TfRef<String> get updatedAt => TfRef.attribute<String>(this, 'updated_at');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `type` attribute.
  TfRef<String> get type => TfRef.attribute<String>(this, 'type');
}
