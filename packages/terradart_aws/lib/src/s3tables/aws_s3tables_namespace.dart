// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../s3tables/aws_s3tables_table_bucket.dart' show AwsS3tablesTableBucket;

/// Sensitive field paths for `aws_s3tables_namespace`.
const Set<String> _awsS3tablesNamespaceSensitive = <String>{};

/// Factory wrapper for `aws_s3tables_namespace`.
final class AwsS3tablesNamespace extends Resource {
  AwsS3tablesNamespace(
    super.localName, {
    required TfArg<String> namespace,
    TfArg<String>? region,
    required RefTo<AwsS3tablesTableBucket> tableBucketArn,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'namespace': namespace,
           'region': ?region,
           'table_bucket_arn': tableBucketArn.encodeAs('arn'),
         },
       );

  static const String tfType = 'aws_s3tables_namespace';

  @override
  Set<String> get sensitiveFields => _awsS3tablesNamespaceSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsS3tablesNamespace>`.
  RefTo<AwsS3tablesNamespace> get ref => RefTo.of(this);

  /// Reference to `created_at` attribute.
  TfRef<String> get createdAt => TfRef.attribute<String>(this, 'created_at');

  /// Reference to `created_by` attribute.
  TfRef<String> get createdBy => TfRef.attribute<String>(this, 'created_by');

  /// Reference to `owner_account_id` attribute.
  TfRef<String> get ownerAccountId =>
      TfRef.attribute<String>(this, 'owner_account_id');

  /// Reference to `namespace` attribute.
  TfRef<String> get namespace => TfRef.attribute<String>(this, 'namespace');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `table_bucket_arn` attribute.
  TfRef<String> get tableBucketArn =>
      TfRef.attribute<String>(this, 'table_bucket_arn');
}
