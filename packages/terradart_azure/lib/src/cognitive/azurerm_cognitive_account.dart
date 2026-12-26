// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../identity/azurerm_user_assigned_identity.dart'
    show AzurermUserAssignedIdentity;
import '../key_vault/azurerm_key_vault_key.dart' show AzurermKeyVaultKey;
import '../resource/azurerm_resource_group.dart' show AzurermResourceGroup;
import '../search/azurerm_search_service.dart' show AzurermSearchService;
import '../storage/azurerm_storage_account.dart' show AzurermStorageAccount;
import '../subnet/azurerm_subnet.dart' show AzurermSubnet;

/// Sensitive field paths for `azurerm_cognitive_account`.
const Set<String> _azurermCognitiveAccountSensitive = <String>{
  'custom_question_answering_search_service_key',
  'primary_access_key',
  'secondary_access_key',
};

/// Cognitive Account enum for `kind`.
extension type const CognitiveAccountKind._(TfArg<String> _)
    implements TfArg<String> {
  CognitiveAccountKind.variable(String name) : this._(TfArg.variable(name));
  CognitiveAccountKind.expression(String template)
    : this._(TfArg.expression(template));
  const CognitiveAccountKind.arg(TfArg<String> arg) : this._(arg);

  static const aiservices = CognitiveAccountKind._(TfArgLiteral('AIServices'));
  static const academic = CognitiveAccountKind._(TfArgLiteral('Academic'));
  static const anomalyDetector = CognitiveAccountKind._(
    TfArgLiteral('AnomalyDetector'),
  );
  static const bingAutosuggest = CognitiveAccountKind._(
    TfArgLiteral('Bing.Autosuggest'),
  );
  static const bingAutosuggestV7 = CognitiveAccountKind._(
    TfArgLiteral('Bing.Autosuggest.v7'),
  );
  static const bingCustomSearch = CognitiveAccountKind._(
    TfArgLiteral('Bing.CustomSearch'),
  );
  static const bingSearch = CognitiveAccountKind._(TfArgLiteral('Bing.Search'));
  static const bingSearchV7 = CognitiveAccountKind._(
    TfArgLiteral('Bing.Search.v7'),
  );
  static const bingSpeech = CognitiveAccountKind._(TfArgLiteral('Bing.Speech'));
  static const bingSpellCheck = CognitiveAccountKind._(
    TfArgLiteral('Bing.SpellCheck'),
  );
  static const bingSpellCheckV7 = CognitiveAccountKind._(
    TfArgLiteral('Bing.SpellCheck.v7'),
  );
  static const cognitiveServices = CognitiveAccountKind._(
    TfArgLiteral('CognitiveServices'),
  );
  static const computerVision = CognitiveAccountKind._(
    TfArgLiteral('ComputerVision'),
  );
  static const contentModerator = CognitiveAccountKind._(
    TfArgLiteral('ContentModerator'),
  );
  static const conversationalLanguageUnderstanding = CognitiveAccountKind._(
    TfArgLiteral('ConversationalLanguageUnderstanding'),
  );
  static const contentSafety = CognitiveAccountKind._(
    TfArgLiteral('ContentSafety'),
  );
  static const customSpeech = CognitiveAccountKind._(
    TfArgLiteral('CustomSpeech'),
  );
  static const customVisionPrediction = CognitiveAccountKind._(
    TfArgLiteral('CustomVision.Prediction'),
  );
  static const customVisionTraining = CognitiveAccountKind._(
    TfArgLiteral('CustomVision.Training'),
  );
  static const emotion = CognitiveAccountKind._(TfArgLiteral('Emotion'));
  static const face = CognitiveAccountKind._(TfArgLiteral('Face'));
  static const formRecognizer = CognitiveAccountKind._(
    TfArgLiteral('FormRecognizer'),
  );
  static const immersiveReader = CognitiveAccountKind._(
    TfArgLiteral('ImmersiveReader'),
  );
  static const luis = CognitiveAccountKind._(TfArgLiteral('LUIS'));
  static const luisAuthoring = CognitiveAccountKind._(
    TfArgLiteral('LUIS.Authoring'),
  );
  static const metricsAdvisor = CognitiveAccountKind._(
    TfArgLiteral('MetricsAdvisor'),
  );
  static const openAi = CognitiveAccountKind._(TfArgLiteral('OpenAI'));
  static const personalizer = CognitiveAccountKind._(
    TfArgLiteral('Personalizer'),
  );
  static const qnAmaker = CognitiveAccountKind._(TfArgLiteral('QnAMaker'));
  static const recommendations = CognitiveAccountKind._(
    TfArgLiteral('Recommendations'),
  );
  static const speakerRecognition = CognitiveAccountKind._(
    TfArgLiteral('SpeakerRecognition'),
  );
  static const speech = CognitiveAccountKind._(TfArgLiteral('Speech'));
  static const speechServices = CognitiveAccountKind._(
    TfArgLiteral('SpeechServices'),
  );
  static const speechTranslation = CognitiveAccountKind._(
    TfArgLiteral('SpeechTranslation'),
  );
  static const textAnalytics = CognitiveAccountKind._(
    TfArgLiteral('TextAnalytics'),
  );
  static const textTranslation = CognitiveAccountKind._(
    TfArgLiteral('TextTranslation'),
  );
  static const webLm = CognitiveAccountKind._(TfArgLiteral('WebLM'));

  static const List<CognitiveAccountKind> values = [
    aiservices,
    academic,
    anomalyDetector,
    bingAutosuggest,
    bingAutosuggestV7,
    bingCustomSearch,
    bingSearch,
    bingSearchV7,
    bingSpeech,
    bingSpellCheck,
    bingSpellCheckV7,
    cognitiveServices,
    computerVision,
    contentModerator,
    conversationalLanguageUnderstanding,
    contentSafety,
    customSpeech,
    customVisionPrediction,
    customVisionTraining,
    emotion,
    face,
    formRecognizer,
    immersiveReader,
    luis,
    luisAuthoring,
    metricsAdvisor,
    openAi,
    personalizer,
    qnAmaker,
    recommendations,
    speakerRecognition,
    speech,
    speechServices,
    speechTranslation,
    textAnalytics,
    textTranslation,
    webLm,
  ];
}

