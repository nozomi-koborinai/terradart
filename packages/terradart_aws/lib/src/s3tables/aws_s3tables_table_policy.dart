// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../s3tables/aws_s3tables_namespace.dart' show AwsS3tablesNamespace;
import '../s3tables/aws_s3tables_table_bucket.dart' show AwsS3tablesTableBucket;

/// Sensitive field paths for `aws_s3tables_table_policy`.
const Set<String> _awsS3tablesTablePolicySensitive = <String>{};

/// Factory wrapper for `aws_s3tables_table_policy`.
final class AwsS3tablesTablePolicy extends Resource {
  AwsS3tablesTablePolicy(
    super.localName, {
    required TfArg<String> name,
    required RefTo<AwsS3tablesNamespace> namespace,
    TfArg<String>? region,
    required TfArg<String> resourcePolicy,
    required RefTo<AwsS3tablesTableBucket> tableBucketArn,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'name': name,
           'namespace': namespace.encodeAs('namespace'),
           'region': ?region,
           'resource_policy': resourcePolicy,
           'table_bucket_arn': tableBucketArn.encodeAs('arn'),
         },
       );

  static const String tfType = 'aws_s3tables_table_policy';

  @override
  Set<String> get sensitiveFields => _awsS3tablesTablePolicySensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsS3tablesTablePolicy>`.
  RefTo<AwsS3tablesTablePolicy> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `namespace` attribute.
  TfRef<String> get namespace => TfRef.attribute<String>(this, 'namespace');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `resource_policy` attribute.
  TfRef<String> get resourcePolicy =>
      TfRef.attribute<String>(this, 'resource_policy');

  /// Reference to `table_bucket_arn` attribute.
  TfRef<String> get tableBucketArn =>
      TfRef.attribute<String>(this, 'table_bucket_arn');
}
