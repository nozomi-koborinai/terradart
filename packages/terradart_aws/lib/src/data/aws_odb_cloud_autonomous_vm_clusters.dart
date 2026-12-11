// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

/// Sensitive field paths for `aws_odb_cloud_autonomous_vm_clusters`.
const Set<String> _awsOdbCloudAutonomousVmClustersSensitive = <String>{};

/// Factory wrapper for `aws_odb_cloud_autonomous_vm_clusters`.
final class DataAwsOdbCloudAutonomousVmClusters extends Data {
  DataAwsOdbCloudAutonomousVmClusters(
    super.localName, {
    TfArg<String>? region,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(terraformType: tfType, argMap: {'region': ?region});

  static const String tfType = 'aws_odb_cloud_autonomous_vm_clusters';

  @override
  Set<String> get sensitiveFields => _awsOdbCloudAutonomousVmClustersSensitive;

  /// Reference to `cloud_autonomous_vm_clusters` attribute.
  TfRef<List<Map<String, Object?>>> get cloudAutonomousVmClusters =>
      TfRef.attribute<List<Map<String, Object?>>>(
        this,
        'cloud_autonomous_vm_clusters',
      );

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
