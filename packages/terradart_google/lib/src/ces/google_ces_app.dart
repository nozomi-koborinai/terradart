// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../ces/google_ces_guardrail.dart' show GoogleCesGuardrail;
import '../storage/google_storage_bucket.dart' show GoogleStorageBucket;

/// Sensitive field paths for `google_ces_app`.
const Set<String> _googleCesAppSensitive = <String>{};

/// Ces App Tool Execution enum for `tool_execution_mode`.
extension type const CesAppToolExecutionMode._(TfArg<String> _)
    implements TfArg<String> {
  CesAppToolExecutionMode.variable(String name) : this._(TfArg.variable(name));
  CesAppToolExecutionMode.expression(String template)
    : this._(TfArg.expression(template));
  const CesAppToolExecutionMode.arg(TfArg<String> arg) : this._(arg);

  static const parallel = CesAppToolExecutionMode._(TfArgLiteral('PARALLEL'));
  static const sequential = CesAppToolExecutionMode._(
    TfArgLiteral('SEQUENTIAL'),
  );

  static const List<CesAppToolExecutionMode> values = [parallel, sequential];
}

/// Typed helper for the `audio_processing_config` block of
/// `google_ces_app` (derived from provider schema).
@immutable
final class CesAppAudioProcessingConfig {
  const CesAppAudioProcessingConfig({
    this.inactivityTimeout,
    this.ambientSoundConfig,
    this.bargeInConfig,
    this.customVoiceSamples,
    this.synthesizeSpeechConfigs,
  });

  final TfArg<String>? inactivityTimeout;

  final CesAppAmbientSoundConfig? ambientSoundConfig;

  final CesAppBargeInConfig? bargeInConfig;

  final List<CesAppCustomVoiceSamples>? customVoiceSamples;

  final List<CesAppSynthesizeSpeechConfigs>? synthesizeSpeechConfigs;

  @internal
  Map<String, Object?> encode() => {
    'inactivity_timeout': ?inactivityTimeout?.toTfJson(),
    'ambient_sound_config': ?ambientSoundConfig?.encode(),
    'barge_in_config': ?bargeInConfig?.encode(),
    if (customVoiceSamples != null)
      'custom_voice_samples': [for (final e in customVoiceSamples!) e.encode()],
    if (synthesizeSpeechConfigs != null)
      'synthesize_speech_configs': [
        for (final e in synthesizeSpeechConfigs!) e.encode(),
      ],
  };
}

/// Typed helper for the `audio_processing_config.ambient_sound_config` block of
/// `google_ces_app` (derived from provider schema).
@immutable
final class CesAppAmbientSoundConfig {
  const CesAppAmbientSoundConfig({
    this.gcsUri,
    this.prebuiltAmbientSound,
    this.volumeGainDb,
  });

  final TfArg<String>? gcsUri;

  final CesAppPrebuiltAmbientSound? prebuiltAmbientSound;

  final TfArg<num>? volumeGainDb;

  @internal
  Map<String, Object?> encode() => {
    'gcs_uri': ?gcsUri?.toTfJson(),
    'prebuilt_ambient_sound': ?prebuiltAmbientSound?.toTfJson(),
    'volume_gain_db': ?volumeGainDb?.toTfJson(),
  };
}

/// `prebuilt_ambient_sound` — derived from the provider schema description.
extension type const CesAppPrebuiltAmbientSound._(TfArg<String> _)
    implements TfArg<String> {
  CesAppPrebuiltAmbientSound.variable(String name)
    : this._(TfArg.variable(name));
  CesAppPrebuiltAmbientSound.expression(String template)
    : this._(TfArg.expression(template));
  const CesAppPrebuiltAmbientSound.arg(TfArg<String> arg) : this._(arg);

  static const coffeeShop = CesAppPrebuiltAmbientSound._(
    TfArgLiteral('coffee_shop'),
  );
  static const keyboard = CesAppPrebuiltAmbientSound._(
    TfArgLiteral('keyboard'),
  );
  static const keypad = CesAppPrebuiltAmbientSound._(TfArgLiteral('keypad'));
  static const hum = CesAppPrebuiltAmbientSound._(TfArgLiteral('hum'));
  static const office1 = CesAppPrebuiltAmbientSound._(TfArgLiteral('office_1'));
  static const office2 = CesAppPrebuiltAmbientSound._(TfArgLiteral('office_2'));
  static const office3 = CesAppPrebuiltAmbientSound._(TfArgLiteral('office_3'));
  static const room1 = CesAppPrebuiltAmbientSound._(TfArgLiteral('room_1'));
  static const room2 = CesAppPrebuiltAmbientSound._(TfArgLiteral('room_2'));
  static const room3 = CesAppPrebuiltAmbientSound._(TfArgLiteral('room_3'));
  static const room4 = CesAppPrebuiltAmbientSound._(TfArgLiteral('room_4'));
  static const room5 = CesAppPrebuiltAmbientSound._(TfArgLiteral('room_5'));
  static const airConditioner = CesAppPrebuiltAmbientSound._(
    TfArgLiteral('air_conditioner'),
  );

  static const List<CesAppPrebuiltAmbientSound> values = [
    coffeeShop,
    keyboard,
    keypad,
    hum,
    office1,
    office2,
    office3,
    room1,
    room2,
    room3,
    room4,
    room5,
    airConditioner,
  ];
}

/// Typed helper for the `audio_processing_config.barge_in_config` block of
/// `google_ces_app` (derived from provider schema).
@immutable
final class CesAppBargeInConfig {
  const CesAppBargeInConfig({this.bargeInAwareness});

  final TfArg<bool>? bargeInAwareness;

