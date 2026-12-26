// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../iam/aws_iam_role.dart' show AwsIamRole;
import '../s3/aws_s3_bucket.dart' show AwsS3Bucket;

/// Sensitive field paths for `aws_continuum_integration`.
const Set<String> _awsContinuumIntegrationSensitive = <String>{
  'provider_configuration.github.authorization.authorization_code',
  'provider_configuration.gitlab.access_token',
  'provider_configuration.s3.external_id',
};

/// Exactly one of `github`, `gitlab`, `s3` on the `provider_configuration` block of `aws_continuum_integration`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.github(...)`.
sealed class ContinuumIntegrationProviderConfiguration {
  const ContinuumIntegrationProviderConfiguration();

  /// Sets `github`.
  const factory ContinuumIntegrationProviderConfiguration.github(
    List<ContinuumIntegrationGithub> github,
  ) = ContinuumIntegrationProviderConfigurationGithub;

  /// Sets `gitlab`.
  const factory ContinuumIntegrationProviderConfiguration.gitlab(
    List<ContinuumIntegrationGitlab> gitlab,
  ) = ContinuumIntegrationProviderConfigurationGitlab;

  /// Sets `s3`.
  const factory ContinuumIntegrationProviderConfiguration.s3(
    List<ContinuumIntegrationS3> s3,
  ) = ContinuumIntegrationProviderConfigurationS3;

  /// The Terraform argument this choice sets.
  @internal
  String get blockKey;

  @internal
  Map<String, Object?> encode();
}

/// The [ContinuumIntegrationProviderConfiguration.github] choice: sets `github`.
final class ContinuumIntegrationProviderConfigurationGithub
    extends ContinuumIntegrationProviderConfiguration {
  const ContinuumIntegrationProviderConfigurationGithub(this.github);

  final List<ContinuumIntegrationGithub> github;

  @internal
  @override
  String get blockKey => 'github';

  @internal
  @override
  Map<String, Object?> encode() => {
    'github': [for (final e in github) e.encode()],
  };
}

/// The [ContinuumIntegrationProviderConfiguration.gitlab] choice: sets `gitlab`.
final class ContinuumIntegrationProviderConfigurationGitlab
    extends ContinuumIntegrationProviderConfiguration {
  const ContinuumIntegrationProviderConfigurationGitlab(this.gitlab);

  final List<ContinuumIntegrationGitlab> gitlab;

  @internal
  @override
  String get blockKey => 'gitlab';

  @internal
  @override
  Map<String, Object?> encode() => {
    'gitlab': [for (final e in gitlab) e.encode()],
  };
}

/// The [ContinuumIntegrationProviderConfiguration.s3] choice: sets `s3`.
final class ContinuumIntegrationProviderConfigurationS3
    extends ContinuumIntegrationProviderConfiguration {
  const ContinuumIntegrationProviderConfigurationS3(this.s3);

  final List<ContinuumIntegrationS3> s3;

  @internal
  @override
  String get blockKey => 's3';

  @internal
  @override
  Map<String, Object?> encode() => {
    's3': [for (final e in s3) e.encode()],
  };
}

/// Typed helper for the `provider_configuration.github` block of
/// `aws_continuum_integration` (derived from provider schema).
@immutable
final class ContinuumIntegrationGithub {
  const ContinuumIntegrationGithub({this.organizationName, this.authorization});

  final TfArg<String>? organizationName;

  final List<ContinuumIntegrationAuthorization>? authorization;

  @internal
  Map<String, Object?> encode() => {
    'organization_name': ?organizationName?.toTfJson(),
    if (authorization != null)
      'authorization': [for (final e in authorization!) e.encode()],
  };
}

/// Typed helper for the `provider_configuration.github.authorization` block of
/// `aws_continuum_integration` (derived from provider schema).
@immutable
final class ContinuumIntegrationAuthorization {
  const ContinuumIntegrationAuthorization({
    required this.authorizationCode,
    this.redirectUrl,
    required this.state,
  });

