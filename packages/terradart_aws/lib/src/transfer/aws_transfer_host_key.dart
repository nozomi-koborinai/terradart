// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../transfer/aws_transfer_server.dart' show AwsTransferServer;

/// Sensitive field paths for `aws_transfer_host_key`.
const Set<String> _awsTransferHostKeySensitive = <String>{
  'host_key_body',
  'host_key_body_wo',
};

/// Exactly one of `host_key_body`, `host_key_body_wo` on `aws_transfer_host_key`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.hostKeyBody(...)`.
sealed class TransferHostKeyBody {
  const TransferHostKeyBody();

  /// Sets `host_key_body`.
  const factory TransferHostKeyBody.hostKeyBody(Sensitive<String> hostKeyBody) =
      TransferHostKeyBodyChoice;

  /// Sets `host_key_body_wo`.
  const factory TransferHostKeyBody.hostKeyBodyWo(
    Sensitive<String> hostKeyBodyWo,
  ) = TransferHostKeyBodyWo;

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

/// The [TransferHostKeyBody.hostKeyBody] choice: sets `host_key_body`.
final class TransferHostKeyBodyChoice extends TransferHostKeyBody {
  const TransferHostKeyBodyChoice(this.hostKeyBody);

  final Sensitive<String> hostKeyBody;

  @internal
  @override
  String get blockKey => 'host_key_body';

  @internal
  @override
  Map<String, Object?> encode() => {'host_key_body': hostKeyBody.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'host_key_body': hostKeyBody};
}

/// The [TransferHostKeyBody.hostKeyBodyWo] choice: sets `host_key_body_wo`.
final class TransferHostKeyBodyWo extends TransferHostKeyBody {
  const TransferHostKeyBodyWo(this.hostKeyBodyWo);

  final Sensitive<String> hostKeyBodyWo;

  @internal
  @override
  String get blockKey => 'host_key_body_wo';

  @internal
  @override
  Map<String, Object?> encode() => {
    'host_key_body_wo': hostKeyBodyWo.toTfJson(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'host_key_body_wo': hostKeyBodyWo};
}

/// Factory wrapper for `aws_transfer_host_key`.
final class AwsTransferHostKey extends Resource {
  AwsTransferHostKey(
    super.localName, {
    TfArg<String>? description,
    required TransferHostKeyBody hostKeyBody,
    TfArg<String>? region,
    required RefTo<AwsTransferServer> serverId,
    TfArg<Map<String, String>>? tags,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'description': ?description,
           ...hostKeyBody.argMap,
           'region': ?region,
           'server_id': serverId.encodeAs('id'),
           'tags': ?tags,
         },
       );

  static const String tfType = 'aws_transfer_host_key';

  @override
  Set<String> get sensitiveFields => _awsTransferHostKeySensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsTransferHostKey>`.
  RefTo<AwsTransferHostKey> get ref => RefTo.of(this);

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `host_key_fingerprint` attribute.
  TfRef<String> get hostKeyFingerprint =>
      TfRef.attribute<String>(this, 'host_key_fingerprint');

  /// Reference to `host_key_id` attribute.
  TfRef<String> get hostKeyId => TfRef.attribute<String>(this, 'host_key_id');

  /// Reference to `tags_all` attribute.
  TfRef<Map<String, String>> get tagsAll =>
      TfRef.attribute<Map<String, String>>(this, 'tags_all');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `host_key_body` attribute.
  TfRef<String> get hostKeyBody =>
      TfRef.attribute<String>(this, 'host_key_body');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `server_id` attribute.
  TfRef<String> get serverId => TfRef.attribute<String>(this, 'server_id');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');
}