  @internal
  Map<String, Object?> encode() => {
    'barge_in_awareness': ?bargeInAwareness?.toTfJson(),
  };
}

/// Typed helper for the `audio_processing_config.custom_voice_samples` block of
/// `google_ces_app` (derived from provider schema).
@immutable
final class CesAppCustomVoiceSamples {
  const CesAppCustomVoiceSamples({
    this.consentAudioGcsUri,
    this.name,
    this.previewText,
    this.voiceInstruction,
    this.voiceSampleGcsUri,
  });

  final TfArg<String>? consentAudioGcsUri;

  final TfArg<String>? name;

  final TfArg<String>? previewText;

  final TfArg<String>? voiceInstruction;

  final TfArg<String>? voiceSampleGcsUri;

  @internal
  Map<String, Object?> encode() => {
    'consent_audio_gcs_uri': ?consentAudioGcsUri?.toTfJson(),
    'name': ?name?.toTfJson(),
    'preview_text': ?previewText?.toTfJson(),
    'voice_instruction': ?voiceInstruction?.toTfJson(),
    'voice_sample_gcs_uri': ?voiceSampleGcsUri?.toTfJson(),
  };
}

/// Typed helper for the `audio_processing_config.synthesize_speech_configs` block of
/// `google_ces_app` (derived from provider schema).
@immutable
final class CesAppSynthesizeSpeechConfigs {
  const CesAppSynthesizeSpeechConfigs({
    this.instruction,
    required this.languageCode,
    this.model,
    this.speakingRate,
    this.voice,
  });

  final TfArg<String>? instruction;

  final TfArg<String> languageCode;

  final TfArg<String>? model;

  final TfArg<num>? speakingRate;

  final TfArg<String>? voice;

  @internal
  Map<String, Object?> encode() => {
    'instruction': ?instruction?.toTfJson(),
    'language_code': languageCode.toTfJson(),
    'model': ?model?.toTfJson(),
    'speaking_rate': ?speakingRate?.toTfJson(),
    'voice': ?voice?.toTfJson(),
  };
}

/// Typed helper for the `client_certificate_settings` block of
/// `google_ces_app` (derived from provider schema).
@immutable
final class CesAppClientCertificateSettings {
  const CesAppClientCertificateSettings({
    this.passphrase,
    required this.privateKey,
    required this.tlsCertificate,
  });

  final TfArg<String>? passphrase;

  final TfArg<String> privateKey;

  final TfArg<String> tlsCertificate;

  @internal
  Map<String, Object?> encode() => {
    'passphrase': ?passphrase?.toTfJson(),
    'private_key': privateKey.toTfJson(),
    'tls_certificate': tlsCertificate.toTfJson(),
  };
}

/// Typed helper for the `default_channel_profile` block of
/// `google_ces_app` (derived from provider schema).
@immutable
final class CesAppDefaultChannelProfile {
  const CesAppDefaultChannelProfile({
    this.channelType,
    this.disableBargeInControl,
    this.disableDtmf,
    this.profileId,
    this.personaProperty,
    this.webWidgetConfig,
    this.whatsappConfig,
  });

  final CesAppChannelType? channelType;

  final TfArg<bool>? disableBargeInControl;

  final TfArg<bool>? disableDtmf;

  final TfArg<String>? profileId;

  final CesAppPersonaProperty? personaProperty;

  final CesAppWebWidgetConfig? webWidgetConfig;

  final CesAppWhatsappConfig? whatsappConfig;

  @internal
  Map<String, Object?> encode() => {
    'channel_type': ?channelType?.toTfJson(),
    'disable_barge_in_control': ?disableBargeInControl?.toTfJson(),
    'disable_dtmf': ?disableDtmf?.toTfJson(),
    'profile_id': ?profileId?.toTfJson(),
    'persona_property': ?personaProperty?.encode(),
    'web_widget_config': ?webWidgetConfig?.encode(),
    'whatsapp_config': ?whatsappConfig?.encode(),
  };
}

/// `channel_type` — derived from the provider schema description.
extension type const CesAppChannelType._(TfArg<String> _)
    implements TfArg<String> {
  CesAppChannelType.variable(String name) : this._(TfArg.variable(name));
  CesAppChannelType.expression(String template)
    : this._(TfArg.expression(template));
  const CesAppChannelType.arg(TfArg<String> arg) : this._(arg);

  static const unknown = CesAppChannelType._(TfArgLiteral('UNKNOWN'));
  static const webUi = CesAppChannelType._(TfArgLiteral('WEB_UI'));
  static const api = CesAppChannelType._(TfArgLiteral('API'));
  static const twilio = CesAppChannelType._(TfArgLiteral('TWILIO'));
  static const googleTelephonyPlatform = CesAppChannelType._(
    TfArgLiteral('GOOGLE_TELEPHONY_PLATFORM'),
  );
  static const contactCenterAsAService = CesAppChannelType._(
    TfArgLiteral('CONTACT_CENTER_AS_A_SERVICE'),
  );
  static const contactCenterAsAServiceChat = CesAppChannelType._(
    TfArgLiteral('CONTACT_CENTER_AS_A_SERVICE_CHAT'),
  );
  static const five9 = CesAppChannelType._(TfArgLiteral('FIVE9'));
  static const contactCenterIntegration = CesAppChannelType._(
    TfArgLiteral('CONTACT_CENTER_INTEGRATION'),
  );
  static const whatsapp = CesAppChannelType._(TfArgLiteral('WHATSAPP'));
  static const instagram = CesAppChannelType._(TfArgLiteral('INSTAGRAM'));

  static const List<CesAppChannelType> values = [
    unknown,
    webUi,
    api,
    twilio,
    googleTelephonyPlatform,
    contactCenterAsAService,
    contactCenterAsAServiceChat,
    five9,
    contactCenterIntegration,
    whatsapp,
    instagram,
  ];
}

