// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../iam/aws_iam_role.dart' show AwsIamRole;
import '../redshift/aws_redshift_cluster.dart' show AwsRedshiftCluster;

/// Sensitive field paths for `aws_redshift_cluster_iam_roles`.
const Set<String> _awsRedshiftClusterIamRolesSensitive = <String>{};

/// Factory wrapper for `aws_redshift_cluster_iam_roles`.
final class AwsRedshiftClusterIamRoles extends Resource {
  AwsRedshiftClusterIamRoles(
    super.localName, {
    required RefTo<AwsRedshiftCluster> clusterIdentifier,
    TfArg<String>? defaultIamRoleArn,
    TfArg<List<RefTo<AwsIamRole>>>? iamRoleArns,
    TfArg<String>? region,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'cluster_identifier': clusterIdentifier.encodeAs(
             'cluster_identifier',
           ),
           'default_iam_role_arn': ?defaultIamRoleArn,
           'iam_role_arns': ?iamRoleArns?.encodeAs('arn'),
           'region': ?region,
         },
       );

  static const String tfType = 'aws_redshift_cluster_iam_roles';

  @override
  Set<String> get sensitiveFields => _awsRedshiftClusterIamRolesSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsRedshiftClusterIamRoles>`.
  RefTo<AwsRedshiftClusterIamRoles> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `cluster_identifier` attribute.
  TfRef<String> get clusterIdentifier =>
      TfRef.attribute<String>(this, 'cluster_identifier');

  /// Reference to `default_iam_role_arn` attribute.
  TfRef<String> get defaultIamRoleArn =>
      TfRef.attribute<String>(this, 'default_iam_role_arn');

  /// Reference to `iam_role_arns` attribute.
  TfRef<List<String>> get iamRoleArns =>
      TfRef.attribute<List<String>>(this, 'iam_role_arns');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
