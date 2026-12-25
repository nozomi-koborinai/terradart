// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../dialogflow/google_dialogflow_cx_intent.dart'
    show GoogleDialogflowCxIntent;
import '../dialogflow/google_dialogflow_cx_webhook.dart'
    show GoogleDialogflowCxWebhook;
import '../discovery_engine/google_discovery_engine_data_store.dart'
    show GoogleDiscoveryEngineDataStore;

/// Sensitive field paths for `google_dialogflow_cx_page`.
const Set<String> _googleDialogflowCxPageSensitive = <String>{};

/// Typed helper for the `advanced_settings` block of
/// `google_dialogflow_cx_page` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class DialogflowCxPageAdvancedSettings {
  const DialogflowCxPageAdvancedSettings({this.dtmfSettings});

  final DialogflowCxPageDtmfSettings? dtmfSettings;

  @internal
  Map<String, Object?> encode() => {'dtmf_settings': ?dtmfSettings?.encode()};
}

/// Typed helper for the `advanced_settings.dtmf_settings` block of
/// `google_dialogflow_cx_page` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class DialogflowCxPageDtmfSettings {
  const DialogflowCxPageDtmfSettings({
    this.enabled,
    this.finishDigit,
    this.maxDigits,
  });

  final TfArg<bool>? enabled;

  final TfArg<String>? finishDigit;

  final TfArg<num>? maxDigits;

  @internal
  Map<String, Object?> encode() => {
    'enabled': ?enabled?.toTfJson(),
    'finish_digit': ?finishDigit?.toTfJson(),
    'max_digits': ?maxDigits?.toTfJson(),
  };
}

/// Typed helper for the `entry_fulfillment` block of
/// `google_dialogflow_cx_page` (derived from provider schema).
@immutable
final class DialogflowCxPageEntryFulfillment {
  const DialogflowCxPageEntryFulfillment({
    this.returnPartialResponses,
    this.tag,
    this.webhook,
    this.conditionalCases,
    this.messages,
    this.setParameterActions,
  });

  final TfArg<bool>? returnPartialResponses;

  final TfArg<String>? tag;

  final RefTo<GoogleDialogflowCxWebhook>? webhook;

  final List<DialogflowCxPageConditionalCases>? conditionalCases;

  final List<DialogflowCxPageMessages>? messages;

  final List<DialogflowCxPageSetParameterActions>? setParameterActions;

  @internal
  Map<String, Object?> encode() => {
    'return_partial_responses': ?returnPartialResponses?.toTfJson(),
    'tag': ?tag?.toTfJson(),
    'webhook': ?webhook?.encodeAs('id').toTfJson(),
    if (conditionalCases != null)
      'conditional_cases': [for (final e in conditionalCases!) e.encode()],
    if (messages != null) 'messages': [for (final e in messages!) e.encode()],
    if (setParameterActions != null)
      'set_parameter_actions': [
        for (final e in setParameterActions!) e.encode(),
      ],
  };
}

/// Typed helper for the `entry_fulfillment.conditional_cases` block of
/// `google_dialogflow_cx_page` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class DialogflowCxPageConditionalCases {
  const DialogflowCxPageConditionalCases({this.cases});

  final TfArg<String>? cases;

  @internal
  Map<String, Object?> encode() => {'cases': ?cases?.toTfJson()};
}

/// Typed helper for the `entry_fulfillment.messages` block of
/// `google_dialogflow_cx_page` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class DialogflowCxPageMessages {
  const DialogflowCxPageMessages({
    this.channel,
    this.payload,
    this.conversationSuccess,
    this.liveAgentHandoff,
    this.outputAudioText,
    this.playAudio,
    this.telephonyTransferCall,
    this.text,
  });

  final TfArg<String>? channel;

  final TfArg<String>? payload;

  final DialogflowCxPageConversationSuccess? conversationSuccess;

  final DialogflowCxPageLiveAgentHandoff? liveAgentHandoff;

  final DialogflowCxPageOutputAudioText? outputAudioText;

  final DialogflowCxPagePlayAudio? playAudio;

  final DialogflowCxPageTelephonyTransferCall? telephonyTransferCall;

  final DialogflowCxPageText? text;

  @internal
  Map<String, Object?> encode() => {
    'channel': ?channel?.toTfJson(),
    'payload': ?payload?.toTfJson(),
    'conversation_success': ?conversationSuccess?.encode(),
    'live_agent_handoff': ?liveAgentHandoff?.encode(),
    'output_audio_text': ?outputAudioText?.encode(),
    'play_audio': ?playAudio?.encode(),
    'telephony_transfer_call': ?telephonyTransferCall?.encode(),
    'text': ?text?.encode(),
  };
}

