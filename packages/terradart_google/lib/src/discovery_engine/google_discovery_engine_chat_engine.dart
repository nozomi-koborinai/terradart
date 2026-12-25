// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../dialogflow/google_dialogflow_cx_agent.dart'
    show GoogleDialogflowCxAgent;
import '../discovery_engine/google_discovery_engine_data_store.dart'
    show GoogleDiscoveryEngineDataStore;

/// Sensitive field paths for `google_discovery_engine_chat_engine`.
const Set<String> _googleDiscoveryEngineChatEngineSensitive = <String>{};

/// Discovery Engine Chat Engine Industry enum for `industry_vertical`.
extension type const DiscoveryEngineChatEngineIndustryVertical._(
  TfArg<String> _
)
    implements TfArg<String> {
  DiscoveryEngineChatEngineIndustryVertical.variable(String name)
    : this._(TfArg.variable(name));
  DiscoveryEngineChatEngineIndustryVertical.expression(String template)
    : this._(TfArg.expression(template));
  const DiscoveryEngineChatEngineIndustryVertical.arg(TfArg<String> arg)
    : this._(arg);

  static const generic = DiscoveryEngineChatEngineIndustryVertical._(
    TfArgLiteral('GENERIC'),
  );

  static const List<DiscoveryEngineChatEngineIndustryVertical> values = [
    generic,
  ];
}

/// Typed helper for the `chat_engine_config` block of
/// `google_discovery_engine_chat_engine` (derived from provider schema).
@immutable
final class DiscoveryEngineChatEngineConfig {
  const DiscoveryEngineChatEngineConfig({
    this.allowCrossRegion,
    required this.agent,
  });

  final TfArg<bool>? allowCrossRegion;

  final DiscoveryEngineChatEngineAgent agent;

  @internal
  Map<String, Object?> encode() => {
    'allow_cross_region': ?allowCrossRegion?.toTfJson(),
    ...agent.encode(),
  };
}

/// Exactly one of `agent_creation_config`, `dialogflow_agent_to_link` on the `chat_engine_config` block of `google_discovery_engine_chat_engine`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.agentCreationConfig(...)`.
sealed class DiscoveryEngineChatEngineAgent {
  const DiscoveryEngineChatEngineAgent();

  /// Sets `agent_creation_config`.
  const factory DiscoveryEngineChatEngineAgent.agentCreationConfig(
    DiscoveryEngineChatEngineAgentCreationConfig agentCreationConfig,
  ) = DiscoveryEngineChatEngineAgentCreationConfigChoice;

  /// Sets `dialogflow_agent_to_link`.
  const factory DiscoveryEngineChatEngineAgent.dialogflowAgentToLink(
    RefTo<GoogleDialogflowCxAgent> dialogflowAgentToLink,
  ) = DiscoveryEngineChatEngineAgentDialogflowAgentToLink;

  /// The Terraform argument this choice sets.
  @internal
  String get blockKey;

  @internal
  Map<String, Object?> encode();
}

/// The [DiscoveryEngineChatEngineAgent.agentCreationConfig] choice: sets `agent_creation_config`.
final class DiscoveryEngineChatEngineAgentCreationConfigChoice
    extends DiscoveryEngineChatEngineAgent {
  const DiscoveryEngineChatEngineAgentCreationConfigChoice(
    this.agentCreationConfig,
  );

  final DiscoveryEngineChatEngineAgentCreationConfig agentCreationConfig;

  @internal
  @override
  String get blockKey => 'agent_creation_config';

  @internal
  @override
  Map<String, Object?> encode() => {
    'agent_creation_config': agentCreationConfig.encode(),
  };
}

/// The [DiscoveryEngineChatEngineAgent.dialogflowAgentToLink] choice: sets `dialogflow_agent_to_link`.
final class DiscoveryEngineChatEngineAgentDialogflowAgentToLink
    extends DiscoveryEngineChatEngineAgent {
  const DiscoveryEngineChatEngineAgentDialogflowAgentToLink(
    this.dialogflowAgentToLink,
  );

  final RefTo<GoogleDialogflowCxAgent> dialogflowAgentToLink;

  @internal
  @override
  String get blockKey => 'dialogflow_agent_to_link';

  @internal
  @override
  Map<String, Object?> encode() => {
    'dialogflow_agent_to_link': dialogflowAgentToLink.encodeAs('id').toTfJson(),
  };
}

/// Typed helper for the `chat_engine_config.agent_creation_config` block of
/// `google_discovery_engine_chat_engine` (derived from provider schema).
@immutable
final class DiscoveryEngineChatEngineAgentCreationConfig {
  const DiscoveryEngineChatEngineAgentCreationConfig({
    this.business,
    required this.defaultLanguageCode,
    this.location,
    required this.timeZone,
  });

  final TfArg<String>? business;

  final TfArg<String> defaultLanguageCode;

  final DiscoveryEngineChatEngineAgentCreationConfigLocation? location;

  final TfArg<String> timeZone;

  @internal
  Map<String, Object?> encode() => {
    'business': ?business?.toTfJson(),
    'default_language_code': defaultLanguageCode.toTfJson(),
    'location': ?location?.toTfJson(),
    'time_zone': timeZone.toTfJson(),
  };
}

