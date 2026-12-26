// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../dms/aws_dms_data_provider.dart' show AwsDmsDataProvider;
import '../dms/aws_dms_instance_profile.dart' show AwsDmsInstanceProfile;
import '../iam/aws_iam_role.dart' show AwsIamRole;

/// Sensitive field paths for `aws_dms_migration_project`.
const Set<String> _awsDmsMigrationProjectSensitive = <String>{};

/// Typed helper for the `schema_conversion_application_attributes` block of
/// `aws_dms_migration_project` (derived from provider schema).
@immutable
final class DmsMigrationProjectSchemaConversionApplicationAttributes {
  const DmsMigrationProjectSchemaConversionApplicationAttributes({
    this.s3BucketPath,
    this.s3BucketRoleArn,
  });

  final TfArg<String>? s3BucketPath;

  final RefTo<AwsIamRole>? s3BucketRoleArn;

  @internal
  Map<String, Object?> encode() => {
    's3_bucket_path': ?s3BucketPath?.toTfJson(),
    's3_bucket_role_arn': ?s3BucketRoleArn?.encodeAs('arn').toTfJson(),
  };
}

/// Typed helper for the `source_data_provider_descriptor` block of
/// `aws_dms_migration_project` (derived from provider schema).
@immutable
final class DmsMigrationProjectSourceDataProviderDescriptor {
  const DmsMigrationProjectSourceDataProviderDescriptor({
    required this.dataProviderArn,
    this.secretsManagerAccessRoleArn,
    this.secretsManagerSecretId,
  });

  final RefTo<AwsDmsDataProvider> dataProviderArn;

  final RefTo<AwsIamRole>? secretsManagerAccessRoleArn;

  final TfArg<String>? secretsManagerSecretId;

  @internal
  Map<String, Object?> encode() => {
    'data_provider_arn': dataProviderArn.encodeAs('arn').toTfJson(),
    'secrets_manager_access_role_arn': ?secretsManagerAccessRoleArn
        ?.encodeAs('arn')
        .toTfJson(),
    'secrets_manager_secret_id': ?secretsManagerSecretId?.toTfJson(),
  };
}

/// Typed helper for the `target_data_provider_descriptor` block of
/// `aws_dms_migration_project` (derived from provider schema).
@immutable
final class DmsMigrationProjectTargetDataProviderDescriptor {
  const DmsMigrationProjectTargetDataProviderDescriptor({
    required this.dataProviderArn,
    this.secretsManagerAccessRoleArn,
    this.secretsManagerSecretId,
  });

  final RefTo<AwsDmsDataProvider> dataProviderArn;

  final RefTo<AwsIamRole>? secretsManagerAccessRoleArn;

  final TfArg<String>? secretsManagerSecretId;

  @internal
  Map<String, Object?> encode() => {
    'data_provider_arn': dataProviderArn.encodeAs('arn').toTfJson(),
    'secrets_manager_access_role_arn': ?secretsManagerAccessRoleArn
        ?.encodeAs('arn')
        .toTfJson(),
    'secrets_manager_secret_id': ?secretsManagerSecretId?.toTfJson(),
  };
}

/// Factory wrapper for `aws_dms_migration_project`.
final class AwsDmsMigrationProject extends Resource {
  AwsDmsMigrationProject(
    super.localName, {
    TfArg<String>? description,
    required RefTo<AwsDmsInstanceProfile> instanceProfileArn,
    TfArg<String>? name,
    TfArg<String>? region,
    TfArg<Map<String, String>>? tags,
    TfArg<String>? transformationRules,
    List<DmsMigrationProjectSchemaConversionApplicationAttributes>?
    schemaConversionApplicationAttributes,
    List<DmsMigrationProjectSourceDataProviderDescriptor>?
    sourceDataProviderDescriptor,
    List<DmsMigrationProjectTargetDataProviderDescriptor>?
    targetDataProviderDescriptor,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'description': ?description,
           'instance_profile_arn': instanceProfileArn.encodeAs('arn'),
           'name': ?name,
           'region': ?region,
           'tags': ?tags,
           'transformation_rules': ?transformationRules,
           if (schemaConversionApplicationAttributes != null)
             'schema_conversion_application_attributes': TfArg.literal([
               for (final e in schemaConversionApplicationAttributes)
                 e.encode(),
             ]),
           if (sourceDataProviderDescriptor != null)
             'source_data_provider_descriptor': TfArg.literal([
               for (final e in sourceDataProviderDescriptor) e.encode(),
             ]),
           if (targetDataProviderDescriptor != null)
             'target_data_provider_descriptor': TfArg.literal([
               for (final e in targetDataProviderDescriptor) e.encode(),
             ]),
         },
       );

  static const String tfType = 'aws_dms_migration_project';

  @override
  Set<String> get sensitiveFields => _awsDmsMigrationProjectSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsDmsMigrationProject>`.
  RefTo<AwsDmsMigrationProject> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `creation_time` attribute.
  TfRef<String> get creationTime =>
      TfRef.attribute<String>(this, 'creation_time');

  /// Reference to `instance_profile_name` attribute.
  TfRef<String> get instanceProfileName =>
      TfRef.attribute<String>(this, 'instance_profile_name');

  /// Reference to `tags_all` attribute.
  TfRef<Map<String, String>> get tagsAll =>
      TfRef.attribute<Map<String, String>>(this, 'tags_all');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `instance_profile_arn` attribute.
  TfRef<String> get instanceProfileArn =>
      TfRef.attribute<String>(this, 'instance_profile_arn');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');

  /// Reference to `transformation_rules` attribute.
  TfRef<String> get transformationRules =>
      TfRef.attribute<String>(this, 'transformation_rules');
}
