// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../iam/aws_iam_role.dart' show AwsIamRole;
import '../ssoadmin/aws_ssoadmin_trusted_token_issuer.dart'
    show AwsSsoadminTrustedTokenIssuer;

/// Sensitive field paths for `aws_redshift_idc_application`.
const Set<String> _awsRedshiftIdcApplicationSensitive = <String>{};

/// Redshift Idc Application enum for `application_type`.
extension type const RedshiftIdcApplicationType._(TfArg<String> _)
    implements TfArg<String> {
  RedshiftIdcApplicationType.variable(String name)
    : this._(TfArg.variable(name));
  RedshiftIdcApplicationType.expression(String template)
    : this._(TfArg.expression(template));
  const RedshiftIdcApplicationType.arg(TfArg<String> arg) : this._(arg);

  static const none = RedshiftIdcApplicationType._(TfArgLiteral('None'));
  static const lakehouse = RedshiftIdcApplicationType._(
    TfArgLiteral('Lakehouse'),
  );

  static const List<RedshiftIdcApplicationType> values = [none, lakehouse];
}

/// Typed helper for the `authorized_token_issuer` block of
/// `aws_redshift_idc_application` (derived from provider schema).
@immutable
final class RedshiftIdcApplicationAuthorizedTokenIssuer {
  const RedshiftIdcApplicationAuthorizedTokenIssuer({
    this.authorizedAudiencesList,
    this.trustedTokenIssuerArn,
  });

  final TfArg<List<String>>? authorizedAudiencesList;

  final RefTo<AwsSsoadminTrustedTokenIssuer>? trustedTokenIssuerArn;

  @internal
  Map<String, Object?> encode() => {
    'authorized_audiences_list': ?authorizedAudiencesList?.toTfJson(),
    'trusted_token_issuer_arn': ?trustedTokenIssuerArn
        ?.encodeAs('arn')
        .toTfJson(),
  };
}

/// Exactly one of `lake_formation`, `redshift`, `s3_access_grants` on the `service_integration` block of `aws_redshift_idc_application`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.lakeFormation(...)`.
sealed class RedshiftIdcApplicationServiceIntegration {
  const RedshiftIdcApplicationServiceIntegration();

  /// Sets `lake_formation`.
  const factory RedshiftIdcApplicationServiceIntegration.lakeFormation(
    List<RedshiftIdcApplicationLakeFormation> lakeFormation,
  ) = RedshiftIdcApplicationServiceIntegrationLakeFormation;

  /// Sets `redshift`.
  const factory RedshiftIdcApplicationServiceIntegration.redshift(
    List<RedshiftIdcApplicationRedshift> redshift,
  ) = RedshiftIdcApplicationServiceIntegrationRedshift;

  /// Sets `s3_access_grants`.
  const factory RedshiftIdcApplicationServiceIntegration.s3AccessGrants(
    List<RedshiftIdcApplicationS3AccessGrants> s3AccessGrants,
  ) = RedshiftIdcApplicationServiceIntegrationS3AccessGrants;

  /// The Terraform argument this choice sets.
  @internal
  String get blockKey;

  @internal
  Map<String, Object?> encode();
}

/// The [RedshiftIdcApplicationServiceIntegration.lakeFormation] choice: sets `lake_formation`.
final class RedshiftIdcApplicationServiceIntegrationLakeFormation
    extends RedshiftIdcApplicationServiceIntegration {
  const RedshiftIdcApplicationServiceIntegrationLakeFormation(
    this.lakeFormation,
  );

  final List<RedshiftIdcApplicationLakeFormation> lakeFormation;

  @internal
  @override
  String get blockKey => 'lake_formation';

  @internal
  @override
  Map<String, Object?> encode() => {
    'lake_formation': [for (final e in lakeFormation) e.encode()],
  };
}

