// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../chime/aws_chime_voice_connector.dart' show AwsChimeVoiceConnector;

/// Sensitive field paths for `aws_chime_voice_connector_group`.
const Set<String> _awsChimeVoiceConnectorGroupSensitive = <String>{};

/// Typed helper for the `connector` block of
/// `aws_chime_voice_connector_group` (derived from provider schema).
@immutable
final class ChimeVoiceConnectorGroupConnector {
  const ChimeVoiceConnectorGroupConnector({
    required this.priority,
    required this.voiceConnectorId,
  });

  final TfArg<num> priority;

  final RefTo<AwsChimeVoiceConnector> voiceConnectorId;

  @internal
  Map<String, Object?> encode() => {
    'priority': priority.toTfJson(),
    'voice_connector_id': voiceConnectorId.encodeAs('id').toTfJson(),
  };
}

/// Factory wrapper for `aws_chime_voice_connector_group`.
final class AwsChimeVoiceConnectorGroup extends Resource {
  AwsChimeVoiceConnectorGroup(
    super.localName, {
    required TfArg<String> name,
    TfArg<String>? region,
    List<ChimeVoiceConnectorGroupConnector>? connector,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'name': name,
           'region': ?region,
           if (connector != null)
             'connector': TfArg.literal([
               for (final e in connector) e.encode(),
             ]),
         },
       );

  static const String tfType = 'aws_chime_voice_connector_group';

  @override
  Set<String> get sensitiveFields => _awsChimeVoiceConnectorGroupSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsChimeVoiceConnectorGroup>`.
  RefTo<AwsChimeVoiceConnectorGroup> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