/// Typed helper for the `entry_fulfillment.messages.conversation_success` block of
/// `google_dialogflow_cx_page` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class DialogflowCxPageConversationSuccess {
  const DialogflowCxPageConversationSuccess({this.metadata});

  final TfArg<String>? metadata;

  @internal
  Map<String, Object?> encode() => {'metadata': ?metadata?.toTfJson()};
}

/// Typed helper for the `entry_fulfillment.messages.live_agent_handoff` block of
/// `google_dialogflow_cx_page` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class DialogflowCxPageLiveAgentHandoff {
  const DialogflowCxPageLiveAgentHandoff({this.metadata});

  final TfArg<String>? metadata;

  @internal
  Map<String, Object?> encode() => {'metadata': ?metadata?.toTfJson()};
}

/// Typed helper for the `entry_fulfillment.messages.output_audio_text` block of
/// `google_dialogflow_cx_page` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class DialogflowCxPageOutputAudioText {
  const DialogflowCxPageOutputAudioText({this.ssml, this.text});

  final TfArg<String>? ssml;

  final TfArg<String>? text;

  @internal
  Map<String, Object?> encode() => {
    'ssml': ?ssml?.toTfJson(),
    'text': ?text?.toTfJson(),
  };
}

/// Typed helper for the `entry_fulfillment.messages.play_audio` block of
/// `google_dialogflow_cx_page` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class DialogflowCxPagePlayAudio {
  const DialogflowCxPagePlayAudio({required this.audioUri});

  final TfArg<String> audioUri;

  @internal
  Map<String, Object?> encode() => {'audio_uri': audioUri.toTfJson()};
}

/// Typed helper for the `entry_fulfillment.messages.telephony_transfer_call` block of
/// `google_dialogflow_cx_page` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class DialogflowCxPageTelephonyTransferCall {
  const DialogflowCxPageTelephonyTransferCall({required this.phoneNumber});

  final TfArg<String> phoneNumber;

  @internal
  Map<String, Object?> encode() => {'phone_number': phoneNumber.toTfJson()};
}

/// Typed helper for the `entry_fulfillment.messages.text` block of
/// `google_dialogflow_cx_page` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class DialogflowCxPageText {
  const DialogflowCxPageText({this.text});

  final TfArg<List<String>>? text;

  @internal
  Map<String, Object?> encode() => {'text': ?text?.toTfJson()};
}

/// Typed helper for the `entry_fulfillment.set_parameter_actions` block of
/// `google_dialogflow_cx_page` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class DialogflowCxPageSetParameterActions {
  const DialogflowCxPageSetParameterActions({this.parameter, this.value});

  final TfArg<String>? parameter;

  final TfArg<String>? value;

  @internal
  Map<String, Object?> encode() => {
    'parameter': ?parameter?.toTfJson(),
    'value': ?value?.toTfJson(),
  };
}

/// Typed helper for the `event_handlers` block of
/// `google_dialogflow_cx_page` (derived from provider schema).
@immutable
final class DialogflowCxPageEventHandlers {
  const DialogflowCxPageEventHandlers({
    this.event,
    this.targetFlow,
    this.targetPage,
    this.triggerFulfillment,
  });

  final TfArg<String>? event;

  final TfArg<String>? targetFlow;

  final RefTo<GoogleDialogflowCxPage>? targetPage;

  final DialogflowCxPageEventHandlersTriggerFulfillment? triggerFulfillment;

  @internal
  Map<String, Object?> encode() => {
    'event': ?event?.toTfJson(),
    'target_flow': ?targetFlow?.toTfJson(),
    'target_page': ?targetPage?.encodeAs('id').toTfJson(),
    'trigger_fulfillment': ?triggerFulfillment?.encode(),
  };
}