/// Typed helper for the `default_channel_profile.persona_property` block of
/// `google_ces_app` (derived from provider schema).
@immutable
final class CesAppPersonaProperty {
  const CesAppPersonaProperty({this.persona});

  final CesAppPersona? persona;

  @internal
  Map<String, Object?> encode() => {'persona': ?persona?.toTfJson()};
}

/// `persona` — derived from the provider schema description.
extension type const CesAppPersona._(TfArg<String> _) implements TfArg<String> {
  CesAppPersona.variable(String name) : this._(TfArg.variable(name));
  CesAppPersona.expression(String template)
    : this._(TfArg.expression(template));
  const CesAppPersona.arg(TfArg<String> arg) : this._(arg);

  static const unknown = CesAppPersona._(TfArgLiteral('UNKNOWN'));
  static const concise = CesAppPersona._(TfArgLiteral('CONCISE'));
  static const chatty = CesAppPersona._(TfArgLiteral('CHATTY'));

  static const List<CesAppPersona> values = [unknown, concise, chatty];
}

/// Typed helper for the `default_channel_profile.web_widget_config` block of
/// `google_ces_app` (derived from provider schema).
@immutable
final class CesAppWebWidgetConfig {
  const CesAppWebWidgetConfig({
    this.modality,
    this.theme,
    this.webWidgetTitle,
    this.securitySettings,
  });

  final CesAppModality? modality;

  final CesAppTheme? theme;

  final TfArg<String>? webWidgetTitle;

  final CesAppSecuritySettings? securitySettings;

  @internal
  Map<String, Object?> encode() => {
    'modality': ?modality?.toTfJson(),
    'theme': ?theme?.toTfJson(),
    'web_widget_title': ?webWidgetTitle?.toTfJson(),
    'security_settings': ?securitySettings?.encode(),
  };
}

/// `modality` — derived from the provider schema description.
extension type const CesAppModality._(TfArg<String> _)
    implements TfArg<String> {
  CesAppModality.variable(String name) : this._(TfArg.variable(name));
  CesAppModality.expression(String template)
    : this._(TfArg.expression(template));
  const CesAppModality.arg(TfArg<String> arg) : this._(arg);

  static const chatAndVoice = CesAppModality._(TfArgLiteral('CHAT_AND_VOICE'));
  static const voiceOnly = CesAppModality._(TfArgLiteral('VOICE_ONLY'));
  static const chatOnly = CesAppModality._(TfArgLiteral('CHAT_ONLY'));
  static const chatVoiceAndVideo = CesAppModality._(
    TfArgLiteral('CHAT_VOICE_AND_VIDEO'),
  );

  static const List<CesAppModality> values = [
    chatAndVoice,
    voiceOnly,
    chatOnly,
    chatVoiceAndVideo,
  ];
}

/// `theme` — derived from the provider schema description.
extension type const CesAppTheme._(TfArg<String> _) implements TfArg<String> {
  CesAppTheme.variable(String name) : this._(TfArg.variable(name));
  CesAppTheme.expression(String template) : this._(TfArg.expression(template));
  const CesAppTheme.arg(TfArg<String> arg) : this._(arg);

  static const light = CesAppTheme._(TfArgLiteral('LIGHT'));
  static const dark = CesAppTheme._(TfArgLiteral('DARK'));

  static const List<CesAppTheme> values = [light, dark];
}

/// Typed helper for the `default_channel_profile.web_widget_config.security_settings` block of
/// `google_ces_app` (derived from provider schema).
@immutable
final class CesAppSecuritySettings {
  const CesAppSecuritySettings({
    this.allowedOrigins,
    this.enableOriginCheck,
    this.enablePublicAccess,
    this.enableRecaptcha,
  });

  final TfArg<List<String>>? allowedOrigins;

  final TfArg<bool>? enableOriginCheck;

  final TfArg<bool>? enablePublicAccess;

  final TfArg<bool>? enableRecaptcha;

  @internal
  Map<String, Object?> encode() => {
    'allowed_origins': ?allowedOrigins?.toTfJson(),
    'enable_origin_check': ?enableOriginCheck?.toTfJson(),
    'enable_public_access': ?enablePublicAccess?.toTfJson(),
    'enable_recaptcha': ?enableRecaptcha?.toTfJson(),
  };
}

/// Typed helper for the `default_channel_profile.whatsapp_config` block of
/// `google_ces_app` (derived from provider schema).
@immutable
final class CesAppWhatsappConfig {
  const CesAppWhatsappConfig({
    this.phoneNumber,
    required this.phoneNumberId,
    required this.wabaId,
  });

  final TfArg<String>? phoneNumber;

  final TfArg<String> phoneNumberId;

  final TfArg<String> wabaId;

  @internal
  Map<String, Object?> encode() => {
    'phone_number': ?phoneNumber?.toTfJson(),
    'phone_number_id': phoneNumberId.toTfJson(),
    'waba_id': wabaId.toTfJson(),
  };
}

/// Typed helper for the `error_handling_settings` block of
/// `google_ces_app` (derived from provider schema).
@immutable
final class CesAppErrorHandlingSettings {
  const CesAppErrorHandlingSettings({
    this.errorHandlingStrategy,
    this.endSessionConfig,
    this.fallbackResponseConfig,
  });

  final CesAppErrorHandlingStrategy? errorHandlingStrategy;

  final CesAppEndSessionConfig? endSessionConfig;

  final CesAppFallbackResponseConfig? fallbackResponseConfig;

