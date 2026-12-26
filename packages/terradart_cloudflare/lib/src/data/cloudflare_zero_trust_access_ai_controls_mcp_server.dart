// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;
import '../zero_trust/cloudflare_zero_trust_access_ai_controls_mcp_server.dart';

/// Sensitive field paths for `cloudflare_zero_trust_access_ai_controls_mcp_server`.
const Set<String> _cloudflareZeroTrustAccessAiControlsMcpServerSensitive =
    <String>{};

/// Exactly one of `id`, `filter` on `data.cloudflare_zero_trust_access_ai_controls_mcp_server`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.id(...)`.
sealed class DataZeroTrustAccessAiControlsMcpServerLookup {
  const DataZeroTrustAccessAiControlsMcpServerLookup();

  /// Sets `id`.
  const factory DataZeroTrustAccessAiControlsMcpServerLookup.id(
    TfArg<String> id,
  ) = DataZeroTrustAccessAiControlsMcpServerLookupId;

  /// Sets `filter`.
  const factory DataZeroTrustAccessAiControlsMcpServerLookup.filter(
    DataZeroTrustAccessAiControlsMcpServerFilter filter,
  ) = DataZeroTrustAccessAiControlsMcpServerLookupFilter;

  /// The Terraform argument this choice sets.
  @internal
  String get blockKey;

  @internal
  Map<String, Object?> encode();

  /// The resource arguments behind [encode], as the caller's
  /// [TfArg]s.
  @internal
  Map<String, TfArg<Object?>> get argMap;
}

/// The [DataZeroTrustAccessAiControlsMcpServerLookup.id] choice: sets `id`.
final class DataZeroTrustAccessAiControlsMcpServerLookupId
    extends DataZeroTrustAccessAiControlsMcpServerLookup {
  const DataZeroTrustAccessAiControlsMcpServerLookupId(this.id);

  final TfArg<String> id;

  @internal
  @override
  String get blockKey => 'id';

  @internal
  @override
  Map<String, Object?> encode() => {'id': id.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'id': id};
}

/// The [DataZeroTrustAccessAiControlsMcpServerLookup.filter] choice: sets `filter`.
final class DataZeroTrustAccessAiControlsMcpServerLookupFilter
    extends DataZeroTrustAccessAiControlsMcpServerLookup {
  const DataZeroTrustAccessAiControlsMcpServerLookupFilter(this.filter);

  final DataZeroTrustAccessAiControlsMcpServerFilter filter;

  @internal
  @override
  String get blockKey => 'filter';

  @internal
  @override
  Map<String, Object?> encode() => {'filter': filter.encode()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'filter': TfArg.literal(filter.encode()),
  };
}

/// Typed helper for the `filter` block of
/// `cloudflare_zero_trust_access_ai_controls_mcp_server` (derived from provider schema).
@immutable
final class DataZeroTrustAccessAiControlsMcpServerFilter {
  const DataZeroTrustAccessAiControlsMcpServerFilter({this.search});

  final TfArg<String>? search;

  @internal
  Map<String, Object?> encode() => {'search': ?search?.toTfJson()};
}

/// Factory wrapper for `cloudflare_zero_trust_access_ai_controls_mcp_server`.
///
/// Accepted Permissions
///
/// - `MCP Portals Read` - `MCP Portals Write`
final class DataCloudflareZeroTrustAccessAiControlsMcpServer extends Data {
  DataCloudflareZeroTrustAccessAiControlsMcpServer(
    super.localName, {
    RefTo<CloudflareAccount>? accountId,
    required DataZeroTrustAccessAiControlsMcpServerLookup lookup,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {'account_id': ?accountId?.encodeAs('id'), ...lookup.argMap},
       );

  static const String tfType =
      'cloudflare_zero_trust_access_ai_controls_mcp_server';

  @override
  Set<String> get sensitiveFields =>
      _cloudflareZeroTrustAccessAiControlsMcpServerSensitive;

  /// A reference to the `cloudflare_zero_trust_access_ai_controls_mcp_server` this data source reads, for
  /// arguments typed `RefTo<CloudflareZeroTrustAccessAiControlsMcpServer>`.
  RefTo<CloudflareZeroTrustAccessAiControlsMcpServer> get ref =>
      refAs<CloudflareZeroTrustAccessAiControlsMcpServer>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `auth_type` attribute.
  TfRef<String> get authType => TfRef.attribute<String>(this, 'auth_type');

  /// Reference to `authentication_status` attribute.
  TfRef<String> get authenticationStatus =>
      TfRef.attribute<String>(this, 'authentication_status');

  /// Reference to `created_at` attribute.
  TfRef<String> get createdAt => TfRef.attribute<String>(this, 'created_at');

  /// Reference to `created_by` attribute.
  TfRef<String> get createdBy => TfRef.attribute<String>(this, 'created_by');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `error` attribute.
  TfRef<String> get error => TfRef.attribute<String>(this, 'error');

  /// Reference to `hostname` attribute.
  TfRef<String> get hostname => TfRef.attribute<String>(this, 'hostname');

  /// Reference to `is_shared_oauth_callback_enabled` attribute.
  TfRef<bool> get isSharedOauthCallbackEnabled =>
      TfRef.attribute<bool>(this, 'is_shared_oauth_callback_enabled');

  /// Reference to `last_successful_sync` attribute.
  TfRef<String> get lastSuccessfulSync =>
      TfRef.attribute<String>(this, 'last_successful_sync');

  /// Reference to `last_synced` attribute.
  TfRef<String> get lastSynced => TfRef.attribute<String>(this, 'last_synced');

  /// Reference to `modified_at` attribute.
  TfRef<String> get modifiedAt => TfRef.attribute<String>(this, 'modified_at');

  /// Reference to `modified_by` attribute.
  TfRef<String> get modifiedBy => TfRef.attribute<String>(this, 'modified_by');

  /// Reference to `prompts` attribute.
  TfRef<List<Map<String, String>>> get prompts =>
      TfRef.attribute<List<Map<String, String>>>(this, 'prompts');

  /// Reference to `registered_at` attribute.
  TfRef<String> get registeredAt =>
      TfRef.attribute<String>(this, 'registered_at');

  /// Reference to `secure_web_gateway` attribute.
  TfRef<bool> get secureWebGateway =>
      TfRef.attribute<bool>(this, 'secure_web_gateway');

  /// Reference to `status` attribute.
  TfRef<String> get status => TfRef.attribute<String>(this, 'status');

  /// Reference to `tools` attribute.
  TfRef<List<Map<String, String>>> get tools =>
      TfRef.attribute<List<Map<String, String>>>(this, 'tools');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');
}