/// The [RedshiftIdcApplicationServiceIntegration.redshift] choice: sets `redshift`.
final class RedshiftIdcApplicationServiceIntegrationRedshift
    extends RedshiftIdcApplicationServiceIntegration {
  const RedshiftIdcApplicationServiceIntegrationRedshift(this.redshift);

  final List<RedshiftIdcApplicationRedshift> redshift;

  @internal
  @override
  String get blockKey => 'redshift';

  @internal
  @override
  Map<String, Object?> encode() => {
    'redshift': [for (final e in redshift) e.encode()],
  };
}

/// The [RedshiftIdcApplicationServiceIntegration.s3AccessGrants] choice: sets `s3_access_grants`.
final class RedshiftIdcApplicationServiceIntegrationS3AccessGrants
    extends RedshiftIdcApplicationServiceIntegration {
  const RedshiftIdcApplicationServiceIntegrationS3AccessGrants(
    this.s3AccessGrants,
  );

  final List<RedshiftIdcApplicationS3AccessGrants> s3AccessGrants;

  @internal
  @override
  String get blockKey => 's3_access_grants';

  @internal
  @override
  Map<String, Object?> encode() => {
    's3_access_grants': [for (final e in s3AccessGrants) e.encode()],
  };
}

/// Typed helper for the `service_integration.lake_formation` block of
/// `aws_redshift_idc_application` (derived from provider schema).
@immutable
final class RedshiftIdcApplicationLakeFormation {
  const RedshiftIdcApplicationLakeFormation({this.lakeFormationQuery});

  final List<RedshiftIdcApplicationLakeFormationQuery>? lakeFormationQuery;

  @internal
  Map<String, Object?> encode() => {
    if (lakeFormationQuery != null)
      'lake_formation_query': [for (final e in lakeFormationQuery!) e.encode()],
  };
}

/// Typed helper for the `service_integration.lake_formation.lake_formation_query` block of
/// `aws_redshift_idc_application` (derived from provider schema).
@immutable
final class RedshiftIdcApplicationLakeFormationQuery {
  const RedshiftIdcApplicationLakeFormationQuery({required this.authorization});

  final RedshiftIdcApplicationAuthorization authorization;

  @internal
  Map<String, Object?> encode() => {'authorization': authorization.toTfJson()};
}

/// `authorization` — derived from the provider schema description.
extension type const RedshiftIdcApplicationAuthorization._(TfArg<String> _)
    implements TfArg<String> {
  RedshiftIdcApplicationAuthorization.variable(String name)
    : this._(TfArg.variable(name));
  RedshiftIdcApplicationAuthorization.expression(String template)
    : this._(TfArg.expression(template));
  const RedshiftIdcApplicationAuthorization.arg(TfArg<String> arg)
    : this._(arg);

  static const enabled = RedshiftIdcApplicationAuthorization._(
    TfArgLiteral('Enabled'),
  );
  static const disabled = RedshiftIdcApplicationAuthorization._(
    TfArgLiteral('Disabled'),
  );

  static const List<RedshiftIdcApplicationAuthorization> values = [
    enabled,
    disabled,
  ];
}

/// Typed helper for the `service_integration.redshift` block of
/// `aws_redshift_idc_application` (derived from provider schema).
@immutable
final class RedshiftIdcApplicationRedshift {
  const RedshiftIdcApplicationRedshift({this.connect});

  final List<RedshiftIdcApplicationConnect>? connect;

  @internal
  Map<String, Object?> encode() => {
    if (connect != null) 'connect': [for (final e in connect!) e.encode()],
  };
}

/// Typed helper for the `service_integration.redshift.connect` block of
/// `aws_redshift_idc_application` (derived from provider schema).
@immutable
final class RedshiftIdcApplicationConnect {
  const RedshiftIdcApplicationConnect({required this.authorization});

  final RedshiftIdcApplicationAuthorization authorization;

  @internal
  Map<String, Object?> encode() => {'authorization': authorization.toTfJson()};
}

/// Typed helper for the `service_integration.s3_access_grants` block of
/// `aws_redshift_idc_application` (derived from provider schema).
@immutable
final class RedshiftIdcApplicationS3AccessGrants {
  const RedshiftIdcApplicationS3AccessGrants({this.readWriteAccess});