  @internal
  Map<String, Object?> encode() => {
    'error_handling_strategy': ?errorHandlingStrategy?.toTfJson(),
    'end_session_config': ?endSessionConfig?.encode(),
    'fallback_response_config': ?fallbackResponseConfig?.encode(),
  };
}

/// `error_handling_strategy` — derived from the provider schema description.
extension type const CesAppErrorHandlingStrategy._(TfArg<String> _)
    implements TfArg<String> {
  CesAppErrorHandlingStrategy.variable(String name)
    : this._(TfArg.variable(name));
  CesAppErrorHandlingStrategy.expression(String template)
    : this._(TfArg.expression(template));
  const CesAppErrorHandlingStrategy.arg(TfArg<String> arg) : this._(arg);

  static const none = CesAppErrorHandlingStrategy._(TfArgLiteral('NONE'));
  static const fallbackResponse = CesAppErrorHandlingStrategy._(
    TfArgLiteral('FALLBACK_RESPONSE'),
  );
  static const endSession = CesAppErrorHandlingStrategy._(
    TfArgLiteral('END_SESSION'),
  );

  static const List<CesAppErrorHandlingStrategy> values = [
    none,
    fallbackResponse,
    endSession,
  ];
}

/// Typed helper for the `error_handling_settings.end_session_config` block of
/// `google_ces_app` (derived from provider schema).
@immutable
final class CesAppEndSessionConfig {
  const CesAppEndSessionConfig({this.escalateSession});

  final TfArg<bool>? escalateSession;

  @internal
  Map<String, Object?> encode() => {
    'escalate_session': ?escalateSession?.toTfJson(),
  };
}

/// Typed helper for the `error_handling_settings.fallback_response_config` block of
/// `google_ces_app` (derived from provider schema).
@immutable
final class CesAppFallbackResponseConfig {
  const CesAppFallbackResponseConfig({
    this.customFallbackMessages,
    this.maxFallbackAttempts,
  });

  final TfArg<Map<String, String>>? customFallbackMessages;

  final TfArg<num>? maxFallbackAttempts;

  @internal
  Map<String, Object?> encode() => {
    'custom_fallback_messages': ?customFallbackMessages?.toTfJson(),
    'max_fallback_attempts': ?maxFallbackAttempts?.toTfJson(),
  };
}

/// Typed helper for the `evaluation_metrics_thresholds` block of
/// `google_ces_app` (derived from provider schema).
@immutable
final class CesAppEvaluationMetricsThresholds {
  const CesAppEvaluationMetricsThresholds({
    this.goldenHallucinationMetricBehavior,
    this.scenarioHallucinationMetricBehavior,
    this.goldenEvaluationMetricsThresholds,
  });

  final CesAppGoldenHallucinationMetricBehavior?
  goldenHallucinationMetricBehavior;

  final CesAppScenarioHallucinationMetricBehavior?
  scenarioHallucinationMetricBehavior;

  final CesAppGoldenEvaluationMetricsThresholds?
  goldenEvaluationMetricsThresholds;

  @internal
  Map<String, Object?> encode() => {
    'golden_hallucination_metric_behavior': ?goldenHallucinationMetricBehavior
        ?.toTfJson(),
    'scenario_hallucination_metric_behavior':
        ?scenarioHallucinationMetricBehavior?.toTfJson(),
    'golden_evaluation_metrics_thresholds': ?goldenEvaluationMetricsThresholds
        ?.encode(),
  };
}

/// `golden_hallucination_metric_behavior` — derived from the provider schema description.
extension type const CesAppGoldenHallucinationMetricBehavior._(TfArg<String> _)
    implements TfArg<String> {
  CesAppGoldenHallucinationMetricBehavior.variable(String name)
    : this._(TfArg.variable(name));
  CesAppGoldenHallucinationMetricBehavior.expression(String template)
    : this._(TfArg.expression(template));
  const CesAppGoldenHallucinationMetricBehavior.arg(TfArg<String> arg)
    : this._(arg);

  static const disabled = CesAppGoldenHallucinationMetricBehavior._(
    TfArgLiteral('DISABLED'),
  );
  static const enabled = CesAppGoldenHallucinationMetricBehavior._(
    TfArgLiteral('ENABLED'),
  );

  static const List<CesAppGoldenHallucinationMetricBehavior> values = [
    disabled,
    enabled,
  ];
}

/// `scenario_hallucination_metric_behavior` — derived from the provider schema description.
extension type const CesAppScenarioHallucinationMetricBehavior._(
  TfArg<String> _
)
    implements TfArg<String> {
  CesAppScenarioHallucinationMetricBehavior.variable(String name)
    : this._(TfArg.variable(name));
  CesAppScenarioHallucinationMetricBehavior.expression(String template)
    : this._(TfArg.expression(template));
  const CesAppScenarioHallucinationMetricBehavior.arg(TfArg<String> arg)
    : this._(arg);

  static const disabled = CesAppScenarioHallucinationMetricBehavior._(
    TfArgLiteral('DISABLED'),
  );
  static const enabled = CesAppScenarioHallucinationMetricBehavior._(
    TfArgLiteral('ENABLED'),
  );

  static const List<CesAppScenarioHallucinationMetricBehavior> values = [
    disabled,
    enabled,
  ];
}

/// Typed helper for the `evaluation_metrics_thresholds.golden_evaluation_metrics_thresholds` block of
/// `google_ces_app` (derived from provider schema).
@immutable
final class CesAppGoldenEvaluationMetricsThresholds {
  const CesAppGoldenEvaluationMetricsThresholds({
    this.expectationLevelMetricsThresholds,
    this.toolMatchingSettings,
    this.turnLevelMetricsThresholds,
  });

