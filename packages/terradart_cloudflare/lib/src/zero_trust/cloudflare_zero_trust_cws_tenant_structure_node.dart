// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;
import '../zero_trust/cloudflare_zero_trust_cws_tenant_structure.dart'
    show CloudflareZeroTrustCwsTenantStructure;

/// Sensitive field paths for `cloudflare_zero_trust_cws_tenant_structure_node`.
const Set<String> _cloudflareZeroTrustCwsTenantStructureNodeSensitive =
    <String>{};

/// Factory wrapper for `cloudflare_zero_trust_cws_tenant_structure_node`.
///
/// [nodeKind] depends on the application of the tenant structure: `root`, `ou` or
/// `account` for `aws`, and `org`, `account` or `zone` for `cloudflare`. Every
/// node except the root needs a [parent].
final class CloudflareZeroTrustCwsTenantStructureNode extends Resource {
  CloudflareZeroTrustCwsTenantStructureNode(
    super.localName, {
    required RefTo<CloudflareAccount> accountId,
    required RefTo<CloudflareZeroTrustCwsTenantStructure> structureId,
    required TfArg<String> nativeId,
    required TfArg<String> nodeKind,
    TfArg<String>? parent,
    TfArg<String>? name,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'account_id': accountId.encodeAs('id'),
           'structure_id': structureId.encodeAs('id'),
           'native_id': nativeId,
           'node_kind': nodeKind,
           'parent': ?parent,
           'name': ?name,
         },
       );

  static const String tfType =
      'cloudflare_zero_trust_cws_tenant_structure_node';

  @override
  Set<String> get sensitiveFields =>
      _cloudflareZeroTrustCwsTenantStructureNodeSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<CloudflareZeroTrustCwsTenantStructureNode>`.
  RefTo<CloudflareZeroTrustCwsTenantStructureNode> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `created_at` attribute.
  TfRef<String> get createdAt => TfRef.attribute<String>(this, 'created_at');

  /// Reference to `updated_at` attribute.
  TfRef<String> get updatedAt => TfRef.attribute<String>(this, 'updated_at');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `native_id` attribute.
  TfRef<String> get nativeId => TfRef.attribute<String>(this, 'native_id');

  /// Reference to `node_kind` attribute.
  TfRef<String> get nodeKind => TfRef.attribute<String>(this, 'node_kind');

  /// Reference to `parent` attribute.
  TfRef<String> get parent => TfRef.attribute<String>(this, 'parent');

  /// Reference to `structure_id` attribute.
  TfRef<String> get structureId =>
      TfRef.attribute<String>(this, 'structure_id');
}
