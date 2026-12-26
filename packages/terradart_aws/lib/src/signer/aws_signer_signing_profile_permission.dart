// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../signer/aws_signer_signing_profile.dart' show AwsSignerSigningProfile;

/// Sensitive field paths for `aws_signer_signing_profile_permission`.
const Set<String> _awsSignerSigningProfilePermissionSensitive = <String>{};

/// Signer Signing Profile Permission enum for `action`.
extension type const SignerSigningProfilePermissionAction._(TfArg<String> _)
    implements TfArg<String> {
  SignerSigningProfilePermissionAction.variable(String name)
    : this._(TfArg.variable(name));
  SignerSigningProfilePermissionAction.expression(String template)
    : this._(TfArg.expression(template));
  const SignerSigningProfilePermissionAction.arg(TfArg<String> arg)
    : this._(arg);

  static const signerStartsigningjob = SignerSigningProfilePermissionAction._(
    TfArgLiteral('signer:StartSigningJob'),
  );
  static const signerGetsigningprofile = SignerSigningProfilePermissionAction._(
    TfArgLiteral('signer:GetSigningProfile'),
  );
  static const signerRevokesignature = SignerSigningProfilePermissionAction._(
    TfArgLiteral('signer:RevokeSignature'),
  );
  static const signerSignpayload = SignerSigningProfilePermissionAction._(
    TfArgLiteral('signer:SignPayload'),
  );

  static const List<SignerSigningProfilePermissionAction> values = [
    signerStartsigningjob,
    signerGetsigningprofile,
    signerRevokesignature,
    signerSignpayload,
  ];
}

/// At most one of `statement_id`, `statement_id_prefix` on `aws_signer_signing_profile_permission`: the provider rejects
/// more than one, so each variant sets one of them and a
/// null choice sets none.
///
/// Pick one with a dot shorthand: `.statementId(...)`.
sealed class SignerSigningProfilePermissionStatementId {
  const SignerSigningProfilePermissionStatementId();

  /// Sets `statement_id`.
  const factory SignerSigningProfilePermissionStatementId.statementId(
    TfArg<String> statementId,
  ) = SignerSigningProfilePermissionStatementIdChoice;

  /// Sets `statement_id_prefix`.
  const factory SignerSigningProfilePermissionStatementId.statementIdPrefix(
    TfArg<String> statementIdPrefix,
  ) = SignerSigningProfilePermissionStatementIdPrefix;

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

/// The [SignerSigningProfilePermissionStatementId.statementId] choice: sets `statement_id`.
final class SignerSigningProfilePermissionStatementIdChoice
    extends SignerSigningProfilePermissionStatementId {
  const SignerSigningProfilePermissionStatementIdChoice(this.statementId);

  final TfArg<String> statementId;

  @internal
  @override
  String get blockKey => 'statement_id';

  @internal
  @override
  Map<String, Object?> encode() => {'statement_id': statementId.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'statement_id': statementId};
}

/// The [SignerSigningProfilePermissionStatementId.statementIdPrefix] choice: sets `statement_id_prefix`.
final class SignerSigningProfilePermissionStatementIdPrefix
    extends SignerSigningProfilePermissionStatementId {
  const SignerSigningProfilePermissionStatementIdPrefix(this.statementIdPrefix);

  final TfArg<String> statementIdPrefix;

  @internal
  @override
  String get blockKey => 'statement_id_prefix';

  @internal
  @override
  Map<String, Object?> encode() => {
    'statement_id_prefix': statementIdPrefix.toTfJson(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'statement_id_prefix': statementIdPrefix,
  };
}

/// Factory wrapper for `aws_signer_signing_profile_permission`.
final class AwsSignerSigningProfilePermission extends Resource {
  AwsSignerSigningProfilePermission(
    super.localName, {
    required SignerSigningProfilePermissionAction action,
    required TfArg<String> principal,
    required RefTo<AwsSignerSigningProfile> profileName,
    TfArg<String>? profileVersion,
    TfArg<String>? region,
    SignerSigningProfilePermissionStatementId? statementId,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'action': action,
           'principal': principal,
           'profile_name': profileName.encodeAs('name'),
           'profile_version': ?profileVersion,
           'region': ?region,
           ...?statementId?.argMap,
         },
       );

  static const String tfType = 'aws_signer_signing_profile_permission';

  @override
  Set<String> get sensitiveFields =>
      _awsSignerSigningProfilePermissionSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsSignerSigningProfilePermission>`.
  RefTo<AwsSignerSigningProfilePermission> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `action` attribute.
  TfRef<String> get action => TfRef.attribute<String>(this, 'action');

  /// Reference to `principal` attribute.
  TfRef<String> get principal => TfRef.attribute<String>(this, 'principal');

  /// Reference to `profile_name` attribute.
  TfRef<String> get profileName =>
      TfRef.attribute<String>(this, 'profile_name');

  /// Reference to `profile_version` attribute.
  TfRef<String> get profileVersion =>
      TfRef.attribute<String>(this, 'profile_version');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `statement_id` attribute.
  TfRef<String> get statementId =>
      TfRef.attribute<String>(this, 'statement_id');

  /// Reference to `statement_id_prefix` attribute.
  TfRef<String> get statementIdPrefix =>
      TfRef.attribute<String>(this, 'statement_id_prefix');
}