  final CesAppExpectationLevelMetricsThresholds?
  expectationLevelMetricsThresholds;

  final CesAppToolMatchingSettings? toolMatchingSettings;

  final CesAppTurnLevelMetricsThresholds? turnLevelMetricsThresholds;

  @internal
  Map<String, Object?> encode() => {
    'expectation_level_metrics_thresholds': ?expectationLevelMetricsThresholds
        ?.encode(),
    'tool_matching_settings': ?toolMatchingSettings?.encode(),
    'turn_level_metrics_thresholds': ?turnLevelMetricsThresholds?.encode(),
  };
}

/// Typed helper for the `evaluation_metrics_thresholds.golden_evaluation_metrics_thresholds.expectation_level_metrics_thresholds` block of
/// `google_ces_app` (derived from provider schema).
@immutable
final class CesAppExpectationLevelMetricsThresholds {
  const CesAppExpectationLevelMetricsThresholds({
    this.toolInvocationParameterCorrectnessThreshold,
  });

  final TfArg<num>? toolInvocationParameterCorrectnessThreshold;

  @internal
  Map<String, Object?> encode() => {
    'tool_invocation_parameter_correctness_threshold':
        ?toolInvocationParameterCorrectnessThreshold?.toTfJson(),
  };
}

/// Typed helper for the `evaluation_metrics_thresholds.golden_evaluation_metrics_thresholds.tool_matching_settings` block of
/// `google_ces_app` (derived from provider schema).
@immutable
final class CesAppToolMatchingSettings {
  const CesAppToolMatchingSettings({this.extraToolCallBehavior});

  final CesAppExtraToolCallBehavior? extraToolCallBehavior;

  @internal
  Map<String, Object?> encode() => {
    'extra_tool_call_behavior': ?extraToolCallBehavior?.toTfJson(),
  };
}

/// `extra_tool_call_behavior` — derived from the provider schema description.
extension type const CesAppExtraToolCallBehavior._(TfArg<String> _)
    implements TfArg<String> {
  CesAppExtraToolCallBehavior.variable(String name)
    : this._(TfArg.variable(name));
  CesAppExtraToolCallBehavior.expression(String template)
    : this._(TfArg.expression(template));
  const CesAppExtraToolCallBehavior.arg(TfArg<String> arg) : this._(arg);

  static const fail = CesAppExtraToolCallBehavior._(TfArgLiteral('FAIL'));
  static const allow = CesAppExtraToolCallBehavior._(TfArgLiteral('ALLOW'));

  static const List<CesAppExtraToolCallBehavior> values = [fail, allow];
}

/// Typed helper for the `evaluation_metrics_thresholds.golden_evaluation_metrics_thresholds.turn_level_metrics_thresholds` block of
/// `google_ces_app` (derived from provider schema).
@immutable
final class CesAppTurnLevelMetricsThresholds {
  const CesAppTurnLevelMetricsThresholds({
    this.overallToolInvocationCorrectnessThreshold,
    this.semanticSimilarityChannel,
    this.semanticSimilaritySuccessThreshold,
  });

  final TfArg<num>? overallToolInvocationCorrectnessThreshold;

  final CesAppSemanticSimilarityChannel? semanticSimilarityChannel;

  final TfArg<num>? semanticSimilaritySuccessThreshold;

  @internal
  Map<String, Object?> encode() => {
    'overall_tool_invocation_correctness_threshold':
        ?overallToolInvocationCorrectnessThreshold?.toTfJson(),
    'semantic_similarity_channel': ?semanticSimilarityChannel?.toTfJson(),
    'semantic_similarity_success_threshold': ?semanticSimilaritySuccessThreshold
        ?.toTfJson(),
  };
}

/// `semantic_similarity_channel` — derived from the provider schema description.
extension type const CesAppSemanticSimilarityChannel._(TfArg<String> _)
    implements TfArg<String> {
  CesAppSemanticSimilarityChannel.variable(String name)
    : this._(TfArg.variable(name));
  CesAppSemanticSimilarityChannel.expression(String template)
    : this._(TfArg.expression(template));
  const CesAppSemanticSimilarityChannel.arg(TfArg<String> arg) : this._(arg);

  static const text = CesAppSemanticSimilarityChannel._(TfArgLiteral('TEXT'));
  static const audio = CesAppSemanticSimilarityChannel._(TfArgLiteral('AUDIO'));

  static const List<CesAppSemanticSimilarityChannel> values = [text, audio];
}

/// Typed helper for the `language_settings` block of
/// `google_ces_app` (derived from provider schema).
@immutable
final class CesAppLanguageSettings {
  const CesAppLanguageSettings({
    this.defaultLanguageCode,
    this.enableMultilingualSupport,
    this.fallbackAction,
    this.supportedLanguageCodes,
  });

  final TfArg<String>? defaultLanguageCode;

  final TfArg<bool>? enableMultilingualSupport;

  final TfArg<String>? fallbackAction;

  final TfArg<List<String>>? supportedLanguageCodes;

  @internal
  Map<String, Object?> encode() => {
    'default_language_code': ?defaultLanguageCode?.toTfJson(),
    'enable_multilingual_support': ?enableMultilingualSupport?.toTfJson(),
    'fallback_action': ?fallbackAction?.toTfJson(),
    'supported_language_codes': ?supportedLanguageCodes?.toTfJson(),
  };
}

/// Typed helper for the `logging_settings` block of
/// `google_ces_app` (derived from provider schema).
@immutable
final class CesAppLoggingSettings {
  const CesAppLoggingSettings({
    this.requiredRecordingConsent,
    this.audioRecordingConfig,
    this.bigqueryExportSettings,
    this.cloudLoggingSettings,
    this.conversationLoggingSettings,
    this.metricAnalysisSettings,
    this.redactionConfig,
  });

