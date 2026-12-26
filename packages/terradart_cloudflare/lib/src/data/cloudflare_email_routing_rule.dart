// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../email/cloudflare_email_routing_rule.dart';
import '../zone/cloudflare_zone.dart' show CloudflareZone;

/// Sensitive field paths for `cloudflare_email_routing_rule`.
const Set<String> _cloudflareEmailRoutingRuleSensitive = <String>{};

/// Exactly one of `rule_identifier`, `filter` on `data.cloudflare_email_routing_rule`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.ruleIdentifier(...)`.
sealed class DataEmailRoutingRuleLookup {
  const DataEmailRoutingRuleLookup();

  /// Sets `rule_identifier`.
  const factory DataEmailRoutingRuleLookup.ruleIdentifier(
    TfArg<String> ruleIdentifier,
  ) = DataEmailRoutingRuleLookupRuleIdentifier;

  /// Sets `filter`.
  const factory DataEmailRoutingRuleLookup.filter(
    DataEmailRoutingRuleFilter filter,
  ) = DataEmailRoutingRuleLookupFilter;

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

/// The [DataEmailRoutingRuleLookup.ruleIdentifier] choice: sets `rule_identifier`.
final class DataEmailRoutingRuleLookupRuleIdentifier
    extends DataEmailRoutingRuleLookup {
  const DataEmailRoutingRuleLookupRuleIdentifier(this.ruleIdentifier);

  final TfArg<String> ruleIdentifier;

  @internal
  @override
  String get blockKey => 'rule_identifier';

  @internal
  @override
  Map<String, Object?> encode() => {
    'rule_identifier': ruleIdentifier.toTfJson(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'rule_identifier': ruleIdentifier};
}

/// The [DataEmailRoutingRuleLookup.filter] choice: sets `filter`.
final class DataEmailRoutingRuleLookupFilter
    extends DataEmailRoutingRuleLookup {
  const DataEmailRoutingRuleLookupFilter(this.filter);

  final DataEmailRoutingRuleFilter filter;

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
/// `cloudflare_email_routing_rule` (derived from provider schema).
@immutable
final class DataEmailRoutingRuleFilter {
  const DataEmailRoutingRuleFilter({this.enabled});

  final TfArg<bool>? enabled;

  @internal
  Map<String, Object?> encode() => {'enabled': ?enabled?.toTfJson()};
}

/// Factory wrapper for `cloudflare_email_routing_rule`.
///
/// Accepted Permissions
///
/// - `Email Routing Rules Read` - `Email Routing Rules Write`
final class DataCloudflareEmailRoutingRule extends Data {
  DataCloudflareEmailRoutingRule(
    super.localName, {
    required DataEmailRoutingRuleLookup lookup,
    RefTo<CloudflareZone>? zoneId,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {...lookup.argMap, 'zone_id': ?zoneId?.encodeAs('id')},
       );

  static const String tfType = 'cloudflare_email_routing_rule';

  @override
  Set<String> get sensitiveFields => _cloudflareEmailRoutingRuleSensitive;

  /// A reference to the `cloudflare_email_routing_rule` this data source reads, for
  /// arguments typed `RefTo<CloudflareEmailRoutingRule>`.
  RefTo<CloudflareEmailRoutingRule> get ref =>
      refAs<CloudflareEmailRoutingRule>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `enabled` attribute.
  TfRef<bool> get enabled => TfRef.attribute<bool>(this, 'enabled');

  /// Reference to `priority` attribute.
  TfRef<num> get priority => TfRef.attribute<num>(this, 'priority');

  /// Reference to `source` attribute.
  TfRef<String> get source => TfRef.attribute<String>(this, 'source');

  /// Reference to `tag` attribute.
  TfRef<String> get tag => TfRef.attribute<String>(this, 'tag');

  /// Reference to `rule_identifier` attribute.
  TfRef<String> get ruleIdentifier =>
      TfRef.attribute<String>(this, 'rule_identifier');

  /// Reference to `zone_id` attribute.
  TfRef<String> get zoneId => TfRef.attribute<String>(this, 'zone_id');
}
