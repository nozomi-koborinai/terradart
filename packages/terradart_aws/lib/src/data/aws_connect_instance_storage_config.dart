// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../connect/aws_connect_instance.dart' show AwsConnectInstance;
import '../connect/aws_connect_instance_storage_config.dart';

/// Sensitive field paths for `aws_connect_instance_storage_config`.
const Set<String> _awsConnectInstanceStorageConfigSensitive = <String>{};

/// Data Connect Instance Storage Config Resource enum for `resource_type`.
extension type const DataConnectInstanceStorageConfigResourceType._(
  TfArg<String> _
)
    implements TfArg<String> {
  DataConnectInstanceStorageConfigResourceType.variable(String name)
    : this._(TfArg.variable(name));
  DataConnectInstanceStorageConfigResourceType.expression(String template)
    : this._(TfArg.expression(template));
  const DataConnectInstanceStorageConfigResourceType.arg(TfArg<String> arg)
    : this._(arg);

  static const chatTranscripts = DataConnectInstanceStorageConfigResourceType._(
    TfArgLiteral('CHAT_TRANSCRIPTS'),
  );
  static const callRecordings = DataConnectInstanceStorageConfigResourceType._(
    TfArgLiteral('CALL_RECORDINGS'),
  );
  static const scheduledReports =
      DataConnectInstanceStorageConfigResourceType._(
        TfArgLiteral('SCHEDULED_REPORTS'),
      );
  static const mediaStreams = DataConnectInstanceStorageConfigResourceType._(
    TfArgLiteral('MEDIA_STREAMS'),
  );
  static const contactTraceRecords =
      DataConnectInstanceStorageConfigResourceType._(
        TfArgLiteral('CONTACT_TRACE_RECORDS'),
      );
  static const agentEvents = DataConnectInstanceStorageConfigResourceType._(
    TfArgLiteral('AGENT_EVENTS'),
  );
  static const realTimeContactAnalysisSegments =
      DataConnectInstanceStorageConfigResourceType._(
        TfArgLiteral('REAL_TIME_CONTACT_ANALYSIS_SEGMENTS'),
      );
  static const attachments = DataConnectInstanceStorageConfigResourceType._(
    TfArgLiteral('ATTACHMENTS'),
  );
  static const contactEvaluations =
      DataConnectInstanceStorageConfigResourceType._(
        TfArgLiteral('CONTACT_EVALUATIONS'),
      );
  static const screenRecordings =
      DataConnectInstanceStorageConfigResourceType._(
        TfArgLiteral('SCREEN_RECORDINGS'),
      );
  static const realTimeContactAnalysisChatSegments =
      DataConnectInstanceStorageConfigResourceType._(
        TfArgLiteral('REAL_TIME_CONTACT_ANALYSIS_CHAT_SEGMENTS'),
      );
  static const realTimeContactAnalysisVoiceSegments =
      DataConnectInstanceStorageConfigResourceType._(
        TfArgLiteral('REAL_TIME_CONTACT_ANALYSIS_VOICE_SEGMENTS'),
      );
  static const emailMessages = DataConnectInstanceStorageConfigResourceType._(
    TfArgLiteral('EMAIL_MESSAGES'),
  );

  static const List<DataConnectInstanceStorageConfigResourceType> values = [
    chatTranscripts,
    callRecordings,
    scheduledReports,
    mediaStreams,
    contactTraceRecords,
    agentEvents,
    realTimeContactAnalysisSegments,
    attachments,
    contactEvaluations,
    screenRecordings,
    realTimeContactAnalysisChatSegments,
    realTimeContactAnalysisVoiceSegments,
    emailMessages,
  ];
}

/// Factory wrapper for `aws_connect_instance_storage_config`.
final class DataAwsConnectInstanceStorageConfig extends Data {
  DataAwsConnectInstanceStorageConfig(
    super.localName, {
    required TfArg<String> associationId,
    required RefTo<AwsConnectInstance> instanceId,
    TfArg<String>? region,
    required DataConnectInstanceStorageConfigResourceType resourceType,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'association_id': associationId,
           'instance_id': instanceId.encodeAs('id'),
           'region': ?region,
           'resource_type': resourceType,
         },
       );

  static const String tfType = 'aws_connect_instance_storage_config';

  @override
  Set<String> get sensitiveFields => _awsConnectInstanceStorageConfigSensitive;

  /// A reference to the `aws_connect_instance_storage_config` this data source reads, for
  /// arguments typed `RefTo<AwsConnectInstanceStorageConfig>`.
  RefTo<AwsConnectInstanceStorageConfig> get ref =>
      refAs<AwsConnectInstanceStorageConfig>();

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `storage_config` attribute.
  TfRef<List<Map<String, Object?>>> get storageConfig =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'storage_config');

  /// Reference to `association_id` attribute.
  TfRef<String> get associationId =>
      TfRef.attribute<String>(this, 'association_id');

  /// Reference to `instance_id` attribute.
  TfRef<String> get instanceId => TfRef.attribute<String>(this, 'instance_id');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `resource_type` attribute.
  TfRef<String> get resourceType =>
      TfRef.attribute<String>(this, 'resource_type');
}
