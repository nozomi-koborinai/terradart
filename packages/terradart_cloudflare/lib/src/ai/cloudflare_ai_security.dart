// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../zone/cloudflare_zone.dart' show CloudflareZone;

/// Sensitive field paths for `cloudflare_ai_security`.
const Set<String> _cloudflareAiSecuritySensitive = <String>{};

/// Factory wrapper for `cloudflare_ai_security`.
///
/// AI Security for Apps on a zone. Destroying this resource only drops it from
/// Terraform state: the zone keeps its last [enabled] value.
final class CloudflareAiSecurity extends Resource {
  CloudflareAiSecurity(
    super.localName, {
    required RefTo<CloudflareZone> zoneId,
    TfArg<bool>? enabled,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {'zone_id': zoneId.encodeAs('id'), 'enabled': ?enabled},
       );

  static const String tfType = 'cloudflare_ai_security';

  @override
  Set<String> get sensitiveFields => _cloudflareAiSecuritySensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<CloudflareAiSecurity>`.
  RefTo<CloudflareAiSecurity> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `enabled` attribute.
  TfRef<bool> get enabled => TfRef.attribute<bool>(this, 'enabled');

  /// Reference to `zone_id` attribute.
  TfRef<String> get zoneId => TfRef.attribute<String>(this, 'zone_id');
}
