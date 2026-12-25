// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../dialogflow/google_dialogflow_cx_agent.dart'
    show GoogleDialogflowCxAgent;

/// Sensitive field paths for `google_dialogflow_cx_generative_settings`.
const Set<String> _googleDialogflowCxGenerativeSettingsSensitive = <String>{};

/// Typed helper for the `fallback_settings` block of
/// `google_dialogflow_cx_generative_settings` (derived from provider schema).
@immutable
final class DialogflowCxGenerativeSettingsFallbackSettings {
  const DialogflowCxGenerativeSettingsFallbackSettings({
    this.selectedPrompt,
    this.promptTemplates,
  });

  final TfArg<String>? selectedPrompt;

  final List<DialogflowCxGenerativeSettingsPromptTemplates>? promptTemplates;

  @internal
  Map<String, Object?> encode() => {
    'selected_prompt': ?selectedPrompt?.toTfJson(),
    if (promptTemplates != null)
      'prompt_templates': [for (final e in promptTemplates!) e.encode()],
  };
}

/// Typed helper for the `fallback_settings.prompt_templates` block of
/// `google_dialogflow_cx_generative_settings` (derived from provider schema).
@immutable
final class DialogflowCxGenerativeSettingsPromptTemplates {
  const DialogflowCxGenerativeSettingsPromptTemplates({
    this.displayName,
    this.frozen,
    this.promptText,
  });

  final TfArg<String>? displayName;

  final TfArg<bool>? frozen;

  final TfArg<String>? promptText;

  @internal
  Map<String, Object?> encode() => {
    'display_name': ?displayName?.toTfJson(),
    'frozen': ?frozen?.toTfJson(),
    'prompt_text': ?promptText?.toTfJson(),
  };
}

/// Typed helper for the `generative_safety_settings` block of
/// `google_dialogflow_cx_generative_settings` (derived from provider schema).
@immutable
final class DialogflowCxGenerativeSettingsGenerativeSafetySettings {
  const DialogflowCxGenerativeSettingsGenerativeSafetySettings({
    this.defaultBannedPhraseMatchStrategy,
    this.bannedPhrases,
  });

  final DialogflowCxGenerativeSettingsDefaultBannedPhraseMatchStrategy?
  defaultBannedPhraseMatchStrategy;

  final List<DialogflowCxGenerativeSettingsBannedPhrases>? bannedPhrases;

  @internal
  Map<String, Object?> encode() => {
    'default_banned_phrase_match_strategy': ?defaultBannedPhraseMatchStrategy
        ?.toTfJson(),
    if (bannedPhrases != null)
      'banned_phrases': [for (final e in bannedPhrases!) e.encode()],
  };
}

/// `default_banned_phrase_match_strategy` — derived from the provider schema description.
extension type const DialogflowCxGenerativeSettingsDefaultBannedPhraseMatchStrategy._(
  TfArg<String> _
)
    implements TfArg<String> {
  DialogflowCxGenerativeSettingsDefaultBannedPhraseMatchStrategy.variable(
    String name,
  ) : this._(TfArg.variable(name));
  DialogflowCxGenerativeSettingsDefaultBannedPhraseMatchStrategy.expression(
    String template,
  ) : this._(TfArg.expression(template));
  const DialogflowCxGenerativeSettingsDefaultBannedPhraseMatchStrategy.arg(
    TfArg<String> arg,
  ) : this._(arg);

  static const partialMatch =
      DialogflowCxGenerativeSettingsDefaultBannedPhraseMatchStrategy._(
        TfArgLiteral('PARTIAL_MATCH'),
      );
  static const wordMatch =
      DialogflowCxGenerativeSettingsDefaultBannedPhraseMatchStrategy._(
        TfArgLiteral('WORD_MATCH'),
      );

  static const List<
    DialogflowCxGenerativeSettingsDefaultBannedPhraseMatchStrategy
  >
  values = [partialMatch, wordMatch];
}

/// Typed helper for the `generative_safety_settings.banned_phrases` block of
/// `google_dialogflow_cx_generative_settings` (derived from provider schema).
@immutable
final class DialogflowCxGenerativeSettingsBannedPhrases {
  const DialogflowCxGenerativeSettingsBannedPhrases({
    required this.languageCode,
    required this.text,
  });

  final TfArg<String> languageCode;

  final TfArg<String> text;