/// Typed helper for the `event_handlers.trigger_fulfillment` block of
/// `google_dialogflow_cx_page` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class DialogflowCxPageEventHandlersTriggerFulfillment {
  const DialogflowCxPageEventHandlersTriggerFulfillment({
    this.returnPartialResponses,
    this.tag,
    this.webhook,
    this.conditionalCases,
    this.messages,
    this.setParameterActions,
  });

  final TfArg<bool>? returnPartialResponses;

  final TfArg<String>? tag;

  final RefTo<GoogleDialogflowCxWebhook>? webhook;

  final List<DialogflowCxPageConditionalCases>? conditionalCases;

  final List<DialogflowCxPageMessages>? messages;

  final List<DialogflowCxPageSetParameterActions>? setParameterActions;

  @internal
  Map<String, Object?> encode() => {
    'return_partial_responses': ?returnPartialResponses?.toTfJson(),
    'tag': ?tag?.toTfJson(),
    'webhook': ?webhook?.encodeAs('id').toTfJson(),
    if (conditionalCases != null)
      'conditional_cases': [for (final e in conditionalCases!) e.encode()],
    if (messages != null) 'messages': [for (final e in messages!) e.encode()],
    if (setParameterActions != null)
      'set_parameter_actions': [
        for (final e in setParameterActions!) e.encode(),
      ],
  };
}

/// Typed helper for the `form` block of
/// `google_dialogflow_cx_page` (derived from provider schema).
@immutable
final class DialogflowCxPageForm {
  const DialogflowCxPageForm({this.parameters});

  final List<DialogflowCxPageParameters>? parameters;

  @internal
  Map<String, Object?> encode() => {
    if (parameters != null)
      'parameters': [for (final e in parameters!) e.encode()],
  };
}

/// Typed helper for the `form.parameters` block of
/// `google_dialogflow_cx_page` (derived from provider schema).
@immutable
final class DialogflowCxPageParameters {
  const DialogflowCxPageParameters({
    this.defaultValue,
    this.displayName,
    this.entityType,
    this.isList,
    this.redact,
    this.required,
    this.advancedSettings,
    this.fillBehavior,
  });

  final TfArg<String>? defaultValue;

  final TfArg<String>? displayName;

  final TfArg<String>? entityType;

  final TfArg<bool>? isList;

  final TfArg<bool>? redact;

  final TfArg<bool>? required;

  final DialogflowCxPageAdvancedSettings? advancedSettings;

  final DialogflowCxPageFillBehavior? fillBehavior;

  @internal
  Map<String, Object?> encode() => {
    'default_value': ?defaultValue?.toTfJson(),
    'display_name': ?displayName?.toTfJson(),
    'entity_type': ?entityType?.toTfJson(),
    'is_list': ?isList?.toTfJson(),
    'redact': ?redact?.toTfJson(),
    'required': ?required?.toTfJson(),
    'advanced_settings': ?advancedSettings?.encode(),
    'fill_behavior': ?fillBehavior?.encode(),
  };
}

/// Typed helper for the `form.parameters.fill_behavior` block of
/// `google_dialogflow_cx_page` (derived from provider schema).
@immutable
final class DialogflowCxPageFillBehavior {
  const DialogflowCxPageFillBehavior({
    this.initialPromptFulfillment,
    this.repromptEventHandlers,
  });

  final DialogflowCxPageInitialPromptFulfillment? initialPromptFulfillment;

  final List<DialogflowCxPageRepromptEventHandlers>? repromptEventHandlers;

  @internal
  Map<String, Object?> encode() => {
    'initial_prompt_fulfillment': ?initialPromptFulfillment?.encode(),
    if (repromptEventHandlers != null)
      'reprompt_event_handlers': [
        for (final e in repromptEventHandlers!) e.encode(),
      ],
  };
}

/// Typed helper for the `form.parameters.fill_behavior.initial_prompt_fulfillment` block of
/// `google_dialogflow_cx_page` (derived from provider schema).
@immutable
final class DialogflowCxPageInitialPromptFulfillment {
  const DialogflowCxPageInitialPromptFulfillment({
    this.returnPartialResponses,
    this.tag,
    this.webhook,
    this.conditionalCases,
    this.messages,
    this.setParameterActions,
  });

  final TfArg<bool>? returnPartialResponses;

  final TfArg<String>? tag;

  final RefTo<GoogleDialogflowCxWebhook>? webhook;

  final List<DialogflowCxPageConditionalCases>? conditionalCases;

  final List<DialogflowCxPageMessages>? messages;

  final List<DialogflowCxPageSetParameterActions>? setParameterActions;

