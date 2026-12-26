// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../s3/aws_s3_access_point.dart' show AwsS3AccessPoint;

/// Sensitive field paths for `aws_s3control_directory_bucket_access_point_scope`.
const Set<String> _awsS3controlDirectoryBucketAccessPointScopeSensitive =
    <String>{};

/// Typed helper for the `scope` block of
/// `aws_s3control_directory_bucket_access_point_scope` (derived from provider schema).
@immutable
final class S3controlDirectoryBucketAccessPointScope {
  const S3controlDirectoryBucketAccessPointScope({
    this.permissions,
    this.prefixes,
  });

  final List<S3controlDirectoryBucketAccessPointScopePermissions>? permissions;

  final TfArg<List<String>>? prefixes;

  @internal
  Map<String, Object?> encode() => {
    'permissions': ?permissions?.toTfJson(),
    'prefixes': ?prefixes?.toTfJson(),
  };
}

/// `permissions` — derived from the provider schema description.
extension type const S3controlDirectoryBucketAccessPointScopePermissions._(
  TfArg<String> _
)
    implements TfArg<String> {
  S3controlDirectoryBucketAccessPointScopePermissions.variable(String name)
    : this._(TfArg.variable(name));
  S3controlDirectoryBucketAccessPointScopePermissions.expression(
    String template,
  ) : this._(TfArg.expression(template));
  const S3controlDirectoryBucketAccessPointScopePermissions.arg(
    TfArg<String> arg,
  ) : this._(arg);
  S3controlDirectoryBucketAccessPointScopePermissions.allOf(
    TfArg<List<String>> whole,
  ) : this._(TfArgAll(whole));

  static const getObject =
      S3controlDirectoryBucketAccessPointScopePermissions._(
        TfArgLiteral('GetObject'),
      );
  static const getObjectAttributes =
      S3controlDirectoryBucketAccessPointScopePermissions._(
        TfArgLiteral('GetObjectAttributes'),
      );
  static const listMultipartUploadParts =
      S3controlDirectoryBucketAccessPointScopePermissions._(
        TfArgLiteral('ListMultipartUploadParts'),
      );
  static const listBucket =
      S3controlDirectoryBucketAccessPointScopePermissions._(
        TfArgLiteral('ListBucket'),
      );
  static const listBucketMultipartUploads =
      S3controlDirectoryBucketAccessPointScopePermissions._(
        TfArgLiteral('ListBucketMultipartUploads'),
      );
  static const putObject =
      S3controlDirectoryBucketAccessPointScopePermissions._(
        TfArgLiteral('PutObject'),
      );
  static const deleteObject =
      S3controlDirectoryBucketAccessPointScopePermissions._(
        TfArgLiteral('DeleteObject'),
      );
  static const abortMultipartUpload =
      S3controlDirectoryBucketAccessPointScopePermissions._(
        TfArgLiteral('AbortMultipartUpload'),
      );

  static const List<S3controlDirectoryBucketAccessPointScopePermissions>
  values = [
    getObject,
    getObjectAttributes,
    listMultipartUploadParts,
    listBucket,
    listBucketMultipartUploads,
    putObject,
    deleteObject,
    abortMultipartUpload,
  ];
}

/// Factory wrapper for `aws_s3control_directory_bucket_access_point_scope`.
final class AwsS3controlDirectoryBucketAccessPointScope extends Resource {
  AwsS3controlDirectoryBucketAccessPointScope(
    super.localName, {
    required TfArg<String> accountId,
    required RefTo<AwsS3AccessPoint> name,
    TfArg<String>? region,
    List<S3controlDirectoryBucketAccessPointScope>? scope,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'account_id': accountId,
           'name': name.encodeAs('name'),
           'region': ?region,
           if (scope != null)
             'scope': TfArg.literal([for (final e in scope) e.encode()]),
         },
       );

  static const String tfType =
      'aws_s3control_directory_bucket_access_point_scope';

  @override
  Set<String> get sensitiveFields =>
      _awsS3controlDirectoryBucketAccessPointScopeSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsS3controlDirectoryBucketAccessPointScope>`.
  RefTo<AwsS3controlDirectoryBucketAccessPointScope> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
