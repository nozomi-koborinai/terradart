// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
// ignore_for_file: prefer_relative_imports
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

/// Typed helper for the `provider_configuration` block of
/// `aws_continuum_integration` (derived from provider schema).
@immutable
final class ContinuumIntegrationProviderConfiguration {
  const ContinuumIntegrationProviderConfiguration({
    this.github,
    this.gitlab,
    this.s3,
  });

  final List<ContinuumIntegrationGithub>? github;

  final List<ContinuumIntegrationGitlab>? gitlab;

  final List<ContinuumIntegrationS3>? s3;

  @internal
  Map<String, Object?> encode() => {
    if (github != null) 'github': [for (final e in github!) e.encode()],
    if (gitlab != null) 'gitlab': [for (final e in gitlab!) e.encode()],
    if (s3 != null) 's3': [for (final e in s3!) e.encode()],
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
final class AwsContinuumIntegration extends Resource {
  static const String tfType = 'aws_continuum_integration';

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