/// Cognitive Account Sku enum for `sku_name`.
extension type const CognitiveAccountSkuName._(TfArg<String> _)
    implements TfArg<String> {
  CognitiveAccountSkuName.variable(String name) : this._(TfArg.variable(name));
  CognitiveAccountSkuName.expression(String template)
    : this._(TfArg.expression(template));
  const CognitiveAccountSkuName.arg(TfArg<String> arg) : this._(arg);

  static const c2 = CognitiveAccountSkuName._(TfArgLiteral('C2'));
  static const c3 = CognitiveAccountSkuName._(TfArgLiteral('C3'));
  static const c4 = CognitiveAccountSkuName._(TfArgLiteral('C4'));
  static const d3 = CognitiveAccountSkuName._(TfArgLiteral('D3'));
  static const dc0 = CognitiveAccountSkuName._(TfArgLiteral('DC0'));
  static const e0 = CognitiveAccountSkuName._(TfArgLiteral('E0'));
  static const f0 = CognitiveAccountSkuName._(TfArgLiteral('F0'));
  static const f1 = CognitiveAccountSkuName._(TfArgLiteral('F1'));
  static const p0 = CognitiveAccountSkuName._(TfArgLiteral('P0'));
  static const p1 = CognitiveAccountSkuName._(TfArgLiteral('P1'));
  static const p2 = CognitiveAccountSkuName._(TfArgLiteral('P2'));
  static const s = CognitiveAccountSkuName._(TfArgLiteral('S'));
  static const s0 = CognitiveAccountSkuName._(TfArgLiteral('S0'));
  static const s1 = CognitiveAccountSkuName._(TfArgLiteral('S1'));
  static const s2 = CognitiveAccountSkuName._(TfArgLiteral('S2'));
  static const s3 = CognitiveAccountSkuName._(TfArgLiteral('S3'));
  static const s4 = CognitiveAccountSkuName._(TfArgLiteral('S4'));
  static const s5 = CognitiveAccountSkuName._(TfArgLiteral('S5'));
  static const s6 = CognitiveAccountSkuName._(TfArgLiteral('S6'));

  static const List<CognitiveAccountSkuName> values = [
    c2,
    c3,
    c4,
    d3,
    dc0,
    e0,
    f0,
    f1,
    p0,
    p1,
    p2,
    s,
    s0,
    s1,
    s2,
    s3,
    s4,
    s5,
    s6,
  ];
}

/// Typed helper for the `customer_managed_key` block of
/// `azurerm_cognitive_account` (derived from provider schema).
@immutable
final class CognitiveAccountCustomerManagedKey {
  const CognitiveAccountCustomerManagedKey({
    this.identityClientId,
    required this.keyVaultKeyId,
  });

  final RefTo<AzurermUserAssignedIdentity>? identityClientId;

  final RefTo<AzurermKeyVaultKey> keyVaultKeyId;