  final List<RedshiftIdcApplicationReadWriteAccess>? readWriteAccess;

  @internal
  Map<String, Object?> encode() => {
    if (readWriteAccess != null)
      'read_write_access': [for (final e in readWriteAccess!) e.encode()],
  };
}

/// Typed helper for the `service_integration.s3_access_grants.read_write_access` block of
/// `aws_redshift_idc_application` (derived from provider schema).
@immutable
final class RedshiftIdcApplicationReadWriteAccess {
  const RedshiftIdcApplicationReadWriteAccess({required this.authorization});

  final RedshiftIdcApplicationAuthorization authorization;

  @internal
  Map<String, Object?> encode() => {'authorization': authorization.toTfJson()};
}

/// Factory wrapper for `aws_redshift_idc_application`.
final class AwsRedshiftIdcApplication extends Resource {
  AwsRedshiftIdcApplication(
    super.localName, {
    RedshiftIdcApplicationType? applicationType,
    required RefTo<AwsIamRole> iamRoleArn,
    required TfArg<String> idcDisplayName,
    required TfArg<String> idcInstanceArn,
    TfArg<String>? identityNamespace,
    required TfArg<String> redshiftIdcApplicationName,
    TfArg<String>? region,
    TfArg<Map<String, String>>? tags,
    List<RedshiftIdcApplicationAuthorizedTokenIssuer>? authorizedTokenIssuer,
    List<RedshiftIdcApplicationServiceIntegration>? serviceIntegration,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'application_type': ?applicationType,
           'iam_role_arn': iamRoleArn.encodeAs('arn'),
           'idc_display_name': idcDisplayName,
           'idc_instance_arn': idcInstanceArn,
           'identity_namespace': ?identityNamespace,
           'redshift_idc_application_name': redshiftIdcApplicationName,
           'region': ?region,
           'tags': ?tags,
           if (authorizedTokenIssuer != null)
             'authorized_token_issuer': TfArg.literal([
               for (final e in authorizedTokenIssuer) e.encode(),
             ]),
           if (serviceIntegration != null)
             'service_integration': TfArg.literal([
               for (final e in serviceIntegration) e.encode(),
             ]),
         },
       );

  static const String tfType = 'aws_redshift_idc_application';

  @override
  Set<String> get sensitiveFields => _awsRedshiftIdcApplicationSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsRedshiftIdcApplication>`.
  RefTo<AwsRedshiftIdcApplication> get ref => RefTo.of(this);

  /// Reference to `idc_managed_application_arn` attribute.
  TfRef<String> get idcManagedApplicationArn =>
      TfRef.attribute<String>(this, 'idc_managed_application_arn');

  /// Reference to `redshift_idc_application_arn` attribute.
  TfRef<String> get redshiftIdcApplicationArn =>
      TfRef.attribute<String>(this, 'redshift_idc_application_arn');

  /// Reference to `tags_all` attribute.
  TfRef<Map<String, String>> get tagsAll =>
      TfRef.attribute<Map<String, String>>(this, 'tags_all');

  /// Reference to `application_type` attribute.
  TfRef<String> get applicationType =>
      TfRef.attribute<String>(this, 'application_type');

  /// Reference to `iam_role_arn` attribute.
  TfRef<String> get iamRoleArn => TfRef.attribute<String>(this, 'iam_role_arn');

  /// Reference to `idc_display_name` attribute.
  TfRef<String> get idcDisplayName =>
      TfRef.attribute<String>(this, 'idc_display_name');

  /// Reference to `idc_instance_arn` attribute.
  TfRef<String> get idcInstanceArn =>
      TfRef.attribute<String>(this, 'idc_instance_arn');

  /// Reference to `identity_namespace` attribute.
  TfRef<String> get identityNamespace =>
      TfRef.attribute<String>(this, 'identity_namespace');

  /// Reference to `redshift_idc_application_name` attribute.
  TfRef<String> get redshiftIdcApplicationName =>
      TfRef.attribute<String>(this, 'redshift_idc_application_name');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');
}
