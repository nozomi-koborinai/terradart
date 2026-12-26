// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../iam/aws_iam_role.dart' show AwsIamRole;
import '../s3tables/aws_s3tables_table.dart' show AwsS3tablesTable;
import '../s3tables/aws_s3tables_table_bucket.dart' show AwsS3tablesTableBucket;

/// Sensitive field paths for `aws_s3tables_table_replication`.
const Set<String> _awsS3tablesTableReplicationSensitive = <String>{};

/// Typed helper for the `rule` block of
/// `aws_s3tables_table_replication` (derived from provider schema).
@immutable
final class S3tablesTableReplicationRule {
  const S3tablesTableReplicationRule({this.destination});

  final List<S3tablesTableReplicationDestination>? destination;

  @internal
  Map<String, Object?> encode() => {
    if (destination != null)
      'destination': [for (final e in destination!) e.encode()],
  };
}

/// Typed helper for the `rule.destination` block of
/// `aws_s3tables_table_replication` (derived from provider schema).
@immutable
final class S3tablesTableReplicationDestination {
  const S3tablesTableReplicationDestination({
    required this.destinationTableBucketArn,
  });

  final RefTo<AwsS3tablesTableBucket> destinationTableBucketArn;

  @internal
  Map<String, Object?> encode() => {
    'destination_table_bucket_arn': destinationTableBucketArn
        .encodeAs('arn')
        .toTfJson(),
  };
}

/// Factory wrapper for `aws_s3tables_table_replication`.
final class AwsS3tablesTableReplication extends Resource {
  AwsS3tablesTableReplication(
    super.localName, {
    TfArg<String>? region,
    required RefTo<AwsIamRole> role,
    required RefTo<AwsS3tablesTable> tableArn,
    List<S3tablesTableReplicationRule>? rule,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'region': ?region,
           'role': role.encodeAs('arn'),
           'table_arn': tableArn.encodeAs('arn'),
           if (rule != null)
             'rule': TfArg.literal([for (final e in rule) e.encode()]),
         },
       );

  static const String tfType = 'aws_s3tables_table_replication';

  @override
  Set<String> get sensitiveFields => _awsS3tablesTableReplicationSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsS3tablesTableReplication>`.
  RefTo<AwsS3tablesTableReplication> get ref => RefTo.of(this);

  /// Reference to `version_token` attribute.
  TfRef<String> get versionToken =>
      TfRef.attribute<String>(this, 'version_token');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `role` attribute.
  TfRef<String> get role => TfRef.attribute<String>(this, 'role');

  /// Reference to `table_arn` attribute.
  TfRef<String> get tableArn => TfRef.attribute<String>(this, 'table_arn');
}