  @internal
  Map<String, Object?> encode() => {
    'identity_client_id': ?identityClientId?.encodeAs('client_id').toTfJson(),
    'key_vault_key_id': keyVaultKeyId.encodeAs('id').toTfJson(),
  };
}

/// Typed helper for the `identity` block of
/// `azurerm_cognitive_account` (derived from provider schema).
@immutable
final class CognitiveAccountIdentity {
  const CognitiveAccountIdentity({this.identityIds, required this.type});

  final TfArg<List<RefTo<AzurermUserAssignedIdentity>>>? identityIds;

  final CognitiveAccountType type;

  @internal
  Map<String, Object?> encode() => {
    'identity_ids': ?identityIds?.encodeAs('id').toTfJson(),
    'type': type.toTfJson(),
  };
}

/// `type` — derived from the provider schema description.
extension type const CognitiveAccountType._(TfArg<String> _)
    implements TfArg<String> {
  CognitiveAccountType.variable(String name) : this._(TfArg.variable(name));
  CognitiveAccountType.expression(String template)
    : this._(TfArg.expression(template));
  const CognitiveAccountType.arg(TfArg<String> arg) : this._(arg);

  static const userAssigned = CognitiveAccountType._(
    TfArgLiteral('UserAssigned'),
  );
  static const systemAssigned = CognitiveAccountType._(
    TfArgLiteral('SystemAssigned'),
  );
  static const systemAssignedUserAssigned = CognitiveAccountType._(
    TfArgLiteral('SystemAssigned, UserAssigned'),
  );

  static const List<CognitiveAccountType> values = [
    userAssigned,
    systemAssigned,
    systemAssignedUserAssigned,
  ];
}

/// Typed helper for the `network_acls` block of
/// `azurerm_cognitive_account` (derived from provider schema).
@immutable
final class CognitiveAccountNetworkAcls {
  const CognitiveAccountNetworkAcls({
    this.bypass,
    required this.defaultAction,
    this.ipRules,
    this.virtualNetworkRules,
  });

  final CognitiveAccountBypass? bypass;

  final CognitiveAccountDefaultAction defaultAction;

  final TfArg<List<String>>? ipRules;

  final List<CognitiveAccountVirtualNetworkRules>? virtualNetworkRules;

  @internal
  Map<String, Object?> encode() => {
    'bypass': ?bypass?.toTfJson(),
    'default_action': defaultAction.toTfJson(),
    'ip_rules': ?ipRules?.toTfJson(),
    if (virtualNetworkRules != null)
      'virtual_network_rules': [
        for (final e in virtualNetworkRules!) e.encode(),
      ],
  };
}

/// `bypass` — derived from the provider schema description.
extension type const CognitiveAccountBypass._(TfArg<String> _)
    implements TfArg<String> {
  CognitiveAccountBypass.variable(String name) : this._(TfArg.variable(name));
  CognitiveAccountBypass.expression(String template)
    : this._(TfArg.expression(template));
  const CognitiveAccountBypass.arg(TfArg<String> arg) : this._(arg);

  static const azureServices = CognitiveAccountBypass._(
    TfArgLiteral('AzureServices'),
  );
  static const none = CognitiveAccountBypass._(TfArgLiteral('None'));

  static const List<CognitiveAccountBypass> values = [azureServices, none];
}

/// `default_action` — derived from the provider schema description.
extension type const CognitiveAccountDefaultAction._(TfArg<String> _)
    implements TfArg<String> {
  CognitiveAccountDefaultAction.variable(String name)
    : this._(TfArg.variable(name));
  CognitiveAccountDefaultAction.expression(String template)
    : this._(TfArg.expression(template));
  const CognitiveAccountDefaultAction.arg(TfArg<String> arg) : this._(arg);

  static const allow = CognitiveAccountDefaultAction._(TfArgLiteral('Allow'));
  static const deny = CognitiveAccountDefaultAction._(TfArgLiteral('Deny'));

  static const List<CognitiveAccountDefaultAction> values = [allow, deny];
}

/// Typed helper for the `network_acls.virtual_network_rules` block of
/// `azurerm_cognitive_account` (derived from provider schema).
@immutable
final class CognitiveAccountVirtualNetworkRules {
  const CognitiveAccountVirtualNetworkRules({
    this.ignoreMissingVnetServiceEndpoint,
    required this.subnetId,
  });

  final TfArg<bool>? ignoreMissingVnetServiceEndpoint;

  final RefTo<AzurermSubnet> subnetId;

  @internal
  Map<String, Object?> encode() => {
    'ignore_missing_vnet_service_endpoint': ?ignoreMissingVnetServiceEndpoint
        ?.toTfJson(),
    'subnet_id': subnetId.encodeAs('id').toTfJson(),
  };
}

