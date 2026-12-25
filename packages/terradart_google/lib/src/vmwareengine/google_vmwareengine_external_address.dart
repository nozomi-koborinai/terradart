// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../vmwareengine/google_vmwareengine_private_cloud.dart'
    show GoogleVmwareenginePrivateCloud;

/// Sensitive field paths for `google_vmwareengine_external_address`.
const Set<String> _googleVmwareengineExternalAddressSensitive = <String>{};

/// Factory wrapper for `google_vmwareengine_external_address`.
///
/// An allocated external IP address and its corresponding internal IP address
/// in a private cloud.
///
/// Google Cloud VMware Engine **external address** — public IP mapped to an
/// internal IP on a private cloud / network policy parent.
///
/// **Cost / apply:** No dedicated external-address SKU on VMware Engine
/// `C079-64FE-9109` after MCP `list_skus` (keyword External → 0). Requires
/// never_apply private-cloud family (node hours, e.g. SKU `00C9-4870-5751`
/// **$15.11/h**). Debt-only — **never** wire into apply-smoke.
///
/// Enable `vmwareengine.googleapis.com` via [GoogleProjectService] before
/// apply.
final class GoogleVmwareengineExternalAddress extends Resource {
  GoogleVmwareengineExternalAddress(
    super.localName, {
    required TfArg<String> name,
    required RefTo<GoogleVmwareenginePrivateCloud> parent,
    required TfArg<String> internalIp,
    TfArg<String>? description,
    TfArg<String>? deletionPolicy,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'name': name,
           'parent': parent.encodeAs('id'),
           'internal_ip': internalIp,
           'description': ?description,
           'deletion_policy': ?deletionPolicy,
         },
       );

  static const String tfType = 'google_vmwareengine_external_address';

  @override
  Set<String> get sensitiveFields =>
      _googleVmwareengineExternalAddressSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleVmwareengineExternalAddress>`.
  RefTo<GoogleVmwareengineExternalAddress> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `create_time` attribute.
  TfRef<String> get createTime => TfRef.attribute<String>(this, 'create_time');

  /// Reference to `external_ip` attribute.
  TfRef<String> get externalIp => TfRef.attribute<String>(this, 'external_ip');

  /// Reference to `state` attribute.
  TfRef<String> get state => TfRef.attribute<String>(this, 'state');

  /// Reference to `uid` attribute.
  TfRef<String> get uid => TfRef.attribute<String>(this, 'uid');

  /// Reference to `update_time` attribute.
  TfRef<String> get updateTime => TfRef.attribute<String>(this, 'update_time');

  /// Reference to `deletion_policy` attribute.
  TfRef<String> get deletionPolicy =>
      TfRef.attribute<String>(this, 'deletion_policy');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `internal_ip` attribute.
  TfRef<String> get internalIp => TfRef.attribute<String>(this, 'internal_ip');

  /// Reference to `parent` attribute.
  TfRef<String> get parent => TfRef.attribute<String>(this, 'parent');
}
