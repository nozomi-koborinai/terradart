// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../iam/aws_iam_role.dart' show AwsIamRole;
import '../kendra/aws_kendra_data_source.dart' show AwsKendraDataSource;
import '../kendra/aws_kendra_faq.dart' show AwsKendraFaq;
import '../kendra/aws_kendra_index.dart' show AwsKendraIndex;

/// Sensitive field paths for `aws_kendra_experience`.
const Set<String> _awsKendraExperienceSensitive = <String>{};

/// Typed helper for the `configuration` block of
/// `aws_kendra_experience` (derived from provider schema).
@immutable
final class KendraExperienceConfiguration {
  const KendraExperienceConfiguration({
    this.contentSourceConfiguration,
    this.userIdentityConfiguration,
  });

  final KendraExperienceContentSourceConfiguration? contentSourceConfiguration;

  final KendraExperienceUserIdentityConfiguration? userIdentityConfiguration;

  @internal
  Map<String, Object?> encode() => {
    'content_source_configuration': ?contentSourceConfiguration?.encode(),
    'user_identity_configuration': ?userIdentityConfiguration?.encode(),
  };
}

/// Typed helper for the `configuration.content_source_configuration` block of
/// `aws_kendra_experience` (derived from provider schema).
@immutable
final class KendraExperienceContentSourceConfiguration {
  const KendraExperienceContentSourceConfiguration({
    this.dataSourceIds,
    this.directPutContent,
    this.faqIds,
  });

  final TfArg<List<RefTo<AwsKendraDataSource>>>? dataSourceIds;

  final TfArg<bool>? directPutContent;

  final TfArg<List<RefTo<AwsKendraFaq>>>? faqIds;

  @internal
  Map<String, Object?> encode() => {
    'data_source_ids': ?dataSourceIds?.encodeAs('data_source_id').toTfJson(),
    'direct_put_content': ?directPutContent?.toTfJson(),
    'faq_ids': ?faqIds?.encodeAs('faq_id').toTfJson(),
  };
}

/// Typed helper for the `configuration.user_identity_configuration` block of
/// `aws_kendra_experience` (derived from provider schema).
@immutable
final class KendraExperienceUserIdentityConfiguration {
  const KendraExperienceUserIdentityConfiguration({
    required this.identityAttributeName,
  });

  final TfArg<String> identityAttributeName;

  @internal
  Map<String, Object?> encode() => {
    'identity_attribute_name': identityAttributeName.toTfJson(),
  };
}

/// Factory wrapper for `aws_kendra_experience`.
final class AwsKendraExperience extends Resource {
  AwsKendraExperience(
    super.localName, {
    TfArg<String>? description,
    required RefTo<AwsKendraIndex> indexId,
    required TfArg<String> name,
    TfArg<String>? region,
    required RefTo<AwsIamRole> roleArn,
    KendraExperienceConfiguration? configuration,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'description': ?description,
           'index_id': indexId.encodeAs('id'),
           'name': name,
           'region': ?region,
           'role_arn': roleArn.encodeAs('arn'),
           if (configuration != null)
             'configuration': TfArg.literal(configuration.encode()),
         },
       );

  static const String tfType = 'aws_kendra_experience';

  @override
  Set<String> get sensitiveFields => _awsKendraExperienceSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsKendraExperience>`.
  RefTo<AwsKendraExperience> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `endpoints` attribute.
  TfRef<List<Map<String, Object?>>> get endpoints =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'endpoints');

  /// Reference to `experience_id` attribute.
  TfRef<String> get experienceId =>
      TfRef.attribute<String>(this, 'experience_id');

  /// Reference to `status` attribute.
  TfRef<String> get status => TfRef.attribute<String>(this, 'status');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `index_id` attribute.
  TfRef<String> get indexId => TfRef.attribute<String>(this, 'index_id');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `role_arn` attribute.
  TfRef<String> get roleArn => TfRef.attribute<String>(this, 'role_arn');
}