/// Typed helper for the `network_injection` block of
/// `azurerm_cognitive_account` (derived from provider schema).
@immutable
final class CognitiveAccountNetworkInjection {
  const CognitiveAccountNetworkInjection({
    required this.scenario,
    required this.subnetId,
  });

  final CognitiveAccountScenario scenario;

  final RefTo<AzurermSubnet> subnetId;

  @internal
  Map<String, Object?> encode() => {
    'scenario': scenario.toTfJson(),
    'subnet_id': subnetId.encodeAs('id').toTfJson(),
  };
}

/// `scenario` — derived from the provider schema description.
extension type const CognitiveAccountScenario._(TfArg<String> _)
    implements TfArg<String> {
  CognitiveAccountScenario.variable(String name) : this._(TfArg.variable(name));
  CognitiveAccountScenario.expression(String template)
    : this._(TfArg.expression(template));
  const CognitiveAccountScenario.arg(TfArg<String> arg) : this._(arg);

  static const agent = CognitiveAccountScenario._(TfArgLiteral('agent'));

  static const List<CognitiveAccountScenario> values = [agent];
}

/// Typed helper for the `storage` block of
/// `azurerm_cognitive_account` (derived from provider schema).
@immutable
final class CognitiveAccountStorage {
  const CognitiveAccountStorage({
    this.identityClientId,
    required this.storageAccountId,
  });

  final RefTo<AzurermUserAssignedIdentity>? identityClientId;

  final RefTo<AzurermStorageAccount> storageAccountId;

  @internal
  Map<String, Object?> encode() => {
    'identity_client_id': ?identityClientId?.encodeAs('client_id').toTfJson(),
    'storage_account_id': storageAccountId.encodeAs('id').toTfJson(),
  };
}

/// Factory wrapper for `azurerm_cognitive_account`.
///
/// Manages a Cognitive Services Account.
final class AzurermCognitiveAccount extends Resource {
  AzurermCognitiveAccount(
    super.localName, {
    RefTo<AzurermSearchService>? customQuestionAnsweringSearchServiceId,
    Sensitive<String>? customQuestionAnsweringSearchServiceKey,
    TfArg<String>? customSubdomainName,
    TfArg<bool>? dynamicThrottlingEnabled,
    TfArg<List<String>>? fqdns,
    required CognitiveAccountKind kind,
    TfArg<bool>? localAuthEnabled,
    required TfArg<String> location,
    TfArg<String>? metricsAdvisorAadClientId,
    TfArg<String>? metricsAdvisorAadTenantId,
    TfArg<String>? metricsAdvisorSuperUserName,
    TfArg<String>? metricsAdvisorWebsiteName,
    required TfArg<String> name,
    TfArg<bool>? outboundNetworkAccessRestricted,
    TfArg<bool>? projectManagementEnabled,
    TfArg<bool>? publicNetworkAccessEnabled,
    TfArg<String>? qnaRuntimeEndpoint,
    required RefTo<AzurermResourceGroup> resourceGroupName,
    required CognitiveAccountSkuName skuName,
    TfArg<Map<String, String>>? tags,
    CognitiveAccountCustomerManagedKey? customerManagedKey,
    CognitiveAccountIdentity? identity,
    CognitiveAccountNetworkAcls? networkAcls,
    CognitiveAccountNetworkInjection? networkInjection,
    List<CognitiveAccountStorage>? storage,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'custom_question_answering_search_service_id':
               ?customQuestionAnsweringSearchServiceId?.encodeAs('id'),
           'custom_question_answering_search_service_key':
               ?customQuestionAnsweringSearchServiceKey,
           'custom_subdomain_name': ?customSubdomainName,
           'dynamic_throttling_enabled': ?dynamicThrottlingEnabled,
           'fqdns': ?fqdns,
           'kind': kind,
           'local_auth_enabled': ?localAuthEnabled,
           'location': location,
           'metrics_advisor_aad_client_id': ?metricsAdvisorAadClientId,
           'metrics_advisor_aad_tenant_id': ?metricsAdvisorAadTenantId,
           'metrics_advisor_super_user_name': ?metricsAdvisorSuperUserName,
           'metrics_advisor_website_name': ?metricsAdvisorWebsiteName,
           'name': name,
           'outbound_network_access_restricted':
               ?outboundNetworkAccessRestricted,
           'project_management_enabled': ?projectManagementEnabled,
           'public_network_access_enabled': ?publicNetworkAccessEnabled,
           'qna_runtime_endpoint': ?qnaRuntimeEndpoint,
           'resource_group_name': resourceGroupName.encodeAs('name'),
           'sku_name': skuName,
           'tags': ?tags,
           if (customerManagedKey != null)
             'customer_managed_key': TfArg.literal(customerManagedKey.encode()),
           if (identity != null) 'identity': TfArg.literal(identity.encode()),
           if (networkAcls != null)
             'network_acls': TfArg.literal(networkAcls.encode()),
           if (networkInjection != null)
             'network_injection': TfArg.literal(networkInjection.encode()),
           if (storage != null)
             'storage': TfArg.literal([for (final e in storage) e.encode()]),
         },
       );