  @internal
  Map<String, Object?> encode() => {
    'return_partial_responses': ?returnPartialResponses?.toTfJson(),
    'tag': ?tag?.toTfJson(),
    'webhook': ?webhook?.encodeAs('id').toTfJson(),
    if (conditionalCases != null)
      'conditional_cases': [for (final e in conditionalCases!) e.encode()],
    if (messages != null) 'messages': [for (final e in messages!) e.encode()],
    if (setParameterActions != null)
      'set_parameter_actions': [
        for (final e in setParameterActions!) e.encode(),
      ],
  };
}

/// Typed helper for the `form.parameters.fill_behavior.reprompt_event_handlers` block of
/// `google_dialogflow_cx_page` (derived from provider schema).
@immutable
final class DialogflowCxPageRepromptEventHandlers {
  const DialogflowCxPageRepromptEventHandlers({
    this.event,
    this.targetFlow,
    this.targetPage,
    this.triggerFulfillment,
  });

  final TfArg<String>? event;

  final TfArg<String>? targetFlow;

  final RefTo<GoogleDialogflowCxPage>? targetPage;

  final DialogflowCxPageEventHandlersTriggerFulfillment? triggerFulfillment;

  @internal
  Map<String, Object?> encode() => {
    'event': ?event?.toTfJson(),
    'target_flow': ?targetFlow?.toTfJson(),
    'target_page': ?targetPage?.encodeAs('id').toTfJson(),
    'trigger_fulfillment': ?triggerFulfillment?.encode(),
  };
}

/// Typed helper for the `knowledge_connector_settings` block of
/// `google_dialogflow_cx_page` (derived from provider schema).
@immutable
final class DialogflowCxPageKnowledgeConnectorSettings {
  const DialogflowCxPageKnowledgeConnectorSettings({
    this.enabled,
    this.targetFlow,
    this.targetPage,
    this.dataStoreConnections,
    this.triggerFulfillment,
  });

  final TfArg<bool>? enabled;

  final TfArg<String>? targetFlow;

  final RefTo<GoogleDialogflowCxPage>? targetPage;

  final List<DialogflowCxPageDataStoreConnections>? dataStoreConnections;

  final DialogflowCxPageKnowledgeConnectorSettingsTriggerFulfillment?
  triggerFulfillment;

  @internal
  Map<String, Object?> encode() => {
    'enabled': ?enabled?.toTfJson(),
    'target_flow': ?targetFlow?.toTfJson(),
    'target_page': ?targetPage?.encodeAs('id').toTfJson(),
    if (dataStoreConnections != null)
      'data_store_connections': [
        for (final e in dataStoreConnections!) e.encode(),
      ],
    'trigger_fulfillment': ?triggerFulfillment?.encode(),
  };
}

/// Typed helper for the `knowledge_connector_settings.data_store_connections` block of
/// `google_dialogflow_cx_page` (derived from provider schema).
@immutable
final class DialogflowCxPageDataStoreConnections {
  const DialogflowCxPageDataStoreConnections({
    this.dataStore,
    this.dataStoreType,
    this.documentProcessingMode,
  });

  final RefTo<GoogleDiscoveryEngineDataStore>? dataStore;

  final DialogflowCxPageDataStoreType? dataStoreType;

  final DialogflowCxPageDocumentProcessingMode? documentProcessingMode;

  @internal
  Map<String, Object?> encode() => {
    'data_store': ?dataStore?.encodeAs('id').toTfJson(),
    'data_store_type': ?dataStoreType?.toTfJson(),
    'document_processing_mode': ?documentProcessingMode?.toTfJson(),
  };
}

/// `data_store_type` — derived from the provider schema description.
extension type const DialogflowCxPageDataStoreType._(TfArg<String> _)
    implements TfArg<String> {
  DialogflowCxPageDataStoreType.variable(String name)
    : this._(TfArg.variable(name));
  DialogflowCxPageDataStoreType.expression(String template)
    : this._(TfArg.expression(template));
  const DialogflowCxPageDataStoreType.arg(TfArg<String> arg) : this._(arg);

  static const publicWeb = DialogflowCxPageDataStoreType._(
    TfArgLiteral('PUBLIC_WEB'),
  );
  static const unstructured = DialogflowCxPageDataStoreType._(
    TfArgLiteral('UNSTRUCTURED'),
  );
  static const structured = DialogflowCxPageDataStoreType._(
    TfArgLiteral('STRUCTURED'),
  );

  static const List<DialogflowCxPageDataStoreType> values = [
    publicWeb,
    unstructured,
    structured,
  ];
}

