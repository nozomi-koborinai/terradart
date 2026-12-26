// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../transfer/aws_transfer_server.dart' show AwsTransferServer;
import '../transfer/aws_transfer_user.dart' show AwsTransferUser;

/// Sensitive field paths for `aws_transfer_ssh_key`.
const Set<String> _awsTransferSshKeySensitive = <String>{};

/// Factory wrapper for `aws_transfer_ssh_key`.
final class AwsTransferSshKey extends Resource {
  AwsTransferSshKey(
    super.localName, {
    required TfArg<String> body,
    TfArg<String>? region,
    required RefTo<AwsTransferServer> serverId,
    required RefTo<AwsTransferUser> userName,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'body': body,
           'region': ?region,
           'server_id': serverId.encodeAs('id'),
           'user_name': userName.encodeAs('user_name'),
         },
       );

  static const String tfType = 'aws_transfer_ssh_key';

  @override
  Set<String> get sensitiveFields => _awsTransferSshKeySensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsTransferSshKey>`.
  RefTo<AwsTransferSshKey> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `ssh_key_id` attribute.
  TfRef<String> get sshKeyId => TfRef.attribute<String>(this, 'ssh_key_id');

  /// Reference to `body` attribute.
  TfRef<String> get body => TfRef.attribute<String>(this, 'body');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `server_id` attribute.
  TfRef<String> get serverId => TfRef.attribute<String>(this, 'server_id');

  /// Reference to `user_name` attribute.
  TfRef<String> get userName => TfRef.attribute<String>(this, 'user_name');
}