  final TfArg<bool>? requiredRecordingConsent;

  final CesAppAudioRecordingConfig? audioRecordingConfig;

  final CesAppBigqueryExportSettings? bigqueryExportSettings;

  final CesAppCloudLoggingSettings? cloudLoggingSettings;

  final CesAppConversationLoggingSettings? conversationLoggingSettings;

  final CesAppMetricAnalysisSettings? metricAnalysisSettings;

  final CesAppRedactionConfig? redactionConfig;

  @internal
  Map<String, Object?> encode() => {
    'required_recording_consent': ?requiredRecordingConsent?.toTfJson(),
    'audio_recording_config': ?audioRecordingConfig?.encode(),
    'bigquery_export_settings': ?bigqueryExportSettings?.encode(),
    'cloud_logging_settings': ?cloudLoggingSettings?.encode(),
    'conversation_logging_settings': ?conversationLoggingSettings?.encode(),
    'metric_analysis_settings': ?metricAnalysisSettings?.encode(),
    'redaction_config': ?redactionConfig?.encode(),
  };
}

/// Typed helper for the `logging_settings.audio_recording_config` block of
/// `google_ces_app` (derived from provider schema).
@immutable
final class CesAppAudioRecordingConfig {
  const CesAppAudioRecordingConfig({this.gcsBucket, this.gcsPathPrefix});

  final RefTo<GoogleStorageBucket>? gcsBucket;

  final TfArg<String>? gcsPathPrefix;

  @internal
  Map<String, Object?> encode() => {
    'gcs_bucket': ?gcsBucket?.encodeAs('name').toTfJson(),
    'gcs_path_prefix': ?gcsPathPrefix?.toTfJson(),
  };
}

/// Typed helper for the `logging_settings.bigquery_export_settings` block of
/// `google_ces_app` (derived from provider schema).
@immutable
final class CesAppBigqueryExportSettings {
  const CesAppBigqueryExportSettings({
    this.dataset,
    this.enabled,
    this.project,
  });

  final TfArg<String>? dataset;

  final TfArg<bool>? enabled;

  final TfArg<String>? project;

  @internal
  Map<String, Object?> encode() => {
    'dataset': ?dataset?.toTfJson(),
    'enabled': ?enabled?.toTfJson(),
    'project': ?project?.toTfJson(),
  };
}

/// Typed helper for the `logging_settings.cloud_logging_settings` block of
/// `google_ces_app` (derived from provider schema).
@immutable
final class CesAppCloudLoggingSettings {
  const CesAppCloudLoggingSettings({this.enableCloudLogging});

  final TfArg<bool>? enableCloudLogging;

  @internal
  Map<String, Object?> encode() => {
    'enable_cloud_logging': ?enableCloudLogging?.toTfJson(),
  };
}

/// Typed helper for the `logging_settings.conversation_logging_settings` block of
/// `google_ces_app` (derived from provider schema).
@immutable
final class CesAppConversationLoggingSettings {
  const CesAppConversationLoggingSettings({
    this.disableConversationLogging,
    this.retentionWindow,
  });

  final TfArg<bool>? disableConversationLogging;

  final TfArg<String>? retentionWindow;

  @internal
  Map<String, Object?> encode() => {
    'disable_conversation_logging': ?disableConversationLogging?.toTfJson(),
    'retention_window': ?retentionWindow?.toTfJson(),
  };
}

/// Typed helper for the `logging_settings.metric_analysis_settings` block of
/// `google_ces_app` (derived from provider schema).
@immutable
final class CesAppMetricAnalysisSettings {
  const CesAppMetricAnalysisSettings({this.llmMetricsOptedOut});

  final TfArg<bool>? llmMetricsOptedOut;

  @internal
  Map<String, Object?> encode() => {
    'llm_metrics_opted_out': ?llmMetricsOptedOut?.toTfJson(),
  };
}

/// Typed helper for the `logging_settings.redaction_config` block of
/// `google_ces_app` (derived from provider schema).
@immutable
final class CesAppRedactionConfig {
  const CesAppRedactionConfig({
    this.deidentifyTemplate,
    this.enableRedaction,
    this.inspectTemplate,
  });

  final TfArg<String>? deidentifyTemplate;

  final TfArg<bool>? enableRedaction;

  final TfArg<String>? inspectTemplate;

  @internal
  Map<String, Object?> encode() => {
    'deidentify_template': ?deidentifyTemplate?.toTfJson(),
    'enable_redaction': ?enableRedaction?.toTfJson(),
    'inspect_template': ?inspectTemplate?.toTfJson(),
  };
}

/// Typed helper for the `model_settings` block of
/// `google_ces_app` (derived from provider schema).
@immutable
final class CesAppModelSettings {
  const CesAppModelSettings({this.model, this.temperature, this.thinkingLevel});

  final TfArg<String>? model;

  final TfArg<num>? temperature;

  final CesAppThinkingLevel? thinkingLevel;

  @internal
  Map<String, Object?> encode() => {
    'model': ?model?.toTfJson(),
    'temperature': ?temperature?.toTfJson(),
    'thinking_level': ?thinkingLevel?.toTfJson(),
  };
}

