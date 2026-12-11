// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../project/appwrite_project.dart' show AppwriteProject;

/// Sensitive field paths for `appwrite_auth_user`.
const Set<String> _appwriteAuthUserSensitive = <String>{
  'password',
  'password_hash.hash',
  'password_hash.salt',
  'password_hash.salt_separator',
  'password_hash.signer_key',
  'password_wo',
};

/// At most one of `password`, `password_wo` on `appwrite_auth_user`: the provider rejects
/// more than one, so each variant sets one of them and a
/// null choice sets none.
///
/// Pick one with a dot shorthand: `.password(...)`.
sealed class AuthUserPassword {
  const AuthUserPassword();

  /// Sets `password`.
  const factory AuthUserPassword.password(Sensitive<String> password) =
      AuthUserPasswordChoice;

  /// Sets `password_wo`.
  const factory AuthUserPassword.passwordWo(Sensitive<String> passwordWo) =
      AuthUserPasswordWo;

  /// The Terraform argument this choice sets.
  @internal
  String get blockKey;

  @internal
  Map<String, Object?> encode();

  /// The resource arguments behind [encode], as the caller's
  /// [TfArg]s.
  @internal
  Map<String, TfArg<Object?>> get argMap;
}

/// The [AuthUserPassword.password] choice: sets `password`.
final class AuthUserPasswordChoice extends AuthUserPassword {
  const AuthUserPasswordChoice(this.password);

  final Sensitive<String> password;

  @internal
  @override
  String get blockKey => 'password';

  @internal
  @override
  Map<String, Object?> encode() => {'password': password.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'password': password};
}

/// The [AuthUserPassword.passwordWo] choice: sets `password_wo`.
final class AuthUserPasswordWo extends AuthUserPassword {
  const AuthUserPasswordWo(this.passwordWo);

  final Sensitive<String> passwordWo;

  @internal
  @override
  String get blockKey => 'password_wo';

  @internal
  @override
  Map<String, Object?> encode() => {'password_wo': passwordWo.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'password_wo': passwordWo};
}

/// Typed helper for the `password_hash` block of
/// `appwrite_auth_user` (derived from provider schema).
@immutable
final class AuthUserPasswordHash {
  const AuthUserPasswordHash({
    required this.algorithm,
    this.cpuCost,
    required this.hash,
    this.length,
    this.memoryCost,
    this.parallelCost,
    this.salt,
    this.saltSeparator,
    this.shaVersion,
    this.signerKey,
  });

  final TfArg<String> algorithm;

  final TfArg<num>? cpuCost;

  final Sensitive<String> hash;

  final TfArg<num>? length;

  final TfArg<num>? memoryCost;

  final TfArg<num>? parallelCost;

  final Sensitive<String>? salt;

  final Sensitive<String>? saltSeparator;

  final TfArg<String>? shaVersion;

  final Sensitive<String>? signerKey;

  @internal
  Map<String, Object?> encode() => {
    'algorithm': algorithm.toTfJson(),
    'cpu_cost': ?cpuCost?.toTfJson(),
    'hash': hash.toTfJson(),
    'length': ?length?.toTfJson(),
    'memory_cost': ?memoryCost?.toTfJson(),
    'parallel_cost': ?parallelCost?.toTfJson(),
    'salt': ?salt?.toTfJson(),
    'salt_separator': ?saltSeparator?.toTfJson(),
    'sha_version': ?shaVersion?.toTfJson(),
    'signer_key': ?signerKey?.toTfJson(),
  };
}

/// Factory wrapper for `appwrite_auth_user`.
///
/// Manages an Appwrite user.
final class AppwriteAuthUser extends Resource {
  AppwriteAuthUser(
    super.localName, {
    TfArg<String>? email,
    TfArg<bool>? emailVerification,
    TfArg<List<String>>? labels,
    TfArg<bool>? mfa,
    TfArg<String>? name,
    AuthUserPassword? password,
    TfArg<num>? passwordWoVersion,
    TfArg<String>? phone,
    TfArg<bool>? phoneVerification,
    TfArg<String>? prefs,
    RefTo<AppwriteProject>? projectId,
    TfArg<bool>? status,
    AuthUserPasswordHash? passwordHash,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'email': ?email,
           'email_verification': ?emailVerification,
           'labels': ?labels,
           'mfa': ?mfa,
           'name': ?name,
           ...?password?.argMap,
           'password_wo_version': ?passwordWoVersion,
           'phone': ?phone,
           'phone_verification': ?phoneVerification,
           'prefs': ?prefs,
           'project_id': ?projectId?.encodeAs('id'),
           'status': ?status,
           if (passwordHash != null)
             'password_hash': TfArg.literal(passwordHash.encode()),
         },
       );

  static const String tfType = 'appwrite_auth_user';

  @override
  Set<String> get sensitiveFields => _appwriteAuthUserSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AppwriteAuthUser>`.
  RefTo<AppwriteAuthUser> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `created_at` attribute.
  TfRef<String> get createdAt => TfRef.attribute<String>(this, 'created_at');

  /// Reference to `updated_at` attribute.
  TfRef<String> get updatedAt => TfRef.attribute<String>(this, 'updated_at');

  /// Reference to `email` attribute.
  TfRef<String> get email => TfRef.attribute<String>(this, 'email');

  /// Reference to `email_verification` attribute.
  TfRef<bool> get emailVerification =>
      TfRef.attribute<bool>(this, 'email_verification');

  /// Reference to `labels` attribute.
  TfRef<List<String>> get labels =>
      TfRef.attribute<List<String>>(this, 'labels');

  /// Reference to `mfa` attribute.
  TfRef<bool> get mfa => TfRef.attribute<bool>(this, 'mfa');

  /// Reference to `password` attribute.
  TfRef<String> get password => TfRef.attribute<String>(this, 'password');

  /// Reference to `password_wo_version` attribute.
  TfRef<num> get passwordWoVersion =>
      TfRef.attribute<num>(this, 'password_wo_version');

  /// Reference to `phone` attribute.
  TfRef<String> get phone => TfRef.attribute<String>(this, 'phone');

  /// Reference to `phone_verification` attribute.
  TfRef<bool> get phoneVerification =>
      TfRef.attribute<bool>(this, 'phone_verification');

  /// Reference to `prefs` attribute.
  TfRef<String> get prefs => TfRef.attribute<String>(this, 'prefs');

  /// Reference to `project_id` attribute.
  TfRef<String> get projectId => TfRef.attribute<String>(this, 'project_id');

  /// Reference to `status` attribute.
  TfRef<bool> get status => TfRef.attribute<bool>(this, 'status');
}
