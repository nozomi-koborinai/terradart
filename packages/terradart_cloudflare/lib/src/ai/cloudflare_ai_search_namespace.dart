// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
// ignore_for_file: prefer_relative_imports
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;

/// Sensitive field paths for `cloudflare_ai_search_namespace`.
const Set<String> _cloudflareAiSearchNamespaceSensitive = <String>{};

/// Typed helper for the `public_endpoint_params` block of
/// `cloudflare_ai_search_namespace` (derived from provider schema).
@immutable
final class AiSearchNamespacePublicEndpointParams {
  const AiSearchNamespacePublicEndpointParams({
    this.authorizedHosts,
    this.customDomains,
    this.defaultDomainEnabled,
    this.enabled,
    this.instancesAllowed,
    this.chatCompletionsEndpoint,
    this.mcp,
    this.rateLimit,
    this.searchEndpoint,
  });

  final TfArg<List<String>>? authorizedHosts;

  final TfArg<List<String>>? customDomains;

  final TfArg<bool>? defaultDomainEnabled;

  final TfArg<bool>? enabled;

  final TfArg<List<String>>? instancesAllowed;

  final AiSearchNamespaceChatCompletionsEndpoint? chatCompletionsEndpoint;

  final AiSearchNamespaceMcp? mcp;

  final AiSearchNamespaceRateLimit? rateLimit;

  final AiSearchNamespaceSearchEndpoint? searchEndpoint;

  @internal
  Map<String, Object?> encode() => {
    'authorized_hosts': ?authorizedHosts?.toTfJson(),
    'custom_domains': ?customDomains?.toTfJson(),
    'default_domain_enabled': ?defaultDomainEnabled?.toTfJson(),
    'enabled': ?enabled?.toTfJson(),
    'instances_allowed': ?instancesAllowed?.toTfJson(),
    'chat_completions_endpoint': ?chatCompletionsEndpoint?.encode(),
    'mcp': ?mcp?.encode(),
    'rate_limit': ?rateLimit?.encode(),
    'search_endpoint': ?searchEndpoint?.encode(),
  };
}

/// Typed helper for the `public_endpoint_params.chat_completions_endpoint` block of
/// `cloudflare_ai_search_namespace` (derived from provider schema).
@immutable
final class AiSearchNamespaceChatCompletionsEndpoint {
  const AiSearchNamespaceChatCompletionsEndpoint({this.disabled});

  final TfArg<bool>? disabled;

  @internal
  Map<String, Object?> encode() => {'disabled': ?disabled?.toTfJson()};
}

/// Typed helper for the `public_endpoint_params.mcp` block of
/// `cloudflare_ai_search_namespace` (derived from provider schema).
@immutable
final class AiSearchNamespaceMcp {
  const AiSearchNamespaceMcp({this.description, this.disabled});

  final TfArg<String>? description;

  final TfArg<bool>? disabled;

  @internal
  Map<String, Object?> encode() => {
    'description': ?description?.toTfJson(),
    'disabled': ?disabled?.toTfJson(),
  };
}

/// Typed helper for the `public_endpoint_params.rate_limit` block of
/// `cloudflare_ai_search_namespace` (derived from provider schema).
@immutable
final class AiSearchNamespaceRateLimit {
  const AiSearchNamespaceRateLimit({
    this.periodMs,
    this.requests,
    this.technique,
  });

  final TfArg<num>? periodMs;

  final TfArg<num>? requests;

  final AiSearchNamespaceTechnique? technique;

  @internal
  Map<String, Object?> encode() => {
    'period_ms': ?periodMs?.toTfJson(),
    'requests': ?requests?.toTfJson(),
    'technique': ?technique?.toTfJson(),
  };
}

/// `technique` — derived from the provider schema description.
extension type const AiSearchNamespaceTechnique._(TfArg<String> _)
    implements TfArg<String> {
  AiSearchNamespaceTechnique.variable(String name)
    : this._(TfArg.variable(name));
  AiSearchNamespaceTechnique.expression(String template)
    : this._(TfArg.expression(template));
  const AiSearchNamespaceTechnique.arg(TfArg<String> arg) : this._(arg);

  static const fixed = AiSearchNamespaceTechnique._(TfArgLiteral('fixed'));
  static const sliding = AiSearchNamespaceTechnique._(TfArgLiteral('sliding'));

  static const List<AiSearchNamespaceTechnique> values = [fixed, sliding];
}

/// Typed helper for the `public_endpoint_params.search_endpoint` block of
/// `cloudflare_ai_search_namespace` (derived from provider schema).
@immutable
final class AiSearchNamespaceSearchEndpoint {
  const AiSearchNamespaceSearchEndpoint({this.disabled});

  final TfArg<bool>? disabled;

  @internal
  Map<String, Object?> encode() => {'disabled': ?disabled?.toTfJson()};
}

/// Factory wrapper for `cloudflare_ai_search_namespace`.
///
/// Accepted Permissions
///
/// - `AI Search Metadata Read` - `AI Search Read` - `AI Search Write` - `Auto
/// Rag Read` - `Auto Rag Write`
final class CloudflareAiSearchNamespace extends Resource {
  static const String tfType = 'cloudflare_ai_search_namespace';

  CloudflareAiSearchNamespace(
    super.localName, {
    required RefTo<CloudflareAccount> accountId,
    TfArg<String>? description,
    required TfArg<String> name,
    AiSearchNamespacePublicEndpointParams? publicEndpointParams,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'account_id': accountId.encodeAs('id'),
           'description': ?description,
           'name': name,
           if (publicEndpointParams != null)
             'public_endpoint_params': TfArg.literal(
               publicEndpointParams.encode(),
             ),
         },
       );

  @override
  Set<String> get sensitiveFields => _cloudflareAiSearchNamespaceSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<CloudflareAiSearchNamespace>`.
  RefTo<CloudflareAiSearchNamespace> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `created_at` attribute.
  TfRef<String> get createdAt => TfRef.attribute<String>(this, 'created_at');

  /// Reference to `public_endpoint_id` attribute.
  TfRef<String> get publicEndpointId =>
      TfRef.attribute<String>(this, 'public_endpoint_id');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');
}