/// `thinking_level` — derived from the provider schema description.
extension type const CesAppThinkingLevel._(TfArg<String> _)
    implements TfArg<String> {
  CesAppThinkingLevel.variable(String name) : this._(TfArg.variable(name));
  CesAppThinkingLevel.expression(String template)
    : this._(TfArg.expression(template));
  const CesAppThinkingLevel.arg(TfArg<String> arg) : this._(arg);

  static const defaultCase = CesAppThinkingLevel._(TfArgLiteral('DEFAULT'));
  static const low = CesAppThinkingLevel._(TfArgLiteral('LOW'));
  static const medium = CesAppThinkingLevel._(TfArgLiteral('MEDIUM'));
  static const high = CesAppThinkingLevel._(TfArgLiteral('HIGH'));

  static const List<CesAppThinkingLevel> values = [
    defaultCase,
    low,
    medium,
    high,
  ];
}

/// Typed helper for the `time_zone_settings` block of
/// `google_ces_app` (derived from provider schema).
@immutable
final class CesAppTimeZoneSettings {
  const CesAppTimeZoneSettings({this.timeZone});

  final TfArg<String>? timeZone;

  @internal
  Map<String, Object?> encode() => {'time_zone': ?timeZone?.toTfJson()};
}

/// Typed helper for the `variable_declarations` block of
/// `google_ces_app` (derived from provider schema).
@immutable
final class CesAppVariableDeclarations {
  const CesAppVariableDeclarations({
    required this.description,
    required this.name,
    required this.schema,
  });

  final TfArg<String> description;

  final TfArg<String> name;

  final CesAppSchema schema;

  @internal
  Map<String, Object?> encode() => {
    'description': description.toTfJson(),
    'name': name.toTfJson(),
    'schema': schema.encode(),
  };
}

/// Typed helper for the `variable_declarations.schema` block of
/// `google_ces_app` (derived from provider schema).
@immutable
final class CesAppSchema {
  const CesAppSchema({
    this.additionalProperties,
    this.anyOf,
    this.defaultCase,
    this.defs,
    this.description,
    this.enumCase,
    this.items,
    this.nullable,
    this.prefixItems,
    this.properties,
    this.ref,
    this.required,
    this.title,
    required this.type,
    this.uniqueItems,
  });

  final TfArg<String>? additionalProperties;

  final TfArg<String>? anyOf;

  final TfArg<String>? defaultCase;

  final TfArg<String>? defs;

  final TfArg<String>? description;

  final TfArg<List<String>>? enumCase;

  final TfArg<String>? items;

  final TfArg<bool>? nullable;

  final TfArg<String>? prefixItems;

  final TfArg<String>? properties;

  final TfArg<String>? ref;

  final TfArg<List<String>>? required;

  final TfArg<String>? title;

  final CesAppType type;

  final TfArg<bool>? uniqueItems;

  @internal
  Map<String, Object?> encode() => {
    'additional_properties': ?additionalProperties?.toTfJson(),
    'any_of': ?anyOf?.toTfJson(),
    'default': ?defaultCase?.toTfJson(),
    'defs': ?defs?.toTfJson(),
    'description': ?description?.toTfJson(),
    'enum': ?enumCase?.toTfJson(),
    'items': ?items?.toTfJson(),
    'nullable': ?nullable?.toTfJson(),
    'prefix_items': ?prefixItems?.toTfJson(),
    'properties': ?properties?.toTfJson(),
    'ref': ?ref?.toTfJson(),
    'required': ?required?.toTfJson(),
    'title': ?title?.toTfJson(),
    'type': type.toTfJson(),
    'unique_items': ?uniqueItems?.toTfJson(),
  };
}

/// `type` — derived from the provider schema description.
extension type const CesAppType._(TfArg<String> _) implements TfArg<String> {
  CesAppType.variable(String name) : this._(TfArg.variable(name));
  CesAppType.expression(String template) : this._(TfArg.expression(template));
  const CesAppType.arg(TfArg<String> arg) : this._(arg);

  static const string = CesAppType._(TfArgLiteral('STRING'));
  static const integer = CesAppType._(TfArgLiteral('INTEGER'));
  static const number = CesAppType._(TfArgLiteral('NUMBER'));
  static const boolean = CesAppType._(TfArgLiteral('BOOLEAN'));
  static const object = CesAppType._(TfArgLiteral('OBJECT'));
  static const array = CesAppType._(TfArgLiteral('ARRAY'));

  static const List<CesAppType> values = [
    string,
    integer,
    number,
    boolean,
    object,
    array,
  ];
}

/// Typed helper for the `vpc_sc_settings` block of
/// `google_ces_app` (derived from provider schema).
@immutable
final class CesAppVpcScSettings {
  const CesAppVpcScSettings({this.allowedOrigins});

  final TfArg<List<String>>? allowedOrigins;

  @internal
  Map<String, Object?> encode() => {
    'allowed_origins': ?allowedOrigins?.toTfJson(),
  };
}

