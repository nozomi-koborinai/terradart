// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;
import '../zero_trust/cloudflare_zero_trust_access_ai_controls_mcp_portal.dart';

/// Sensitive field paths for `cloudflare_zero_trust_access_ai_controls_mcp_portal`.
const Set<String> _cloudflareZeroTrustAccessAiControlsMcpPortalSensitive =
    <String>{};

/// Exactly one of `id`, `filter` on `data.cloudflare_zero_trust_access_ai_controls_mcp_portal`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.id(...)`.
sealed class DataZeroTrustAccessAiControlsMcpPortalLookup {
  const DataZeroTrustAccessAiControlsMcpPortalLookup();

  /// Sets `id`.
  const factory DataZeroTrustAccessAiControlsMcpPortalLookup.id(
    TfArg<String> id,
  ) = DataZeroTrustAccessAiControlsMcpPortalLookupId;

  /// Sets `filter`.
  const factory DataZeroTrustAccessAiControlsMcpPortalLookup.filter(
    DataZeroTrustAccessAiControlsMcpPortalFilter filter,
  ) = DataZeroTrustAccessAiControlsMcpPortalLookupFilter;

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

/// The [DataZeroTrustAccessAiControlsMcpPortalLookup.id] choice: sets `id`.
final class DataZeroTrustAccessAiControlsMcpPortalLookupId
    extends DataZeroTrustAccessAiControlsMcpPortalLookup {
  const DataZeroTrustAccessAiControlsMcpPortalLookupId(this.id);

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

/// The [DataZeroTrustAccessAiControlsMcpPortalLookup.filter] choice: sets `filter`.
final class DataZeroTrustAccessAiControlsMcpPortalLookupFilter
    extends DataZeroTrustAccessAiControlsMcpPortalLookup {
  const DataZeroTrustAccessAiControlsMcpPortalLookupFilter(this.filter);

  final DataZeroTrustAccessAiControlsMcpPortalFilter filter;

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
/// `cloudflare_zero_trust_access_ai_controls_mcp_portal` (derived from provider schema).
@immutable
final class DataZeroTrustAccessAiControlsMcpPortalFilter {
  const DataZeroTrustAccessAiControlsMcpPortalFilter({this.search});

  final TfArg<String>? search;

  @internal
  Map<String, Object?> encode() => {'search': ?search?.toTfJson()};
}

/// Factory wrapper for `cloudflare_zero_trust_access_ai_controls_mcp_portal`.
///
/// Accepted Permissions
///
/// - `MCP Portals Read` - `MCP Portals Write`
final class DataCloudflareZeroTrustAccessAiControlsMcpPortal extends Data {
  DataCloudflareZeroTrustAccessAiControlsMcpPortal(
    super.localName, {
    RefTo<CloudflareAccount>? accountId,
    required DataZeroTrustAccessAiControlsMcpPortalLookup lookup,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {'account_id': ?accountId?.encodeAs('id'), ...lookup.argMap},
       );

  static const String tfType =
      'cloudflare_zero_trust_access_ai_controls_mcp_portal';

  @override
  Set<String> get sensitiveFields =>
      _cloudflareZeroTrustAccessAiControlsMcpPortalSensitive;

  /// A reference to the `cloudflare_zero_trust_access_ai_controls_mcp_portal` this data source reads, for
  /// arguments typed `RefTo<CloudflareZeroTrustAccessAiControlsMcpPortal>`.
  RefTo<CloudflareZeroTrustAccessAiControlsMcpPortal> get ref =>
      refAs<CloudflareZeroTrustAccessAiControlsMcpPortal>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `allow_code_mode` attribute.
  TfRef<bool> get allowCodeMode =>
      TfRef.attribute<bool>(this, 'allow_code_mode');

  /// Reference to `code_mode` attribute.
  TfRef<String> get codeMode => TfRef.attribute<String>(this, 'code_mode');

  /// Reference to `created_at` attribute.
  TfRef<String> get createdAt => TfRef.attribute<String>(this, 'created_at');

  /// Reference to `created_by` attribute.
  TfRef<String> get createdBy => TfRef.attribute<String>(this, 'created_by');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `hostname` attribute.
  TfRef<String> get hostname => TfRef.attribute<String>(this, 'hostname');

  /// Reference to `modified_at` attribute.
  TfRef<String> get modifiedAt => TfRef.attribute<String>(this, 'modified_at');

  /// Reference to `modified_by` attribute.
  TfRef<String> get modifiedBy => TfRef.attribute<String>(this, 'modified_by');

  /// Reference to `secure_web_gateway` attribute.
  TfRef<bool> get secureWebGateway =>
      TfRef.attribute<bool>(this, 'secure_web_gateway');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');
}
