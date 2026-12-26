// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../s3/aws_s3_bucket.dart' show AwsS3Bucket;
import '../s3/aws_s3_object.dart' show AwsS3Object;

/// Sensitive field paths for `aws_lb_trust_store`.
const Set<String> _awsLbTrustStoreSensitive = <String>{};

/// At most one of `name`, `name_prefix` on `aws_lb_trust_store`: the provider rejects
/// more than one, so each variant sets one of them and a
/// null choice sets none.
///
/// Pick one with a dot shorthand: `.name(...)`.
sealed class LbTrustStoreName {
  const LbTrustStoreName();

  /// Sets `name`.
  const factory LbTrustStoreName.name(TfArg<String> name) =
      LbTrustStoreNameChoice;

  /// Sets `name_prefix`.
  const factory LbTrustStoreName.namePrefix(TfArg<String> namePrefix) =
      LbTrustStoreNamePrefix;

  /// The Terraform argument this choice sets.
  @internal
  String get blockKey;

  @internal
  Map<String, Object?> encode();

  /// The resource arguments behind [encode], as the caller's
  /// [TfArg]s.
  @internal
  Map<String, TfArg<Object?>> get argMap;
}

/// The [LbTrustStoreName.name] choice: sets `name`.
final class LbTrustStoreNameChoice extends LbTrustStoreName {
  const LbTrustStoreNameChoice(this.name);

  final TfArg<String> name;

  @internal
  @override
  String get blockKey => 'name';

  @internal
  @override
  Map<String, Object?> encode() => {'name': name.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'name': name};
}

/// The [LbTrustStoreName.namePrefix] choice: sets `name_prefix`.
final class LbTrustStoreNamePrefix extends LbTrustStoreName {
  const LbTrustStoreNamePrefix(this.namePrefix);

  final TfArg<String> namePrefix;

  @internal
  @override
  String get blockKey => 'name_prefix';

  @internal
  @override
  Map<String, Object?> encode() => {'name_prefix': namePrefix.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'name_prefix': namePrefix};
}

/// Factory wrapper for `aws_lb_trust_store`.
final class AwsLbTrustStore extends Resource {
  AwsLbTrustStore(
    super.localName, {
    required RefTo<AwsS3Bucket> caCertificatesBundleS3Bucket,
    required RefTo<AwsS3Object> caCertificatesBundleS3Key,
    TfArg<String>? caCertificatesBundleS3ObjectVersion,
    LbTrustStoreName? name,
    TfArg<String>? region,
    TfArg<Map<String, String>>? tags,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'ca_certificates_bundle_s3_bucket': caCertificatesBundleS3Bucket
               .encodeAs('bucket'),
           'ca_certificates_bundle_s3_key': caCertificatesBundleS3Key.encodeAs(
             'key',
           ),
           'ca_certificates_bundle_s3_object_version':
               ?caCertificatesBundleS3ObjectVersion,
           ...?name?.argMap,
           'region': ?region,
           'tags': ?tags,
         },
       );

  static const String tfType = 'aws_lb_trust_store';

  @override
  Set<String> get sensitiveFields => _awsLbTrustStoreSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsLbTrustStore>`.
  RefTo<AwsLbTrustStore> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `arn_suffix` attribute.
  TfRef<String> get arnSuffix => TfRef.attribute<String>(this, 'arn_suffix');

  /// Reference to `ca_certificates_bundle_s3_bucket` attribute.
  TfRef<String> get caCertificatesBundleS3Bucket =>
      TfRef.attribute<String>(this, 'ca_certificates_bundle_s3_bucket');

  /// Reference to `ca_certificates_bundle_s3_key` attribute.
  TfRef<String> get caCertificatesBundleS3Key =>
      TfRef.attribute<String>(this, 'ca_certificates_bundle_s3_key');

  /// Reference to `ca_certificates_bundle_s3_object_version` attribute.
  TfRef<String> get caCertificatesBundleS3ObjectVersion =>
      TfRef.attribute<String>(this, 'ca_certificates_bundle_s3_object_version');

  /// Reference to `name_prefix` attribute.
  TfRef<String> get namePrefix => TfRef.attribute<String>(this, 'name_prefix');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');
}
