// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

/// Sensitive field paths for `aws_eks_cluster_versions`.
const Set<String> _awsEksClusterVersionsSensitive = <String>{};

/// Data Eks Cluster Versions Version enum for `version_status`.
extension type const DataEksClusterVersionsVersionStatus._(TfArg<String> _)
    implements TfArg<String> {
  DataEksClusterVersionsVersionStatus.variable(String name)
    : this._(TfArg.variable(name));
  DataEksClusterVersionsVersionStatus.expression(String template)
    : this._(TfArg.expression(template));
  const DataEksClusterVersionsVersionStatus.arg(TfArg<String> arg)
    : this._(arg);

  static const unsupported = DataEksClusterVersionsVersionStatus._(
    TfArgLiteral('UNSUPPORTED'),
  );
  static const standardSupport = DataEksClusterVersionsVersionStatus._(
    TfArgLiteral('STANDARD_SUPPORT'),
  );
  static const extendedSupport = DataEksClusterVersionsVersionStatus._(
    TfArgLiteral('EXTENDED_SUPPORT'),
  );

  static const List<DataEksClusterVersionsVersionStatus> values = [
    unsupported,
    standardSupport,
    extendedSupport,
  ];
}

/// Factory wrapper for `aws_eks_cluster_versions`.
final class DataAwsEksClusterVersions extends Data {
  DataAwsEksClusterVersions(
    super.localName, {
    TfArg<String>? clusterType,
    TfArg<List<String>>? clusterVersionsOnly,
    TfArg<bool>? defaultOnly,
    TfArg<bool>? includeAll,
    TfArg<String>? region,
    DataEksClusterVersionsVersionStatus? versionStatus,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'cluster_type': ?clusterType,
           'cluster_versions_only': ?clusterVersionsOnly,
           'default_only': ?defaultOnly,
           'include_all': ?includeAll,
           'region': ?region,
           'version_status': ?versionStatus,
         },
       );

  static const String tfType = 'aws_eks_cluster_versions';

  @override
  Set<String> get sensitiveFields => _awsEksClusterVersionsSensitive;

  /// Reference to `cluster_versions` attribute.
  TfRef<List<Map<String, Object?>>> get clusterVersions =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'cluster_versions');

  /// Reference to `cluster_type` attribute.
  TfRef<String> get clusterType =>
      TfRef.attribute<String>(this, 'cluster_type');

  /// Reference to `cluster_versions_only` attribute.
  TfRef<List<String>> get clusterVersionsOnly =>
      TfRef.attribute<List<String>>(this, 'cluster_versions_only');

  /// Reference to `default_only` attribute.
  TfRef<bool> get defaultOnly => TfRef.attribute<bool>(this, 'default_only');

  /// Reference to `include_all` attribute.
  TfRef<bool> get includeAll => TfRef.attribute<bool>(this, 'include_all');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `version_status` attribute.
  TfRef<String> get versionStatus =>
      TfRef.attribute<String>(this, 'version_status');
}