  @internal
  Map<String, Object?> encode() => {
    'language_code': languageCode.toTfJson(),
    'text': text.toTfJson(),
  };
}

/// Typed helper for the `knowledge_connector_settings` block of
/// `google_dialogflow_cx_generative_settings` (derived from provider schema).
@immutable
final class DialogflowCxGenerativeSettingsKnowledgeConnectorSettings {
  const DialogflowCxGenerativeSettingsKnowledgeConnectorSettings({
    this.agent,
    this.agentIdentity,
    this.agentScope,
    this.business,
    this.businessDescription,
    this.disableDataStoreFallback,
  });

  final TfArg<String>? agent;

  final TfArg<String>? agentIdentity;

  final TfArg<String>? agentScope;

  final TfArg<String>? business;

  final TfArg<String>? businessDescription;

  final TfArg<bool>? disableDataStoreFallback;

  @internal
  Map<String, Object?> encode() => {
    'agent': ?agent?.toTfJson(),
    'agent_identity': ?agentIdentity?.toTfJson(),
    'agent_scope': ?agentScope?.toTfJson(),
    'business': ?business?.toTfJson(),
    'business_description': ?businessDescription?.toTfJson(),
    'disable_data_store_fallback': ?disableDataStoreFallback?.toTfJson(),
  };
}

/// Typed helper for the `llm_model_settings` block of
/// `google_dialogflow_cx_generative_settings` (derived from provider schema).
@immutable
final class DialogflowCxGenerativeSettingsLlmModelSettings {
  const DialogflowCxGenerativeSettingsLlmModelSettings({
    this.model,
    this.promptText,
  });

  final TfArg<String>? model;

  final TfArg<String>? promptText;

  @internal
  Map<String, Object?> encode() => {
    'model': ?model?.toTfJson(),
    'prompt_text': ?promptText?.toTfJson(),
  };
}

/// Factory wrapper for `google_dialogflow_cx_generative_settings`.
///
/// Settings for Generative AI.
///
/// Dialogflow CX **generative settings** — LLM / safety / knowledge
/// connector defaults for a CX agent.
///
/// **Cost / apply:** gcp-cost: Cloud Dialogflow `FBC0-AA4A-C89A` Text
/// session SKU `A1CC-751A-CDCC` **$0.20**/session (Audio `9496-0679-69BE`
/// **$0.45**/session; plus generative model usage). billing-behavior:
/// configures the never_apply [GoogleDialogflowCxAgent] generative path;
/// MM `exclude_delete: true` (Terraform cannot destroy). **Never** wire
/// into apply-smoke.
final class GoogleDialogflowCxGenerativeSettings extends Resource {
  GoogleDialogflowCxGenerativeSettings(
    super.localName, {
    required TfArg<String> languageCode,
    RefTo<GoogleDialogflowCxAgent>? parent,
    DialogflowCxGenerativeSettingsFallbackSettings? fallbackSettings,
    DialogflowCxGenerativeSettingsGenerativeSafetySettings?
    generativeSafetySettings,
    DialogflowCxGenerativeSettingsKnowledgeConnectorSettings?
    knowledgeConnectorSettings,
    DialogflowCxGenerativeSettingsLlmModelSettings? llmModelSettings,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'language_code': languageCode,
           'parent': ?parent?.encodeAs('id'),
           if (fallbackSettings != null)
             'fallback_settings': TfArg.literal(fallbackSettings.encode()),
           if (generativeSafetySettings != null)
             'generative_safety_settings': TfArg.literal(
               generativeSafetySettings.encode(),
             ),
           if (knowledgeConnectorSettings != null)
             'knowledge_connector_settings': TfArg.literal(
               knowledgeConnectorSettings.encode(),
             ),
           if (llmModelSettings != null)
             'llm_model_settings': TfArg.literal(llmModelSettings.encode()),
         },
       );

  static const String tfType = 'google_dialogflow_cx_generative_settings';

  @override
  Set<String> get sensitiveFields =>
      _googleDialogflowCxGenerativeSettingsSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleDialogflowCxGenerativeSettings>`.
  RefTo<GoogleDialogflowCxGenerativeSettings> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `language_code` attribute.
  TfRef<String> get languageCode =>
      TfRef.attribute<String>(this, 'language_code');

  /// Reference to `parent` attribute.
  TfRef<String> get parent => TfRef.attribute<String>(this, 'parent');
}
