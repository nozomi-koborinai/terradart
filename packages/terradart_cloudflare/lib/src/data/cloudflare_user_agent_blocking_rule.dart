// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../security/cloudflare_user_agent_blocking_rule.dart';
import '../zone/cloudflare_zone.dart' show CloudflareZone;

/// Sensitive field paths for `cloudflare_user_agent_blocking_rule`.
const Set<String> _cloudflareUserAgentBlockingRuleSensitive = <String>{};

/// Exactly one of `ua_rule_id`, `filter` on `data.cloudflare_user_agent_blocking_rule`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.uaRuleId(...)`.
sealed class DataUserAgentBlockingRuleLookup {
  const DataUserAgentBlockingRuleLookup();

  /// Sets `ua_rule_id`.
  const factory DataUserAgentBlockingRuleLookup.uaRuleId(
    TfArg<String> uaRuleId,
  ) = DataUserAgentBlockingRuleLookupUaRuleId;

  /// Sets `filter`.
  const factory DataUserAgentBlockingRuleLookup.filter(
    DataUserAgentBlockingRuleFilter filter,
  ) = DataUserAgentBlockingRuleLookupFilter;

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

/// The [DataUserAgentBlockingRuleLookup.uaRuleId] choice: sets `ua_rule_id`.
final class DataUserAgentBlockingRuleLookupUaRuleId
    extends DataUserAgentBlockingRuleLookup {
  const DataUserAgentBlockingRuleLookupUaRuleId(this.uaRuleId);

  final TfArg<String> uaRuleId;

  @internal
  @override
  String get blockKey => 'ua_rule_id';

  @internal
  @override
  Map<String, Object?> encode() => {'ua_rule_id': uaRuleId.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'ua_rule_id': uaRuleId};
}

/// The [DataUserAgentBlockingRuleLookup.filter] choice: sets `filter`.
final class DataUserAgentBlockingRuleLookupFilter
    extends DataUserAgentBlockingRuleLookup {
  const DataUserAgentBlockingRuleLookupFilter(this.filter);

  final DataUserAgentBlockingRuleFilter filter;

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
/// `cloudflare_user_agent_blocking_rule` (derived from provider schema).
@immutable
final class DataUserAgentBlockingRuleFilter {
  const DataUserAgentBlockingRuleFilter({
    this.description,
    this.paused,
    this.userAgent,
  });

  final TfArg<String>? description;

  final TfArg<bool>? paused;

  final TfArg<String>? userAgent;

  @internal
  Map<String, Object?> encode() => {
    'description': ?description?.toTfJson(),
    'paused': ?paused?.toTfJson(),
    'user_agent': ?userAgent?.toTfJson(),
  };
}

/// Factory wrapper for `cloudflare_user_agent_blocking_rule`.
///
/// Accepted Permissions
///
/// - `Firewall Services Read` - `Firewall Services Write`
final class DataCloudflareUserAgentBlockingRule extends Data {
  DataCloudflareUserAgentBlockingRule(
    super.localName, {
    required DataUserAgentBlockingRuleLookup lookup,
    RefTo<CloudflareZone>? zoneId,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {...lookup.argMap, 'zone_id': ?zoneId?.encodeAs('id')},
       );

  static const String tfType = 'cloudflare_user_agent_blocking_rule';

  @override
  Set<String> get sensitiveFields => _cloudflareUserAgentBlockingRuleSensitive;

  /// A reference to the `cloudflare_user_agent_blocking_rule` this data source reads, for
  /// arguments typed `RefTo<CloudflareUserAgentBlockingRule>`.
  RefTo<CloudflareUserAgentBlockingRule> get ref =>
      refAs<CloudflareUserAgentBlockingRule>();

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `mode` attribute.
  TfRef<String> get mode => TfRef.attribute<String>(this, 'mode');

  /// Reference to `paused` attribute.
  TfRef<bool> get paused => TfRef.attribute<bool>(this, 'paused');

  /// Reference to `ua_rule_id` attribute.
  TfRef<String> get uaRuleId => TfRef.attribute<String>(this, 'ua_rule_id');

  /// Reference to `zone_id` attribute.
  TfRef<String> get zoneId => TfRef.attribute<String>(this, 'zone_id');
}
