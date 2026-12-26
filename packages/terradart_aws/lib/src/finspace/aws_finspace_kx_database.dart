// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../finspace/aws_finspace_kx_environment.dart'
    show AwsFinspaceKxEnvironment;

/// Sensitive field paths for `aws_finspace_kx_database`.
const Set<String> _awsFinspaceKxDatabaseSensitive = <String>{};

/// Factory wrapper for `aws_finspace_kx_database`.
final class AwsFinspaceKxDatabase extends Resource {
  AwsFinspaceKxDatabase(
    super.localName, {
    TfArg<String>? description,
    required RefTo<AwsFinspaceKxEnvironment> environmentId,
    required TfArg<String> name,
    TfArg<String>? region,
    TfArg<Map<String, String>>? tags,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'description': ?description,
           'environment_id': environmentId.encodeAs('id'),
           'name': name,
           'region': ?region,
           'tags': ?tags,
         },
       );

  static const String tfType = 'aws_finspace_kx_database';

  @override
  Set<String> get sensitiveFields => _awsFinspaceKxDatabaseSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsFinspaceKxDatabase>`.
  RefTo<AwsFinspaceKxDatabase> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `created_timestamp` attribute.
  TfRef<String> get createdTimestamp =>
      TfRef.attribute<String>(this, 'created_timestamp');

  /// Reference to `last_modified_timestamp` attribute.
  TfRef<String> get lastModifiedTimestamp =>
      TfRef.attribute<String>(this, 'last_modified_timestamp');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `environment_id` attribute.
  TfRef<String> get environmentId =>
      TfRef.attribute<String>(this, 'environment_id');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');
}
