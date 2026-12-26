// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../chime/aws_chime_voice_connector.dart' show AwsChimeVoiceConnector;
import '../chimesdkmediapipelines/aws_chimesdkmediapipelines_media_insights_pipeline_configuration.dart'
    show AwsChimesdkmediapipelinesMediaInsightsPipelineConfiguration;

/// Sensitive field paths for `aws_chime_voice_connector_streaming`.
const Set<String> _awsChimeVoiceConnectorStreamingSensitive = <String>{};

/// Chime Voice Connector Streaming Notification enum for `streaming_notification_targets`.
extension type const ChimeVoiceConnectorStreamingNotificationTargets._(
  TfArg<String> _
)
    implements TfArg<String> {
  ChimeVoiceConnectorStreamingNotificationTargets.variable(String name)
    : this._(TfArg.variable(name));
  ChimeVoiceConnectorStreamingNotificationTargets.expression(String template)
    : this._(TfArg.expression(template));
  const ChimeVoiceConnectorStreamingNotificationTargets.arg(TfArg<String> arg)
    : this._(arg);
  ChimeVoiceConnectorStreamingNotificationTargets.allOf(
    TfArg<List<String>> whole,
  ) : this._(TfArgAll(whole));

  static const eventBridge = ChimeVoiceConnectorStreamingNotificationTargets._(
    TfArgLiteral('EventBridge'),
  );
  static const sns = ChimeVoiceConnectorStreamingNotificationTargets._(
    TfArgLiteral('SNS'),
  );
  static const sqs = ChimeVoiceConnectorStreamingNotificationTargets._(
    TfArgLiteral('SQS'),
  );

  static const List<ChimeVoiceConnectorStreamingNotificationTargets> values = [
    eventBridge,
    sns,
    sqs,
  ];
}

/// Typed helper for the `media_insights_configuration` block of
/// `aws_chime_voice_connector_streaming` (derived from provider schema).
@immutable
final class ChimeVoiceConnectorStreamingMediaInsightsConfiguration {
  const ChimeVoiceConnectorStreamingMediaInsightsConfiguration({
    this.configurationArn,
    this.disabled,
  });

  final RefTo<AwsChimesdkmediapipelinesMediaInsightsPipelineConfiguration>?
  configurationArn;

  final TfArg<bool>? disabled;

  @internal
  Map<String, Object?> encode() => {
    'configuration_arn': ?configurationArn?.encodeAs('arn').toTfJson(),
    'disabled': ?disabled?.toTfJson(),
  };
}

/// Factory wrapper for `aws_chime_voice_connector_streaming`.
final class AwsChimeVoiceConnectorStreaming extends Resource {
  AwsChimeVoiceConnectorStreaming(
    super.localName, {
    required TfArg<num> dataRetention,
    TfArg<bool>? disabled,
    TfArg<String>? region,
    List<ChimeVoiceConnectorStreamingNotificationTargets>?
    streamingNotificationTargets,
    required RefTo<AwsChimeVoiceConnector> voiceConnectorId,
    ChimeVoiceConnectorStreamingMediaInsightsConfiguration?
    mediaInsightsConfiguration,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'data_retention': dataRetention,
           'disabled': ?disabled,
           'region': ?region,
           'streaming_notification_targets': ?streamingNotificationTargets
               ?.encode(),
           'voice_connector_id': voiceConnectorId.encodeAs('id'),
           if (mediaInsightsConfiguration != null)
             'media_insights_configuration': TfArg.literal(
               mediaInsightsConfiguration.encode(),
             ),
         },
       );

  static const String tfType = 'aws_chime_voice_connector_streaming';

  @override
  Set<String> get sensitiveFields => _awsChimeVoiceConnectorStreamingSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsChimeVoiceConnectorStreaming>`.
  RefTo<AwsChimeVoiceConnectorStreaming> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `data_retention` attribute.
  TfRef<num> get dataRetention => TfRef.attribute<num>(this, 'data_retention');

  /// Reference to `disabled` attribute.
  TfRef<bool> get disabled => TfRef.attribute<bool>(this, 'disabled');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `streaming_notification_targets` attribute.
  TfRef<List<String>> get streamingNotificationTargets =>
      TfRef.attribute<List<String>>(this, 'streaming_notification_targets');

  /// Reference to `voice_connector_id` attribute.
  TfRef<String> get voiceConnectorId =>
      TfRef.attribute<String>(this, 'voice_connector_id');
}