/// `document_processing_mode` — derived from the provider schema description.
extension type const DialogflowCxPageDocumentProcessingMode._(TfArg<String> _)
    implements TfArg<String> {
  DialogflowCxPageDocumentProcessingMode.variable(String name)
    : this._(TfArg.variable(name));
  DialogflowCxPageDocumentProcessingMode.expression(String template)
    : this._(TfArg.expression(template));
  const DialogflowCxPageDocumentProcessingMode.arg(TfArg<String> arg)
    : this._(arg);

  static const documents = DialogflowCxPageDocumentProcessingMode._(
    TfArgLiteral('DOCUMENTS'),
  );
  static const chunks = DialogflowCxPageDocumentProcessingMode._(
    TfArgLiteral('CHUNKS'),
  );

  static const List<DialogflowCxPageDocumentProcessingMode> values = [
    documents,
    chunks,
  ];
}

/// Typed helper for the `knowledge_connector_settings.trigger_fulfillment` block of
/// `google_dialogflow_cx_page` (derived from provider schema).
@immutable
final class DialogflowCxPageKnowledgeConnectorSettingsTriggerFulfillment {
  const DialogflowCxPageKnowledgeConnectorSettingsTriggerFulfillment({
    this.enableGenerativeFallback,
    this.returnPartialResponses,
    this.tag,
    this.webhook,
    this.advancedSettings,
    this.conditionalCases,
    this.messages,
    this.setParameterActions,
  });

  final TfArg<bool>? enableGenerativeFallback;

  final TfArg<bool>? returnPartialResponses;

  final TfArg<String>? tag;

  final RefTo<GoogleDialogflowCxWebhook>? webhook;

  final DialogflowCxPageTriggerFulfillmentAdvancedSettings? advancedSettings;

  final List<DialogflowCxPageConditionalCases>? conditionalCases;

  final List<DialogflowCxPageTriggerFulfillmentMessages>? messages;

  final List<DialogflowCxPageSetParameterActions>? setParameterActions;

  @internal
  Map<String, Object?> encode() => {
    'enable_generative_fallback': ?enableGenerativeFallback?.toTfJson(),
    'return_partial_responses': ?returnPartialResponses?.toTfJson(),
    'tag': ?tag?.toTfJson(),
    'webhook': ?webhook?.encodeAs('id').toTfJson(),
    'advanced_settings': ?advancedSettings?.encode(),
    if (conditionalCases != null)
      'conditional_cases': [for (final e in conditionalCases!) e.encode()],
    if (messages != null) 'messages': [for (final e in messages!) e.encode()],
    if (setParameterActions != null)
      'set_parameter_actions': [
        for (final e in setParameterActions!) e.encode(),
      ],
  };
}

/// Typed helper for the `knowledge_connector_settings.trigger_fulfillment.advanced_settings` block of
/// `google_dialogflow_cx_page` (derived from provider schema).
@immutable
final class DialogflowCxPageTriggerFulfillmentAdvancedSettings {
  const DialogflowCxPageTriggerFulfillmentAdvancedSettings({
    this.dtmfSettings,
    this.loggingSettings,
    this.speechSettings,
  });

  final DialogflowCxPageAdvancedSettingsDtmfSettings? dtmfSettings;

  final DialogflowCxPageLoggingSettings? loggingSettings;

  final DialogflowCxPageSpeechSettings? speechSettings;

  @internal
  Map<String, Object?> encode() => {
    'dtmf_settings': ?dtmfSettings?.encode(),
    'logging_settings': ?loggingSettings?.encode(),
    'speech_settings': ?speechSettings?.encode(),
  };
}

/// Typed helper for the `knowledge_connector_settings.trigger_fulfillment.advanced_settings.dtmf_settings` block of
/// `google_dialogflow_cx_page` (derived from provider schema).
@immutable
final class DialogflowCxPageAdvancedSettingsDtmfSettings {
  const DialogflowCxPageAdvancedSettingsDtmfSettings({
    this.enabled,
    this.endpointingTimeoutDuration,
    this.finishDigit,
    this.interdigitTimeoutDuration,
    this.maxDigits,
  });

  final TfArg<bool>? enabled;

  final TfArg<String>? endpointingTimeoutDuration;

  final TfArg<String>? finishDigit;

  final TfArg<String>? interdigitTimeoutDuration;

  final TfArg<num>? maxDigits;