  final Sensitive<String> authorizationCode;

  final TfArg<String>? redirectUrl;

  final TfArg<String> state;

  @internal
  Map<String, Object?> encode() => {
    'authorization_code': authorizationCode.toTfJson(),
    'redirect_url': ?redirectUrl?.toTfJson(),
    'state': state.toTfJson(),
  };
}

/// Typed helper for the `provider_configuration.gitlab` block of
/// `aws_continuum_integration` (derived from provider schema).
@immutable
final class ContinuumIntegrationGitlab {
  const ContinuumIntegrationGitlab({
    required this.accessToken,
    required this.instanceUrl,
    required this.targetPath,
    required this.targetType,
  });

  final Sensitive<String> accessToken;

  final TfArg<String> instanceUrl;

  final TfArg<String> targetPath;

  final ContinuumIntegrationTargetType targetType;

  @internal
  Map<String, Object?> encode() => {
    'access_token': accessToken.toTfJson(),
    'instance_url': instanceUrl.toTfJson(),
    'target_path': targetPath.toTfJson(),
    'target_type': targetType.toTfJson(),
  };
}

/// `target_type` — derived from the provider schema description.
extension type const ContinuumIntegrationTargetType._(TfArg<String> _)
    implements TfArg<String> {
  ContinuumIntegrationTargetType.variable(String name)
    : this._(TfArg.variable(name));
  ContinuumIntegrationTargetType.expression(String template)
    : this._(TfArg.expression(template));
  const ContinuumIntegrationTargetType.arg(TfArg<String> arg) : this._(arg);

  static const group = ContinuumIntegrationTargetType._(TfArgLiteral('GROUP'));
  static const project = ContinuumIntegrationTargetType._(
    TfArgLiteral('PROJECT'),
  );

  static const List<ContinuumIntegrationTargetType> values = [group, project];
}

/// Typed helper for the `provider_configuration.s3` block of
/// `aws_continuum_integration` (derived from provider schema).
@immutable
final class ContinuumIntegrationS3 {
  const ContinuumIntegrationS3({
    required this.bucket,
    required this.externalId,
    required this.roleArn,
  });

  final RefTo<AwsS3Bucket> bucket;

  final Sensitive<String> externalId;

  final RefTo<AwsIamRole> roleArn;

  @internal
  Map<String, Object?> encode() => {
    'bucket': bucket.encodeAs('id').toTfJson(),
    'external_id': externalId.toTfJson(),
    'role_arn': roleArn.encodeAs('arn').toTfJson(),
  };
}

/// Factory wrapper for `aws_continuum_integration`.
///
/// Access tokens and the GitHub authorization values are stored in Terraform
/// state. The GitHub values come from an OAuth callback, so a person has to
/// authorize the app before the first apply.
final class AwsContinuumIntegration extends Resource {
  AwsContinuumIntegration(
    super.localName, {
    required TfArg<String> name,
    TfArg<String>? region,
    List<ContinuumIntegrationProviderConfiguration>? providerConfiguration,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'name': name,
           'region': ?region,
           if (providerConfiguration != null)
             'provider_configuration': TfArg.literal([
               for (final e in providerConfiguration) e.encode(),
             ]),
         },
       );

  static const String tfType = 'aws_continuum_integration';

  @override
  Set<String> get sensitiveFields => _awsContinuumIntegrationSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsContinuumIntegration>`.
  RefTo<AwsContinuumIntegration> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `created_at` attribute.
  TfRef<String> get createdAt => TfRef.attribute<String>(this, 'created_at');

  /// Reference to `integration_type` attribute.
  TfRef<String> get integrationType =>
      TfRef.attribute<String>(this, 'integration_type');

  /// Reference to `updated_at` attribute.
  TfRef<String> get updatedAt => TfRef.attribute<String>(this, 'updated_at');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
