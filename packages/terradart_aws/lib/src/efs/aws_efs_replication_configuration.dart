// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../efs/aws_efs_file_system.dart' show AwsEfsFileSystem;
import '../kms/aws_kms_key.dart' show AwsKmsKey;

/// Sensitive field paths for `aws_efs_replication_configuration`.
const Set<String> _awsEfsReplicationConfigurationSensitive = <String>{};

/// Typed helper for the `destination` block of
/// `aws_efs_replication_configuration` (derived from provider schema).
@immutable
final class EfsReplicationConfigurationDestination {
  const EfsReplicationConfigurationDestination({
    this.availabilityZoneName,
    this.fileSystemId,
    this.kmsKeyId,
    this.region,
  });

  final TfArg<String>? availabilityZoneName;

  final RefTo<AwsEfsFileSystem>? fileSystemId;

  final RefTo<AwsKmsKey>? kmsKeyId;

  final TfArg<String>? region;

  @internal
  Map<String, Object?> encode() => {
    'availability_zone_name': ?availabilityZoneName?.toTfJson(),
    'file_system_id': ?fileSystemId?.encodeAs('id').toTfJson(),
    'kms_key_id': ?kmsKeyId?.encodeAs('arn').toTfJson(),
    'region': ?region?.toTfJson(),
  };
}

/// Factory wrapper for `aws_efs_replication_configuration`.
final class AwsEfsReplicationConfiguration extends Resource {
  AwsEfsReplicationConfiguration(
    super.localName, {
    TfArg<String>? region,
    required RefTo<AwsEfsFileSystem> sourceFileSystemId,
    required EfsReplicationConfigurationDestination destination,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'region': ?region,
           'source_file_system_id': sourceFileSystemId.encodeAs('id'),
           'destination': TfArg.literal(destination.encode()),
         },
       );

  static const String tfType = 'aws_efs_replication_configuration';

  @override
  Set<String> get sensitiveFields => _awsEfsReplicationConfigurationSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsEfsReplicationConfiguration>`.
  RefTo<AwsEfsReplicationConfiguration> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `creation_time` attribute.
  TfRef<String> get creationTime =>
      TfRef.attribute<String>(this, 'creation_time');

  /// Reference to `original_source_file_system_arn` attribute.
  TfRef<String> get originalSourceFileSystemArn =>
      TfRef.attribute<String>(this, 'original_source_file_system_arn');

  /// Reference to `source_file_system_arn` attribute.
  TfRef<String> get sourceFileSystemArn =>
      TfRef.attribute<String>(this, 'source_file_system_arn');

  /// Reference to `source_file_system_region` attribute.
  TfRef<String> get sourceFileSystemRegion =>
      TfRef.attribute<String>(this, 'source_file_system_region');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `source_file_system_id` attribute.
  TfRef<String> get sourceFileSystemId =>
      TfRef.attribute<String>(this, 'source_file_system_id');
}
