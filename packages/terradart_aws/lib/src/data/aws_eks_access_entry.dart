// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../eks/aws_eks_access_entry.dart';
import '../eks/aws_eks_cluster.dart' show AwsEksCluster;

/// Sensitive field paths for `aws_eks_access_entry`.
const Set<String> _awsEksAccessEntrySensitive = <String>{};

/// Factory wrapper for `aws_eks_access_entry`.
final class DataAwsEksAccessEntry extends Data {
  DataAwsEksAccessEntry(
    super.localName, {
    required RefTo<AwsEksCluster> clusterName,
    required TfArg<String> principalArn,
    TfArg<String>? region,
    TfArg<Map<String, String>>? tags,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'cluster_name': clusterName.encodeAs('name'),
           'principal_arn': principalArn,
           'region': ?region,
           'tags': ?tags,
         },
       );

  static const String tfType = 'aws_eks_access_entry';

  @override
  Set<String> get sensitiveFields => _awsEksAccessEntrySensitive;

  /// A reference to the `aws_eks_access_entry` this data source reads, for
  /// arguments typed `RefTo<AwsEksAccessEntry>`.
  RefTo<AwsEksAccessEntry> get ref => refAs<AwsEksAccessEntry>();

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `access_entry_arn` attribute.
  TfRef<String> get accessEntryArn =>
      TfRef.attribute<String>(this, 'access_entry_arn');

  /// Reference to `created_at` attribute.
  TfRef<String> get createdAt => TfRef.attribute<String>(this, 'created_at');

  /// Reference to `kubernetes_groups` attribute.
  TfRef<List<String>> get kubernetesGroups =>
      TfRef.attribute<List<String>>(this, 'kubernetes_groups');

  /// Reference to `modified_at` attribute.
  TfRef<String> get modifiedAt => TfRef.attribute<String>(this, 'modified_at');

  /// Reference to `type` attribute.
  TfRef<String> get type => TfRef.attribute<String>(this, 'type');

  /// Reference to `user_name` attribute.
  TfRef<String> get userName => TfRef.attribute<String>(this, 'user_name');

  /// Reference to `cluster_name` attribute.
  TfRef<String> get clusterName =>
      TfRef.attribute<String>(this, 'cluster_name');

  /// Reference to `principal_arn` attribute.
  TfRef<String> get principalArn =>
      TfRef.attribute<String>(this, 'principal_arn');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');
}