/// `location` — derived from the provider schema description.
extension type const DiscoveryEngineChatEngineAgentCreationConfigLocation._(
  TfArg<String> _
)
    implements TfArg<String> {
  DiscoveryEngineChatEngineAgentCreationConfigLocation.variable(String name)
    : this._(TfArg.variable(name));
  DiscoveryEngineChatEngineAgentCreationConfigLocation.expression(
    String template,
  ) : this._(TfArg.expression(template));
  const DiscoveryEngineChatEngineAgentCreationConfigLocation.arg(
    TfArg<String> arg,
  ) : this._(arg);

  static const global = DiscoveryEngineChatEngineAgentCreationConfigLocation._(
    TfArgLiteral('global'),
  );
  static const us = DiscoveryEngineChatEngineAgentCreationConfigLocation._(
    TfArgLiteral('us'),
  );
  static const eu = DiscoveryEngineChatEngineAgentCreationConfigLocation._(
    TfArgLiteral('eu'),
  );

  static const List<DiscoveryEngineChatEngineAgentCreationConfigLocation>
  values = [global, us, eu];
}

/// Typed helper for the `common_config` block of
/// `google_discovery_engine_chat_engine` (derived from provider schema).
@immutable
final class DiscoveryEngineChatEngineCommonConfig {
  const DiscoveryEngineChatEngineCommonConfig({this.companyName});

  final TfArg<String>? companyName;

  @internal
  Map<String, Object?> encode() => {'company_name': ?companyName?.toTfJson()};
}

/// Factory wrapper for `google_discovery_engine_chat_engine`.
///
/// Vertex chat and Conversation Engine Chat type
///
/// Vertex AI Search / Gemini Enterprise **chat engine** — conversational
/// engine backed by data stores (Dialogflow CX agent link or creation).
///
/// **Cost / apply:** gcp-cost: Vertex AI Search `74B1-77CF-C302` Gemini
/// Enterprise Standard monthly SKU `0532-C2F0-1DF0` **$35/seat·mo** (Plus
/// `4EDF-A125-F89E` **$60/mo**); Dialogflow CX text sessions
/// `A1CC-751A-CDCC` **$0.20**/session on Cloud Dialogflow `FBC0-AA4A-C89A`.
/// billing-behavior: chat engines sit on the Gemini Enterprise /
/// Agentspace entitlement path and drive Dialogflow CX session charges;
/// not applyable without that subscription on `terradart-validate`.
/// **Never** wire into apply-smoke.
///
/// [chatEngineConfig] is required (nested `agent_creation_config` XOR
/// `dialogflow_agent_to_link`).
final class GoogleDiscoveryEngineChatEngine extends Resource {
  GoogleDiscoveryEngineChatEngine(
    super.localName, {
    required TfArg<String> location,
    required TfArg<String> collectionId,
    required TfArg<String> engineId,
    required TfArg<String> displayName,
    required TfArg<List<RefTo<GoogleDiscoveryEngineDataStore>>> dataStoreIds,
    required DiscoveryEngineChatEngineConfig chatEngineConfig,
    DiscoveryEngineChatEngineIndustryVertical? industryVertical,
    DiscoveryEngineChatEngineCommonConfig? commonConfig,
    TfArg<String>? deletionPolicy,
    TfArg<String>? project,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'location': location,
           'collection_id': collectionId,
           'engine_id': engineId,
           'display_name': displayName,
           'data_store_ids': dataStoreIds.encodeAs('data_store_id'),
           'chat_engine_config': TfArg.literal(chatEngineConfig.encode()),
           'industry_vertical': ?industryVertical,
           if (commonConfig != null)
             'common_config': TfArg.literal(commonConfig.encode()),
           'deletion_policy': ?deletionPolicy,
           'project': ?project,
         },
       );

  static const String tfType = 'google_discovery_engine_chat_engine';

  @override
  Set<String> get sensitiveFields => _googleDiscoveryEngineChatEngineSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleDiscoveryEngineChatEngine>`.
  RefTo<GoogleDiscoveryEngineChatEngine> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `chat_engine_metadata` attribute.
  TfRef<List<Map<String, Object?>>> get chatEngineMetadata =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'chat_engine_metadata');

  /// Reference to `create_time` attribute.
  TfRef<String> get createTime => TfRef.attribute<String>(this, 'create_time');

  /// Reference to `update_time` attribute.
  TfRef<String> get updateTime => TfRef.attribute<String>(this, 'update_time');

  /// Reference to `collection_id` attribute.
  TfRef<String> get collectionId =>
      TfRef.attribute<String>(this, 'collection_id');

  /// Reference to `data_store_ids` attribute.
  TfRef<List<String>> get dataStoreIds =>
      TfRef.attribute<List<String>>(this, 'data_store_ids');

  /// Reference to `deletion_policy` attribute.
  TfRef<String> get deletionPolicy =>
      TfRef.attribute<String>(this, 'deletion_policy');

  /// Reference to `display_name` attribute.
  TfRef<String> get displayName =>
      TfRef.attribute<String>(this, 'display_name');

  /// Reference to `engine_id` attribute.
  TfRef<String> get engineId => TfRef.attribute<String>(this, 'engine_id');

  /// Reference to `industry_vertical` attribute.
  TfRef<String> get industryVertical =>
      TfRef.attribute<String>(this, 'industry_vertical');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');
}
