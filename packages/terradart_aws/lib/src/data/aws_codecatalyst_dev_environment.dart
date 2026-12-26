// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../codecatalyst/aws_codecatalyst_dev_environment.dart';
import '../codecatalyst/aws_codecatalyst_project.dart'
    show AwsCodecatalystProject;

/// Sensitive field paths for `aws_codecatalyst_dev_environment`.
const Set<String> _awsCodecatalystDevEnvironmentSensitive = <String>{};

/// Typed helper for the `repositories` block of
/// `aws_codecatalyst_dev_environment` (derived from provider schema).
@immutable
final class DataCodecatalystDevEnvironmentRepositories {
  const DataCodecatalystDevEnvironmentRepositories();

  @internal
  Map<String, Object?> encode() => {};
}

/// Factory wrapper for `aws_codecatalyst_dev_environment`.
final class DataAwsCodecatalystDevEnvironment extends Data {
  DataAwsCodecatalystDevEnvironment(
    super.localName, {
    TfArg<String>? alias,
    TfArg<String>? creatorId,
    required TfArg<String> envId,
    required RefTo<AwsCodecatalystProject> projectName,
    TfArg<String>? region,
    required TfArg<String> spaceName,
    TfArg<Map<String, String>>? tags,
    List<DataCodecatalystDevEnvironmentRepositories>? repositories,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'alias': ?alias,
           'creator_id': ?creatorId,
           'env_id': envId,
           'project_name': projectName.encodeAs('name'),
           'region': ?region,
           'space_name': spaceName,
           'tags': ?tags,
           if (repositories != null)
             'repositories': TfArg.literal([
               for (final e in repositories) e.encode(),
             ]),
         },
       );

  static const String tfType = 'aws_codecatalyst_dev_environment';

  @override
  Set<String> get sensitiveFields => _awsCodecatalystDevEnvironmentSensitive;

  /// A reference to the `aws_codecatalyst_dev_environment` this data source reads, for
  /// arguments typed `RefTo<AwsCodecatalystDevEnvironment>`.
  RefTo<AwsCodecatalystDevEnvironment> get ref =>
      refAs<AwsCodecatalystDevEnvironment>();

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `ides` attribute.
  TfRef<List<Map<String, Object?>>> get ides =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'ides');

  /// Reference to `inactivity_timeout_minutes` attribute.
  TfRef<num> get inactivityTimeoutMinutes =>
      TfRef.attribute<num>(this, 'inactivity_timeout_minutes');

  /// Reference to `instance_type` attribute.
  TfRef<String> get instanceType =>
      TfRef.attribute<String>(this, 'instance_type');

  /// Reference to `last_updated_time` attribute.
  TfRef<String> get lastUpdatedTime =>
      TfRef.attribute<String>(this, 'last_updated_time');

  /// Reference to `persistent_storage` attribute.
  TfRef<List<Map<String, Object?>>> get persistentStorage =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'persistent_storage');

  /// Reference to `status` attribute.
  TfRef<String> get status => TfRef.attribute<String>(this, 'status');

  /// Reference to `status_reason` attribute.
  TfRef<String> get statusReason =>
      TfRef.attribute<String>(this, 'status_reason');

  /// Reference to `alias` attribute.
  TfRef<String> get alias => TfRef.attribute<String>(this, 'alias');

  /// Reference to `creator_id` attribute.
  TfRef<String> get creatorId => TfRef.attribute<String>(this, 'creator_id');

  /// Reference to `env_id` attribute.
  TfRef<String> get envId => TfRef.attribute<String>(this, 'env_id');

  /// Reference to `project_name` attribute.
  TfRef<String> get projectName =>
      TfRef.attribute<String>(this, 'project_name');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `space_name` attribute.
  TfRef<String> get spaceName => TfRef.attribute<String>(this, 'space_name');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');
}
