// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../ec2/aws_ami_copy.dart' show AwsAmiCopy;
import '../kms/aws_kms_key.dart' show AwsKmsKey;

/// Sensitive field paths for `aws_rds_custom_db_engine_version`.
const Set<String> _awsRdsCustomDbEngineVersionSensitive = <String>{};

/// Rds Custom Db Engine Version enum for `status`.
extension type const RdsCustomDbEngineVersionStatus._(TfArg<String> _)
    implements TfArg<String> {
  RdsCustomDbEngineVersionStatus.variable(String name)
    : this._(TfArg.variable(name));
  RdsCustomDbEngineVersionStatus.expression(String template)
    : this._(TfArg.expression(template));
  const RdsCustomDbEngineVersionStatus.arg(TfArg<String> arg) : this._(arg);

  static const available = RdsCustomDbEngineVersionStatus._(
    TfArgLiteral('available'),
  );
  static const inactive = RdsCustomDbEngineVersionStatus._(
    TfArgLiteral('inactive'),
  );
  static const inactiveExceptRestore = RdsCustomDbEngineVersionStatus._(
    TfArgLiteral('inactive-except-restore'),
  );

  static const List<RdsCustomDbEngineVersionStatus> values = [
    available,
    inactive,
    inactiveExceptRestore,
  ];
}

/// At most one of `filename`, `manifest` on `aws_rds_custom_db_engine_version`: the provider rejects
/// more than one, so each variant sets one of them and a
/// null choice sets none.
///
/// Pick one with a dot shorthand: `.filename(...)`.
sealed class RdsCustomDbEngineVersionManifest {
  const RdsCustomDbEngineVersionManifest();

  /// Sets `filename`.
  const factory RdsCustomDbEngineVersionManifest.filename(
    TfArg<String> filename,
  ) = RdsCustomDbEngineVersionManifestFilename;

  /// Sets `manifest`.
  const factory RdsCustomDbEngineVersionManifest.manifest(
    TfArg<String> manifest,
  ) = RdsCustomDbEngineVersionManifestChoice;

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

/// The [RdsCustomDbEngineVersionManifest.filename] choice: sets `filename`.
final class RdsCustomDbEngineVersionManifestFilename
    extends RdsCustomDbEngineVersionManifest {
  const RdsCustomDbEngineVersionManifestFilename(this.filename);

  final TfArg<String> filename;

  @internal
  @override
  String get blockKey => 'filename';

  @internal
  @override
  Map<String, Object?> encode() => {'filename': filename.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'filename': filename};
}

/// The [RdsCustomDbEngineVersionManifest.manifest] choice: sets `manifest`.
final class RdsCustomDbEngineVersionManifestChoice
    extends RdsCustomDbEngineVersionManifest {
  const RdsCustomDbEngineVersionManifestChoice(this.manifest);

  final TfArg<String> manifest;

  @internal
  @override
  String get blockKey => 'manifest';

  @internal
  @override
  Map<String, Object?> encode() => {'manifest': manifest.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'manifest': manifest};
}

/// Factory wrapper for `aws_rds_custom_db_engine_version`.
final class AwsRdsCustomDbEngineVersion extends Resource {
  AwsRdsCustomDbEngineVersion(
    super.localName, {
    TfArg<String>? databaseInstallationFilesS3BucketName,
    TfArg<String>? databaseInstallationFilesS3Prefix,
    TfArg<String>? description,
    required TfArg<String> engine,
    required TfArg<String> engineVersion,
    RdsCustomDbEngineVersionManifest? manifest,
    RefTo<AwsKmsKey>? kmsKeyId,
    TfArg<String>? manifestHash,
    TfArg<String>? region,
    RefTo<AwsAmiCopy>? sourceImageId,
    RdsCustomDbEngineVersionStatus? status,
    TfArg<Map<String, String>>? tags,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'database_installation_files_s3_bucket_name':
               ?databaseInstallationFilesS3BucketName,
           'database_installation_files_s3_prefix':
               ?databaseInstallationFilesS3Prefix,
           'description': ?description,
           'engine': engine,
           'engine_version': engineVersion,
           ...?manifest?.argMap,
           'kms_key_id': ?kmsKeyId?.encodeAs('arn'),
           'manifest_hash': ?manifestHash,
           'region': ?region,
           'source_image_id': ?sourceImageId?.encodeAs('id'),
           'status': ?status,
           'tags': ?tags,
         },
       );

  static const String tfType = 'aws_rds_custom_db_engine_version';

  @override
  Set<String> get sensitiveFields => _awsRdsCustomDbEngineVersionSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsRdsCustomDbEngineVersion>`.
  RefTo<AwsRdsCustomDbEngineVersion> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `create_time` attribute.
  TfRef<String> get createTime => TfRef.attribute<String>(this, 'create_time');

  /// Reference to `db_parameter_group_family` attribute.
  TfRef<String> get dbParameterGroupFamily =>
      TfRef.attribute<String>(this, 'db_parameter_group_family');

  /// Reference to `image_id` attribute.
  TfRef<String> get imageId => TfRef.attribute<String>(this, 'image_id');

  /// Reference to `major_engine_version` attribute.
  TfRef<String> get majorEngineVersion =>
      TfRef.attribute<String>(this, 'major_engine_version');

  /// Reference to `manifest_computed` attribute.
  TfRef<String> get manifestComputed =>
      TfRef.attribute<String>(this, 'manifest_computed');

  /// Reference to `database_installation_files_s3_bucket_name` attribute.
  TfRef<String> get databaseInstallationFilesS3BucketName =>
      TfRef.attribute<String>(
        this,
        'database_installation_files_s3_bucket_name',
      );

  /// Reference to `database_installation_files_s3_prefix` attribute.
  TfRef<String> get databaseInstallationFilesS3Prefix =>
      TfRef.attribute<String>(this, 'database_installation_files_s3_prefix');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `engine` attribute.
  TfRef<String> get engine => TfRef.attribute<String>(this, 'engine');

  /// Reference to `engine_version` attribute.
  TfRef<String> get engineVersion =>
      TfRef.attribute<String>(this, 'engine_version');

  /// Reference to `filename` attribute.
  TfRef<String> get filename => TfRef.attribute<String>(this, 'filename');

  /// Reference to `kms_key_id` attribute.
  TfRef<String> get kmsKeyId => TfRef.attribute<String>(this, 'kms_key_id');

  /// Reference to `manifest` attribute.
  TfRef<String> get manifest => TfRef.attribute<String>(this, 'manifest');

  /// Reference to `manifest_hash` attribute.
  TfRef<String> get manifestHash =>
      TfRef.attribute<String>(this, 'manifest_hash');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `source_image_id` attribute.
  TfRef<String> get sourceImageId =>
      TfRef.attribute<String>(this, 'source_image_id');

  /// Reference to `status` attribute.
  TfRef<String> get status => TfRef.attribute<String>(this, 'status');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');
}
