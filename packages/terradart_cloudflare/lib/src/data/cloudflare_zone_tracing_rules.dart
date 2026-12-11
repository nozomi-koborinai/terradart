// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../zone/cloudflare_zone.dart' show CloudflareZone;
import '../zone/cloudflare_zone_tracing_rules.dart';

/// Sensitive field paths for `cloudflare_zone_tracing_rules`.
const Set<String> _cloudflareZoneTracingRulesSensitive = <String>{};

/// Factory wrapper for `cloudflare_zone_tracing_rules`.
///
/// Accepted Permissions
///
/// - `Zone Observability Read` - `Zone Observability Write`
final class DataCloudflareZoneTracingRules extends Data {
  DataCloudflareZoneTracingRules(
    super.localName, {
    required RefTo<CloudflareZone> zoneId,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(terraformType: tfType, argMap: {'zone_id': zoneId.encodeAs('id')});

  static const String tfType = 'cloudflare_zone_tracing_rules';

  @override
  Set<String> get sensitiveFields => _cloudflareZoneTracingRulesSensitive;

  /// A reference to the `cloudflare_zone_tracing_rules` this data source reads, for
  /// arguments typed `RefTo<CloudflareZoneTracingRules>`.
  RefTo<CloudflareZoneTracingRules> get ref =>
      refAs<CloudflareZoneTracingRules>();

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `zone_id` attribute.
  TfRef<String> get zoneId => TfRef.attribute<String>(this, 'zone_id');
}