  @internal
  Map<String, Object?> encode() => {
    'enabled': ?enabled?.toTfJson(),
    'endpointing_timeout_duration': ?endpointingTimeoutDuration?.toTfJson(),
    'finish_digit': ?finishDigit?.toTfJson(),
    'interdigit_timeout_duration': ?interdigitTimeoutDuration?.toTfJson(),
    'max_digits': ?maxDigits?.toTfJson(),
  };
}

/// Typed helper for the `knowledge_connector_settings.trigger_fulfillment.advanced_settings.logging_settings` block of
/// `google_dialogflow_cx_page` (derived from provider schema).
@immutable
final class DialogflowCxPageLoggingSettings {
  const DialogflowCxPageLoggingSettings({
    this.enableConsentBasedRedaction,
    this.enableInteractionLogging,
    this.enableStackdriverLogging,
  });

  final TfArg<bool>? enableConsentBasedRedaction;

  final TfArg<bool>? enableInteractionLogging;

  final TfArg<bool>? enableStackdriverLogging;

  @internal
  Map<String, Object?> encode() => {
    'enable_consent_based_redaction': ?enableConsentBasedRedaction?.toTfJson(),
    'enable_interaction_logging': ?enableInteractionLogging?.toTfJson(),
    'enable_stackdriver_logging': ?enableStackdriverLogging?.toTfJson(),
  };
}

/// Typed helper for the `knowledge_connector_settings.trigger_fulfillment.advanced_settings.speech_settings` block of
/// `google_dialogflow_cx_page` (derived from provider schema).
@immutable
final class DialogflowCxPageSpeechSettings {
  const DialogflowCxPageSpeechSettings({
    this.endpointerSensitivity,
    this.models,
    this.noSpeechTimeout,
    this.useTimeoutBasedEndpointing,
  });

  final TfArg<num>? endpointerSensitivity;

  final TfArg<Map<String, String>>? models;

  final TfArg<String>? noSpeechTimeout;

  final TfArg<bool>? useTimeoutBasedEndpointing;

  @internal
  Map<String, Object?> encode() => {
    'endpointer_sensitivity': ?endpointerSensitivity?.toTfJson(),
    'models': ?models?.toTfJson(),
    'no_speech_timeout': ?noSpeechTimeout?.toTfJson(),
    'use_timeout_based_endpointing': ?useTimeoutBasedEndpointing?.toTfJson(),
  };
}

/// Typed helper for the `knowledge_connector_settings.trigger_fulfillment.messages` block of
/// `google_dialogflow_cx_page` (derived from provider schema).
@immutable
final class DialogflowCxPageTriggerFulfillmentMessages {
  const DialogflowCxPageTriggerFulfillmentMessages({
    this.channel,
    this.payload,
    this.conversationSuccess,
    this.knowledgeInfoCard,
    this.liveAgentHandoff,
    this.outputAudioText,
    this.playAudio,
    this.telephonyTransferCall,
    this.text,
  });

  final TfArg<String>? channel;

  final TfArg<String>? payload;

  final DialogflowCxPageConversationSuccess? conversationSuccess;

  final DialogflowCxPageKnowledgeInfoCard? knowledgeInfoCard;

  final DialogflowCxPageLiveAgentHandoff? liveAgentHandoff;

  final DialogflowCxPageOutputAudioText? outputAudioText;

  final DialogflowCxPagePlayAudio? playAudio;

  final DialogflowCxPageTelephonyTransferCall? telephonyTransferCall;

  final DialogflowCxPageText? text;

  @internal
  Map<String, Object?> encode() => {
    'channel': ?channel?.toTfJson(),
    'payload': ?payload?.toTfJson(),
    'conversation_success': ?conversationSuccess?.encode(),
    'knowledge_info_card': ?knowledgeInfoCard?.encode(),
    'live_agent_handoff': ?liveAgentHandoff?.encode(),
    'output_audio_text': ?outputAudioText?.encode(),
    'play_audio': ?playAudio?.encode(),
    'telephony_transfer_call': ?telephonyTransferCall?.encode(),
    'text': ?text?.encode(),
  };
}

/// Typed helper for the `knowledge_connector_settings.trigger_fulfillment.messages.knowledge_info_card` block of
/// `google_dialogflow_cx_page` (derived from provider schema).
@immutable
final class DialogflowCxPageKnowledgeInfoCard {
  const DialogflowCxPageKnowledgeInfoCard();

  @internal
  Map<String, Object?> encode() => {};
}

