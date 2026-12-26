// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../s3/aws_s3_bucket.dart' show AwsS3Bucket;
import '../s3/aws_s3_object.dart' show AwsS3Object;

/// Sensitive field paths for `aws_opensearch_package`.
const Set<String> _awsOpensearchPackageSensitive = <String>{};

/// Opensearch Package enum for `package_type`.
extension type const OpensearchPackageType._(TfArg<String> _)
    implements TfArg<String> {
  OpensearchPackageType.variable(String name) : this._(TfArg.variable(name));
  OpensearchPackageType.expression(String template)
    : this._(TfArg.expression(template));
  const OpensearchPackageType.arg(TfArg<String> arg) : this._(arg);

  static const txtDictionary = OpensearchPackageType._(
    TfArgLiteral('TXT-DICTIONARY'),
  );
  static const zipPlugin = OpensearchPackageType._(TfArgLiteral('ZIP-PLUGIN'));
  static const packageLicense = OpensearchPackageType._(
    TfArgLiteral('PACKAGE-LICENSE'),
  );
  static const packageConfig = OpensearchPackageType._(
    TfArgLiteral('PACKAGE-CONFIG'),
  );

  static const List<OpensearchPackageType> values = [
    txtDictionary,
    zipPlugin,
    packageLicense,
    packageConfig,
  ];
}

/// Typed helper for the `package_source` block of
/// `aws_opensearch_package` (derived from provider schema).
@immutable
final class OpensearchPackageSource {
  const OpensearchPackageSource({
    required this.s3BucketName,
    required this.s3Key,
  });

  final RefTo<AwsS3Bucket> s3BucketName;

  final RefTo<AwsS3Object> s3Key;

  @internal
  Map<String, Object?> encode() => {
    's3_bucket_name': s3BucketName.encodeAs('id').toTfJson(),
    's3_key': s3Key.encodeAs('key').toTfJson(),
  };
}

/// Factory wrapper for `aws_opensearch_package`.
final class AwsOpensearchPackage extends Resource {
  AwsOpensearchPackage(
    super.localName, {
    TfArg<String>? engineVersion,
    TfArg<String>? packageDescription,
    required TfArg<String> packageName,
    required OpensearchPackageType packageType,
    TfArg<String>? region,
    required OpensearchPackageSource packageSource,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'engine_version': ?engineVersion,
           'package_description': ?packageDescription,
           'package_name': packageName,
           'package_type': packageType,
           'region': ?region,
           'package_source': TfArg.literal(packageSource.encode()),
         },
       );

  static const String tfType = 'aws_opensearch_package';

  @override
  Set<String> get sensitiveFields => _awsOpensearchPackageSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsOpensearchPackage>`.
  RefTo<AwsOpensearchPackage> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `available_package_version` attribute.
  TfRef<String> get availablePackageVersion =>
      TfRef.attribute<String>(this, 'available_package_version');

  /// Reference to `package_id` attribute.
  TfRef<String> get packageId => TfRef.attribute<String>(this, 'package_id');

  /// Reference to `engine_version` attribute.
  TfRef<String> get engineVersion =>
      TfRef.attribute<String>(this, 'engine_version');

  /// Reference to `package_description` attribute.
  TfRef<String> get packageDescription =>
      TfRef.attribute<String>(this, 'package_description');

  /// Reference to `package_name` attribute.
  TfRef<String> get packageName =>
      TfRef.attribute<String>(this, 'package_name');

  /// Reference to `package_type` attribute.
  TfRef<String> get packageType =>
      TfRef.attribute<String>(this, 'package_type');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
