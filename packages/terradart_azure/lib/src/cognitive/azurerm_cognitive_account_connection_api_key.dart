// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../cognitive/azurerm_cognitive_account.dart'
    show AzurermCognitiveAccount;

/// Sensitive field paths for `azurerm_cognitive_account_connection_api_key`.
const Set<String> _azurermCognitiveAccountConnectionApiKeySensitive = <String>{
  'api_key',
};

/// Cognitive Account Connection Api Key enum for `category`.
extension type const CognitiveAccountConnectionApiKeyCategory._(TfArg<String> _)
    implements TfArg<String> {
  CognitiveAccountConnectionApiKeyCategory.variable(String name)
    : this._(TfArg.variable(name));
  CognitiveAccountConnectionApiKeyCategory.expression(String template)
    : this._(TfArg.expression(template));
  const CognitiveAccountConnectionApiKeyCategory.arg(TfArg<String> arg)
    : this._(arg);

  static const aiservices = CognitiveAccountConnectionApiKeyCategory._(
    TfArgLiteral('AIServices'),
  );
  static const apiManagement = CognitiveAccountConnectionApiKeyCategory._(
    TfArgLiteral('ApiManagement'),
  );
  static const apiKey = CognitiveAccountConnectionApiKeyCategory._(
    TfArgLiteral('ApiKey'),
  );
  static const appConfig = CognitiveAccountConnectionApiKeyCategory._(
    TfArgLiteral('AppConfig'),
  );
  static const appInsights = CognitiveAccountConnectionApiKeyCategory._(
    TfArgLiteral('AppInsights'),
  );
  static const azureOpenAi = CognitiveAccountConnectionApiKeyCategory._(
    TfArgLiteral('AzureOpenAI'),
  );
  static const bingLlmsearch = CognitiveAccountConnectionApiKeyCategory._(
    TfArgLiteral('BingLLMSearch'),
  );
  static const cognitiveService = CognitiveAccountConnectionApiKeyCategory._(
    TfArgLiteral('CognitiveService'),
  );
  static const cognitiveSearch = CognitiveAccountConnectionApiKeyCategory._(
    TfArgLiteral('CognitiveSearch'),
  );
  static const groundingWithBingSearch =
      CognitiveAccountConnectionApiKeyCategory._(
        TfArgLiteral('GroundingWithBingSearch'),
      );
  static const groundingWithCustomSearch =
      CognitiveAccountConnectionApiKeyCategory._(
        TfArgLiteral('GroundingWithCustomSearch'),
      );
  static const modelGateway = CognitiveAccountConnectionApiKeyCategory._(
    TfArgLiteral('ModelGateway'),
  );
  static const openAi = CognitiveAccountConnectionApiKeyCategory._(
    TfArgLiteral('OpenAI'),
  );
  static const pinecone = CognitiveAccountConnectionApiKeyCategory._(
    TfArgLiteral('Pinecone'),
  );
  static const serp = CognitiveAccountConnectionApiKeyCategory._(
    TfArgLiteral('Serp'),
  );
  static const serverless = CognitiveAccountConnectionApiKeyCategory._(
    TfArgLiteral('Serverless'),
  );

  static const List<CognitiveAccountConnectionApiKeyCategory> values = [
    aiservices,
    apiManagement,
    apiKey,
    appConfig,
    appInsights,
    azureOpenAi,
    bingLlmsearch,
    cognitiveService,
    cognitiveSearch,
    groundingWithBingSearch,
    groundingWithCustomSearch,
    modelGateway,
    openAi,
    pinecone,
    serp,
    serverless,
  ];
}

/// Factory wrapper for `azurerm_cognitive_account_connection_api_key`.
final class AzurermCognitiveAccountConnectionApiKey extends Resource {
  AzurermCognitiveAccountConnectionApiKey(
    super.localName, {
    required Sensitive<String> apiKey,
    required CognitiveAccountConnectionApiKeyCategory category,
    required RefTo<AzurermCognitiveAccount> cognitiveAccountId,
    TfArg<Map<String, String>>? metadata,
    required TfArg<String> name,
    TfArg<String>? target,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'api_key': apiKey,
           'category': category,
           'cognitive_account_id': cognitiveAccountId.encodeAs('id'),
           'metadata': ?metadata,
           'name': name,
           'target': ?target,
         },
       );

  static const String tfType = 'azurerm_cognitive_account_connection_api_key';

  @override
  Set<String> get sensitiveFields =>
      _azurermCognitiveAccountConnectionApiKeySensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermCognitiveAccountConnectionApiKey>`.
  RefTo<AzurermCognitiveAccountConnectionApiKey> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `api_key` attribute.
  TfRef<String> get apiKey => TfRef.attribute<String>(this, 'api_key');

  /// Reference to `category` attribute.
  TfRef<String> get category => TfRef.attribute<String>(this, 'category');

  /// Reference to `cognitive_account_id` attribute.
  TfRef<String> get cognitiveAccountId =>
      TfRef.attribute<String>(this, 'cognitive_account_id');

  /// Reference to `metadata` attribute.
  TfRef<Map<String, String>> get metadata =>
      TfRef.attribute<Map<String, String>>(this, 'metadata');

  /// Reference to `target` attribute.
  TfRef<String> get target => TfRef.attribute<String>(this, 'target');
}
