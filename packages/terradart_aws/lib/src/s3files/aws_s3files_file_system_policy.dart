// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../s3files/aws_s3files_file_system.dart' show AwsS3filesFileSystem;

/// Sensitive field paths for `aws_s3files_file_system_policy`.
const Set<String> _awsS3filesFileSystemPolicySensitive = <String>{};

/// Factory wrapper for `aws_s3files_file_system_policy`.
final class AwsS3filesFileSystemPolicy extends Resource {
  AwsS3filesFileSystemPolicy(
    super.localName, {
    required RefTo<AwsS3filesFileSystem> fileSystemId,
    required TfArg<String> policy,
    TfArg<String>? region,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'file_system_id': fileSystemId.encodeAs('id'),
           'policy': policy,
           'region': ?region,
         },
       );

  static const String tfType = 'aws_s3files_file_system_policy';

  @override
  Set<String> get sensitiveFields => _awsS3filesFileSystemPolicySensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsS3filesFileSystemPolicy>`.
  RefTo<AwsS3filesFileSystemPolicy> get ref => RefTo.of(this);

  /// Reference to `file_system_id` attribute.
  TfRef<String> get fileSystemId =>
      TfRef.attribute<String>(this, 'file_system_id');

  /// Reference to `policy` attribute.
  TfRef<String> get policy => TfRef.attribute<String>(this, 'policy');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