/// Factory wrapper for `google_ces_app`.
///
/// Customer Engagement Suite App
///
/// Customer Engagement Suite **app** — parent container for agents,
/// tools, guardrails, and versions.
///
/// **Cost:** gcp-cost: Customer Engagement Suite `383B-7930-9BC4` Chat
/// sessions for CX Agent Studio `40A1-7B02-5EF6` **$0.50/count** (Voice
/// sessions `AC3D-5A20-CF66` **$0.50/count**; Voice overages
/// `9B47-D9B2-C9CB`). billing-behavior: the app is design-time config —
/// session SKUs fire only on CX Agent Studio chat/voice sessions. This
/// factory never creates `google_ces_deployment` and never sends
/// sessions. Enable `ces.googleapis.com` with a [GoogleProjectService]
/// before apply.
///
/// When pairing with [GoogleCesAppRootAgentAssociation], give
/// it a `lifecycle` that ignores changes to `root_agent`, so
/// Terraform does not fight the association over `root_agent`.
///
/// Example:
/// ```dart
/// GoogleCesApp(
///   'app',
///   location: TfArg.literal('us'),
///   appId: TfArg.literal('terradart-ces'),
///   displayName: TfArg.literal('terradart-ces'),
///   lifecycle: const .new(ignoreChanges: .of(['root_agent'])),
/// );
/// ```
final class GoogleCesApp extends Resource {
  GoogleCesApp(
    super.localName, {
    required TfArg<String> location,
    required TfArg<String> appId,
    required TfArg<String> displayName,
    TfArg<String>? description,
    CesAppLanguageSettings? languageSettings,
    CesAppTimeZoneSettings? timeZoneSettings,
    CesAppModelSettings? modelSettings,
    TfArg<String>? globalInstruction,
    TfArg<List<RefTo<GoogleCesGuardrail>>>? guardrails,
    TfArg<String>? rootAgent,
    TfArg<bool>? pinned,
    TfArg<Map<String, String>>? metadata,
    CesAppToolExecutionMode? toolExecutionMode,
    CesAppAudioProcessingConfig? audioProcessingConfig,
    CesAppLoggingSettings? loggingSettings,
    CesAppClientCertificateSettings? clientCertificateSettings,
    CesAppDefaultChannelProfile? defaultChannelProfile,
    CesAppEvaluationMetricsThresholds? evaluationMetricsThresholds,
    List<CesAppVariableDeclarations>? variableDeclarations,
    TfArg<String>? deletionPolicy,
    TfArg<String>? project,
    TfArg<bool>? locked,
    CesAppErrorHandlingSettings? errorHandlingSettings,
    CesAppVpcScSettings? vpcScSettings,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'location': location,
           'app_id': appId,
           'display_name': displayName,
           'description': ?description,
           if (languageSettings != null)
             'language_settings': TfArg.literal(languageSettings.encode()),
           if (timeZoneSettings != null)
             'time_zone_settings': TfArg.literal(timeZoneSettings.encode()),
           if (modelSettings != null)
             'model_settings': TfArg.literal(modelSettings.encode()),
           'global_instruction': ?globalInstruction,
           'guardrails': ?guardrails?.encodeAs('id'),
           'root_agent': ?rootAgent,
           'pinned': ?pinned,
           'metadata': ?metadata,
           'tool_execution_mode': ?toolExecutionMode,
           if (audioProcessingConfig != null)
             'audio_processing_config': TfArg.literal(
               audioProcessingConfig.encode(),
             ),
           if (loggingSettings != null)
             'logging_settings': TfArg.literal(loggingSettings.encode()),
           if (clientCertificateSettings != null)
             'client_certificate_settings': TfArg.literal(
               clientCertificateSettings.encode(),
             ),
           if (defaultChannelProfile != null)
             'default_channel_profile': TfArg.literal(
               defaultChannelProfile.encode(),
             ),
           if (evaluationMetricsThresholds != null)
             'evaluation_metrics_thresholds': TfArg.literal(
               evaluationMetricsThresholds.encode(),
             ),
           if (variableDeclarations != null)
             'variable_declarations': TfArg.literal([
               for (final e in variableDeclarations) e.encode(),
             ]),
           'deletion_policy': ?deletionPolicy,
           'project': ?project,
           'locked': ?locked,
           if (errorHandlingSettings != null)
             'error_handling_settings': TfArg.literal(
               errorHandlingSettings.encode(),
             ),
           if (vpcScSettings != null)
             'vpc_sc_settings': TfArg.literal(vpcScSettings.encode()),
         },
       );

  static const String tfType = 'google_ces_app';

  @override
  Set<String> get sensitiveFields => _googleCesAppSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleCesApp>`.
  RefTo<GoogleCesApp> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `create_time` attribute.
  TfRef<String> get createTime => TfRef.attribute<String>(this, 'create_time');

  /// Reference to `deployment_count` attribute.
  TfRef<num> get deploymentCount =>
      TfRef.attribute<num>(this, 'deployment_count');

  /// Reference to `etag` attribute.
  TfRef<String> get etag => TfRef.attribute<String>(this, 'etag');

  /// Reference to `update_time` attribute.
  TfRef<String> get updateTime => TfRef.attribute<String>(this, 'update_time');

  /// Reference to `app_id` attribute.
  TfRef<String> get appId => TfRef.attribute<String>(this, 'app_id');

  /// Reference to `deletion_policy` attribute.
  TfRef<String> get deletionPolicy =>
      TfRef.attribute<String>(this, 'deletion_policy');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `display_name` attribute.
  TfRef<String> get displayName =>
      TfRef.attribute<String>(this, 'display_name');

  /// Reference to `global_instruction` attribute.
  TfRef<String> get globalInstruction =>
      TfRef.attribute<String>(this, 'global_instruction');

  /// Reference to `guardrails` attribute.
  TfRef<List<String>> get guardrails =>
      TfRef.attribute<List<String>>(this, 'guardrails');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `locked` attribute.
  TfRef<bool> get locked => TfRef.attribute<bool>(this, 'locked');

  /// Reference to `metadata` attribute.
  TfRef<Map<String, String>> get metadata =>
      TfRef.attribute<Map<String, String>>(this, 'metadata');

  /// Reference to `pinned` attribute.
  TfRef<bool> get pinned => TfRef.attribute<bool>(this, 'pinned');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');

  /// Reference to `root_agent` attribute.
  TfRef<String> get rootAgent => TfRef.attribute<String>(this, 'root_agent');

  /// Reference to `tool_execution_mode` attribute.
  TfRef<String> get toolExecutionMode =>
      TfRef.attribute<String>(this, 'tool_execution_mode');
}
