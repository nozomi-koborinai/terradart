// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../zone/cloudflare_zone.dart' show CloudflareZone;

/// Sensitive field paths for `cloudflare_firewall_rules`.
const Set<String> _cloudflareFirewallRulesSensitive = <String>{};

/// Factory wrapper for `cloudflare_firewall_rules`.
///
/// Accepted Permissions
///
/// - `Firewall Services Read` - `Firewall Services Write`
final class DataCloudflareFirewallRules extends Data {
  DataCloudflareFirewallRules(
    super.localName, {
    TfArg<String>? action,
    TfArg<String>? description,
    TfArg<String>? id,
    TfArg<num>? maxItems,
    TfArg<bool>? paused,
    RefTo<CloudflareZone>? zoneId,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'action': ?action,
           'description': ?description,
           'id': ?id,
           'max_items': ?maxItems,
           'paused': ?paused,
           'zone_id': ?zoneId?.encodeAs('id'),
         },
       );

  static const String tfType = 'cloudflare_firewall_rules';

  @override
  Set<String> get sensitiveFields => _cloudflareFirewallRulesSensitive;

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `action` attribute.
  TfRef<String> get action => TfRef.attribute<String>(this, 'action');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `max_items` attribute.
  TfRef<num> get maxItems => TfRef.attribute<num>(this, 'max_items');

  /// Reference to `paused` attribute.
  TfRef<bool> get paused => TfRef.attribute<bool>(this, 'paused');

  /// Reference to `zone_id` attribute.
  TfRef<String> get zoneId => TfRef.attribute<String>(this, 'zone_id');
}
