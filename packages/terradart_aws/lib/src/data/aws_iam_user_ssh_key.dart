// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../iam/aws_iam_user_ssh_key.dart';

/// Sensitive field paths for `aws_iam_user_ssh_key`.
const Set<String> _awsIamUserSshKeySensitive = <String>{};

/// Data Iam User Ssh Key enum for `encoding`.
extension type const DataIamUserSshKeyEncoding._(TfArg<String> _)
    implements TfArg<String> {
  DataIamUserSshKeyEncoding.variable(String name)
    : this._(TfArg.variable(name));
  DataIamUserSshKeyEncoding.expression(String template)
    : this._(TfArg.expression(template));
  const DataIamUserSshKeyEncoding.arg(TfArg<String> arg) : this._(arg);

  static const ssh = DataIamUserSshKeyEncoding._(TfArgLiteral('SSH'));
  static const pem = DataIamUserSshKeyEncoding._(TfArgLiteral('PEM'));

  static const List<DataIamUserSshKeyEncoding> values = [ssh, pem];
}

/// Factory wrapper for `aws_iam_user_ssh_key`.
final class DataAwsIamUserSshKey extends Data {
  DataAwsIamUserSshKey(
    super.localName, {
    required DataIamUserSshKeyEncoding encoding,
    required TfArg<String> sshPublicKeyId,
    required TfArg<String> username,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'encoding': encoding,
           'ssh_public_key_id': sshPublicKeyId,
           'username': username,
         },
       );

  static const String tfType = 'aws_iam_user_ssh_key';

  @override
  Set<String> get sensitiveFields => _awsIamUserSshKeySensitive;

  /// A reference to the `aws_iam_user_ssh_key` this data source reads, for
  /// arguments typed `RefTo<AwsIamUserSshKey>`.
  RefTo<AwsIamUserSshKey> get ref => refAs<AwsIamUserSshKey>();

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `fingerprint` attribute.
  TfRef<String> get fingerprint => TfRef.attribute<String>(this, 'fingerprint');

  /// Reference to `public_key` attribute.
  TfRef<String> get publicKey => TfRef.attribute<String>(this, 'public_key');

  /// Reference to `status` attribute.
  TfRef<String> get status => TfRef.attribute<String>(this, 'status');

  /// Reference to `encoding` attribute.
  TfRef<String> get encoding => TfRef.attribute<String>(this, 'encoding');

  /// Reference to `ssh_public_key_id` attribute.
  TfRef<String> get sshPublicKeyId =>
      TfRef.attribute<String>(this, 'ssh_public_key_id');

  /// Reference to `username` attribute.
  TfRef<String> get username => TfRef.attribute<String>(this, 'username');
}