/// Typed helper for the `transition_routes` block of
/// `google_dialogflow_cx_page` (derived from provider schema).
@immutable
final class DialogflowCxPageTransitionRoutes {
  const DialogflowCxPageTransitionRoutes({
    this.condition,
    this.intent,
    this.targetFlow,
    this.targetPage,
    this.triggerFulfillment,
  });

  final TfArg<String>? condition;

  final RefTo<GoogleDialogflowCxIntent>? intent;

  final TfArg<String>? targetFlow;

  final RefTo<GoogleDialogflowCxPage>? targetPage;

  final DialogflowCxPageEventHandlersTriggerFulfillment? triggerFulfillment;

  @internal
  Map<String, Object?> encode() => {
    'condition': ?condition?.toTfJson(),
    'intent': ?intent?.encodeAs('id').toTfJson(),
    'target_flow': ?targetFlow?.toTfJson(),
    'target_page': ?targetPage?.encodeAs('id').toTfJson(),
    'trigger_fulfillment': ?triggerFulfillment?.encode(),
  };
}

/// Factory wrapper for `google_dialogflow_cx_page`.
///
/// A Dialogflow CX conversation (session) can be described and visualized as a
/// state machine. The states of a CX session are represented by pages.
///
/// Dialogflow CX **page** — form / fulfillment / transition page in a flow.
///
/// **Cost / apply:** gcp-cost: Cloud Dialogflow `FBC0-AA4A-C89A` Text
/// session SKU `A1CC-751A-CDCC` **$0.20**/session (Audio `9496-0679-69BE`
/// **$0.45**/session). billing-behavior: pages sit on the never_apply
/// [GoogleDialogflowCxAgent] session path. **Never** wire into
/// apply-smoke.
final class GoogleDialogflowCxPage extends Resource {
  GoogleDialogflowCxPage(
    super.localName, {
    required TfArg<String> displayName,
    TfArg<String>? parent,
    TfArg<String>? languageCode,
    TfArg<List<String>>? transitionRouteGroups,
    DialogflowCxPageEntryFulfillment? entryFulfillment,
    DialogflowCxPageForm? form,
    List<DialogflowCxPageTransitionRoutes>? transitionRoutes,
    List<DialogflowCxPageEventHandlers>? eventHandlers,
    DialogflowCxPageAdvancedSettings? advancedSettings,
    DialogflowCxPageKnowledgeConnectorSettings? knowledgeConnectorSettings,
    TfArg<String>? deletionPolicy,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'display_name': displayName,
           'parent': ?parent,
           'language_code': ?languageCode,
           'transition_route_groups': ?transitionRouteGroups,
           if (entryFulfillment != null)
             'entry_fulfillment': TfArg.literal(entryFulfillment.encode()),
           if (form != null) 'form': TfArg.literal(form.encode()),
           if (transitionRoutes != null)
             'transition_routes': TfArg.literal([
               for (final e in transitionRoutes) e.encode(),
             ]),
           if (eventHandlers != null)
             'event_handlers': TfArg.literal([
               for (final e in eventHandlers) e.encode(),
             ]),
           if (advancedSettings != null)
             'advanced_settings': TfArg.literal(advancedSettings.encode()),
           if (knowledgeConnectorSettings != null)
             'knowledge_connector_settings': TfArg.literal(
               knowledgeConnectorSettings.encode(),
             ),
           'deletion_policy': ?deletionPolicy,
         },
       );

  static const String tfType = 'google_dialogflow_cx_page';

  @override
  Set<String> get sensitiveFields => _googleDialogflowCxPageSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleDialogflowCxPage>`.
  RefTo<GoogleDialogflowCxPage> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `deletion_policy` attribute.
  TfRef<String> get deletionPolicy =>
      TfRef.attribute<String>(this, 'deletion_policy');

  /// Reference to `display_name` attribute.
  TfRef<String> get displayName =>
      TfRef.attribute<String>(this, 'display_name');

  /// Reference to `language_code` attribute.
  TfRef<String> get languageCode =>
      TfRef.attribute<String>(this, 'language_code');

  /// Reference to `parent` attribute.
  TfRef<String> get parent => TfRef.attribute<String>(this, 'parent');

  /// Reference to `transition_route_groups` attribute.
  TfRef<List<String>> get transitionRouteGroups =>
      TfRef.attribute<List<String>>(this, 'transition_route_groups');
}
