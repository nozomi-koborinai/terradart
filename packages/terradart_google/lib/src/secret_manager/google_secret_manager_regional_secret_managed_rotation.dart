// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../secret_manager/google_secret_manager_regional_secret.dart'
    show GoogleSecretManagerRegionalSecret;
import '../sql/google_sql_database_instance.dart'
    show GoogleSqlDatabaseInstance;

/// Sensitive field paths for `google_secret_manager_regional_secret_managed_rotation`.
const Set<String> _googleSecretManagerRegionalSecretManagedRotationSensitive =
    <String>{
      'cloud_sql_single_user_credentials.password',
      'cloud_sql_single_user_credentials.password_wo',
    };

/// Typed helper for the `cloud_sql_single_user_credentials` block of
/// `google_secret_manager_regional_secret_managed_rotation` (derived from provider schema).
@immutable
final class SecretManagerRegionalSecretManagedRotationCloudSqlSingleUserCredentials {
  const SecretManagerRegionalSecretManagedRotationCloudSqlSingleUserCredentials({
    required this.instanceId,
    this.password,
    this.passwordWoVersion,
    required this.username,
  });

  final RefTo<GoogleSqlDatabaseInstance> instanceId;

  final SecretManagerRegionalSecretManagedRotationPassword? password;

  final TfArg<String>? passwordWoVersion;

  final TfArg<String> username;

  @internal
  Map<String, Object?> encode() => {
    'instance_id': instanceId.encodeAs('name').toTfJson(),
    ...?password?.encode(),
    'password_wo_version': ?passwordWoVersion?.toTfJson(),
    'username': username.toTfJson(),
  };
}

/// At most one of `password`, `password_wo` on the `cloud_sql_single_user_credentials` block of `google_secret_manager_regional_secret_managed_rotation`: the provider rejects
/// more than one, so each variant sets one of them and a
/// null choice sets none.
///
/// Pick one with a dot shorthand: `.password(...)`.
sealed class SecretManagerRegionalSecretManagedRotationPassword {
  const SecretManagerRegionalSecretManagedRotationPassword();

  /// Sets `password`.
  const factory SecretManagerRegionalSecretManagedRotationPassword.password(
    Sensitive<String> password,
  ) = SecretManagerRegionalSecretManagedRotationPasswordChoice;

  /// Sets `password_wo`.
  const factory SecretManagerRegionalSecretManagedRotationPassword.passwordWo(
    Sensitive<String> passwordWo,
  ) = SecretManagerRegionalSecretManagedRotationPasswordWo;

  /// The Terraform argument this choice sets.
  @internal
  String get blockKey;

  @internal
  Map<String, Object?> encode();
}

/// The [SecretManagerRegionalSecretManagedRotationPassword.password] choice: sets `password`.
final class SecretManagerRegionalSecretManagedRotationPasswordChoice
    extends SecretManagerRegionalSecretManagedRotationPassword {
  const SecretManagerRegionalSecretManagedRotationPasswordChoice(this.password);

  final Sensitive<String> password;

  @internal
  @override
  String get blockKey => 'password';

  @internal
  @override
  Map<String, Object?> encode() => {'password': password.toTfJson()};
}

/// The [SecretManagerRegionalSecretManagedRotationPassword.passwordWo] choice: sets `password_wo`.
final class SecretManagerRegionalSecretManagedRotationPasswordWo
    extends SecretManagerRegionalSecretManagedRotationPassword {
  const SecretManagerRegionalSecretManagedRotationPasswordWo(this.passwordWo);

  final Sensitive<String> passwordWo;

  @internal
  @override
  String get blockKey => 'password_wo';

  @internal
  @override
  Map<String, Object?> encode() => {'password_wo': passwordWo.toTfJson()};
}

/// Factory wrapper for `google_secret_manager_regional_secret_managed_rotation`.
///
/// Enables managed rotation of Cloud SQL single-user credentials for a regional
/// secret of type `CLOUD_SQL_DB_CREDENTIALS`. When managed rotation is enabled,
/// Secret Manager adds a new secret version containing the credentials and
/// updates the password of the Cloud SQL database user.
///
/// Rotation can be enabled only once for a secret and cannot be disabled.
/// Destroying this resource only removes it from the Terraform state, and a
/// new Cloud SQL instance or user needs a new secret.
///
/// Before the apply, grant the secret's own principal
/// (`policy_member[0].iam_policy_uid_principal` of
/// [GoogleSecretManagerRegionalSecret]) the Cloud SQL permissions to update
/// the user's password.
///
/// A `password` is stored in the Terraform state in plain text; `password_wo`
/// is not, and needs `password_wo_version` beside it.
final class GoogleSecretManagerRegionalSecretManagedRotation extends Resource {
  GoogleSecretManagerRegionalSecretManagedRotation(
    super.localName, {
    required RefTo<GoogleSecretManagerRegionalSecret> secretId,
    required TfArg<String> location,
    required SecretManagerRegionalSecretManagedRotationCloudSqlSingleUserCredentials
    cloudSqlSingleUserCredentials,
    TfArg<String>? project,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'secret_id': secretId.encodeAs('secret_id'),
           'location': location,
           'cloud_sql_single_user_credentials': TfArg.literal(
             cloudSqlSingleUserCredentials.encode(),
           ),
           'project': ?project,
         },
       );

  static const String tfType =
      'google_secret_manager_regional_secret_managed_rotation';

  @override
  Set<String> get sensitiveFields =>
      _googleSecretManagerRegionalSecretManagedRotationSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleSecretManagerRegionalSecretManagedRotation>`.
  RefTo<GoogleSecretManagerRegionalSecretManagedRotation> get ref =>
      RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `rotation` attribute.
  TfRef<List<Map<String, Object?>>> get rotation =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'rotation');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');

  /// Reference to `secret_id` attribute.
  TfRef<String> get secretId => TfRef.attribute<String>(this, 'secret_id');
}
