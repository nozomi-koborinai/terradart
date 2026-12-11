// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../monetization/cloudflare_monetization_rules.dart';
import '../zone/cloudflare_zone.dart' show CloudflareZone;

/// Sensitive field paths for `cloudflare_monetization_rules`.
const Set<String> _cloudflareMonetizationRulesSensitive = <String>{};

/// Factory wrapper for `cloudflare_monetization_rules`.
final class DataCloudflareMonetizationRules extends Data {
  DataCloudflareMonetizationRules(
    super.localName, {
    required RefTo<CloudflareZone> zoneId,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(terraformType: tfType, argMap: {'zone_id': zoneId.encodeAs('id')});

  static const String tfType = 'cloudflare_monetization_rules';

  @override
  Set<String> get sensitiveFields => _cloudflareMonetizationRulesSensitive;

  /// A reference to the `cloudflare_monetization_rules` this data source reads, for
  /// arguments typed `RefTo<CloudflareMonetizationRules>`.
  RefTo<CloudflareMonetizationRules> get ref =>
      refAs<CloudflareMonetizationRules>();

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `zone_id` attribute.
  TfRef<String> get zoneId => TfRef.attribute<String>(this, 'zone_id');
}