  static const String tfType = 'azurerm_cognitive_account';

  @override
  Set<String> get sensitiveFields => _azurermCognitiveAccountSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermCognitiveAccount>`.
  RefTo<AzurermCognitiveAccount> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `kind` attribute.
  TfRef<String> get kindAttr => TfRef.attribute<String>(this, 'kind');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `endpoint` attribute.
  TfRef<String> get endpoint => TfRef.attribute<String>(this, 'endpoint');

  /// Reference to `primary_access_key` attribute.
  TfRef<String> get primaryAccessKey =>
      TfRef.attribute<String>(this, 'primary_access_key');

  /// Reference to `secondary_access_key` attribute.
  TfRef<String> get secondaryAccessKey =>
      TfRef.attribute<String>(this, 'secondary_access_key');

  /// Reference to `custom_question_answering_search_service_id` attribute.
  TfRef<String> get customQuestionAnsweringSearchServiceId =>
      TfRef.attribute<String>(
        this,
        'custom_question_answering_search_service_id',
      );

  /// Reference to `custom_question_answering_search_service_key` attribute.
  TfRef<String> get customQuestionAnsweringSearchServiceKey =>
      TfRef.attribute<String>(
        this,
        'custom_question_answering_search_service_key',
      );

  /// Reference to `custom_subdomain_name` attribute.
  TfRef<String> get customSubdomainName =>
      TfRef.attribute<String>(this, 'custom_subdomain_name');

  /// Reference to `dynamic_throttling_enabled` attribute.
  TfRef<bool> get dynamicThrottlingEnabled =>
      TfRef.attribute<bool>(this, 'dynamic_throttling_enabled');

  /// Reference to `fqdns` attribute.
  TfRef<List<String>> get fqdns => TfRef.attribute<List<String>>(this, 'fqdns');

  /// Reference to `local_auth_enabled` attribute.
  TfRef<bool> get localAuthEnabled =>
      TfRef.attribute<bool>(this, 'local_auth_enabled');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `metrics_advisor_aad_client_id` attribute.
  TfRef<String> get metricsAdvisorAadClientId =>
      TfRef.attribute<String>(this, 'metrics_advisor_aad_client_id');

  /// Reference to `metrics_advisor_aad_tenant_id` attribute.
  TfRef<String> get metricsAdvisorAadTenantId =>
      TfRef.attribute<String>(this, 'metrics_advisor_aad_tenant_id');

  /// Reference to `metrics_advisor_super_user_name` attribute.
  TfRef<String> get metricsAdvisorSuperUserName =>
      TfRef.attribute<String>(this, 'metrics_advisor_super_user_name');

  /// Reference to `metrics_advisor_website_name` attribute.
  TfRef<String> get metricsAdvisorWebsiteName =>
      TfRef.attribute<String>(this, 'metrics_advisor_website_name');

  /// Reference to `outbound_network_access_restricted` attribute.
  TfRef<bool> get outboundNetworkAccessRestricted =>
      TfRef.attribute<bool>(this, 'outbound_network_access_restricted');

  /// Reference to `project_management_enabled` attribute.
  TfRef<bool> get projectManagementEnabled =>
      TfRef.attribute<bool>(this, 'project_management_enabled');

  /// Reference to `public_network_access_enabled` attribute.
  TfRef<bool> get publicNetworkAccessEnabled =>
      TfRef.attribute<bool>(this, 'public_network_access_enabled');

  /// Reference to `qna_runtime_endpoint` attribute.
  TfRef<String> get qnaRuntimeEndpoint =>
      TfRef.attribute<String>(this, 'qna_runtime_endpoint');

  /// Reference to `resource_group_name` attribute.
  TfRef<String> get resourceGroupName =>
      TfRef.attribute<String>(this, 'resource_group_name');

  /// Reference to `sku_name` attribute.
  TfRef<String> get skuName => TfRef.attribute<String>(this, 'sku_name');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');
}
