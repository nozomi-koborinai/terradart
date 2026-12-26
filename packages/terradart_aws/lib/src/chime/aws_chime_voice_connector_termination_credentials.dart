// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../chime/aws_chime_voice_connector.dart' show AwsChimeVoiceConnector;

/// Sensitive field paths for `aws_chime_voice_connector_termination_credentials`.
const Set<String> _awsChimeVoiceConnectorTerminationCredentialsSensitive =
    <String>{'credentials.password'};

/// Typed helper for the `credentials` block of
/// `aws_chime_voice_connector_termination_credentials` (derived from provider schema).
@immutable
final class ChimeVoiceConnectorTerminationCredentials {
  const ChimeVoiceConnectorTerminationCredentials({
    required this.password,
    required this.username,
  });

  final Sensitive<String> password;

  final TfArg<String> username;

  @internal
  Map<String, Object?> encode() => {
    'password': password.toTfJson(),
    'username': username.toTfJson(),
  };
}

/// Factory wrapper for `aws_chime_voice_connector_termination_credentials`.
final class AwsChimeVoiceConnectorTerminationCredentials extends Resource {
  AwsChimeVoiceConnectorTerminationCredentials(
    super.localName, {
    TfArg<String>? region,
    required RefTo<AwsChimeVoiceConnector> voiceConnectorId,
    required List<ChimeVoiceConnectorTerminationCredentials> credentials,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'region': ?region,
           'voice_connector_id': voiceConnectorId.encodeAs('id'),
           'credentials': TfArg.literal([
             for (final e in credentials) e.encode(),
           ]),
         },
       );

  static const String tfType =
      'aws_chime_voice_connector_termination_credentials';

  @override
  Set<String> get sensitiveFields =>
      _awsChimeVoiceConnectorTerminationCredentialsSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsChimeVoiceConnectorTerminationCredentials>`.
  RefTo<AwsChimeVoiceConnectorTerminationCredentials> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `voice_connector_id` attribute.
  TfRef<String> get voiceConnectorId =>
      TfRef.attribute<String>(this, 'voice_connector_id');
}
