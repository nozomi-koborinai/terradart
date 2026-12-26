// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../efs/aws_efs_file_system.dart' show AwsEfsFileSystem;

/// Sensitive field paths for `aws_efs_access_points`.
const Set<String> _awsEfsAccessPointsSensitive = <String>{};

/// Factory wrapper for `aws_efs_access_points`.
final class DataAwsEfsAccessPoints extends Data {
  DataAwsEfsAccessPoints(
    super.localName, {
    required RefTo<AwsEfsFileSystem> fileSystemId,
    TfArg<String>? region,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'file_system_id': fileSystemId.encodeAs('id'),
           'region': ?region,
         },
       );

  static const String tfType = 'aws_efs_access_points';

  @override
  Set<String> get sensitiveFields => _awsEfsAccessPointsSensitive;

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arns` attribute.
  TfRef<List<String>> get arns => TfRef.attribute<List<String>>(this, 'arns');

  /// Reference to `ids` attribute.
  TfRef<List<String>> get ids => TfRef.attribute<List<String>>(this, 'ids');

  /// Reference to `file_system_id` attribute.
  TfRef<String> get fileSystemId =>
      TfRef.attribute<String>(this, 'file_system_id');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
