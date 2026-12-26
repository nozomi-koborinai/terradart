// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../api_shield/cloudflare_token_validation_rules.dart';
import '../zone/cloudflare_zone.dart' show CloudflareZone;

/// Sensitive field paths for `cloudflare_token_validation_rules`.
const Set<String> _cloudflareTokenValidationRulesSensitive = <String>{};

/// Exactly one of `rule_id`, `filter` on `data.cloudflare_token_validation_rules`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.ruleId(...)`.
sealed class DataTokenValidationRulesLookup {
  const DataTokenValidationRulesLookup();

  /// Sets `rule_id`.
  const factory DataTokenValidationRulesLookup.ruleId(TfArg<String> ruleId) =
      DataTokenValidationRulesLookupRuleId;

  /// Sets `filter`.
  const factory DataTokenValidationRulesLookup.filter(
    DataTokenValidationRulesFilter filter,
  ) = DataTokenValidationRulesLookupFilter;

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

/// The [DataTokenValidationRulesLookup.ruleId] choice: sets `rule_id`.
final class DataTokenValidationRulesLookupRuleId
    extends DataTokenValidationRulesLookup {
  const DataTokenValidationRulesLookupRuleId(this.ruleId);

  final TfArg<String> ruleId;

  @internal
  @override
  String get blockKey => 'rule_id';

  @internal
  @override
  Map<String, Object?> encode() => {'rule_id': ruleId.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'rule_id': ruleId};
}

/// The [DataTokenValidationRulesLookup.filter] choice: sets `filter`.
final class DataTokenValidationRulesLookupFilter
    extends DataTokenValidationRulesLookup {
  const DataTokenValidationRulesLookupFilter(this.filter);

  final DataTokenValidationRulesFilter filter;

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
/// `cloudflare_token_validation_rules` (derived from provider schema).
@immutable
final class DataTokenValidationRulesFilter {
  const DataTokenValidationRulesFilter({
    this.action,
    this.enabled,
    this.host,
    this.hostname,
    this.id,
    this.tokenConfiguration,
  });

  final DataTokenValidationRulesFilterAction? action;

  final TfArg<bool>? enabled;

  final TfArg<String>? host;

  final TfArg<String>? hostname;

  final TfArg<String>? id;

  final TfArg<List<String>>? tokenConfiguration;

  @internal
  Map<String, Object?> encode() => {
    'action': ?action?.toTfJson(),
    'enabled': ?enabled?.toTfJson(),
    'host': ?host?.toTfJson(),
    'hostname': ?hostname?.toTfJson(),
    'id': ?id?.toTfJson(),
    'token_configuration': ?tokenConfiguration?.toTfJson(),
  };
}

/// `action` — derived from the provider schema description.
extension type const DataTokenValidationRulesFilterAction._(TfArg<String> _)
    implements TfArg<String> {
  DataTokenValidationRulesFilterAction.variable(String name)
    : this._(TfArg.variable(name));
  DataTokenValidationRulesFilterAction.expression(String template)
    : this._(TfArg.expression(template));
  const DataTokenValidationRulesFilterAction.arg(TfArg<String> arg)
    : this._(arg);

  static const log = DataTokenValidationRulesFilterAction._(
    TfArgLiteral('log'),
  );
  static const block = DataTokenValidationRulesFilterAction._(
    TfArgLiteral('block'),
  );

  static const List<DataTokenValidationRulesFilterAction> values = [log, block];
}

/// Factory wrapper for `cloudflare_token_validation_rules`.
///
/// Accepted Permissions
///
/// - `Account API Gateway` - `Account API Gateway Read` - `Domain API Gateway`
/// - `Domain API Gateway Read`
final class DataCloudflareTokenValidationRules extends Data {
  DataCloudflareTokenValidationRules(
    super.localName, {
    required DataTokenValidationRulesLookup lookup,
    RefTo<CloudflareZone>? zoneId,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {...lookup.argMap, 'zone_id': ?zoneId?.encodeAs('id')},
       );

  static const String tfType = 'cloudflare_token_validation_rules';

  @override
  Set<String> get sensitiveFields => _cloudflareTokenValidationRulesSensitive;

  /// A reference to the `cloudflare_token_validation_rules` this data source reads, for
  /// arguments typed `RefTo<CloudflareTokenValidationRules>`.
  RefTo<CloudflareTokenValidationRules> get ref =>
      refAs<CloudflareTokenValidationRules>();

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `action` attribute.
  TfRef<String> get action => TfRef.attribute<String>(this, 'action');

  /// Reference to `created_at` attribute.
  TfRef<String> get createdAt => TfRef.attribute<String>(this, 'created_at');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `enabled` attribute.
  TfRef<bool> get enabled => TfRef.attribute<bool>(this, 'enabled');

  /// Reference to `expression` attribute.
  TfRef<String> get expression => TfRef.attribute<String>(this, 'expression');

  /// Reference to `last_updated` attribute.
  TfRef<String> get lastUpdated =>
      TfRef.attribute<String>(this, 'last_updated');

  /// Reference to `title` attribute.
  TfRef<String> get title => TfRef.attribute<String>(this, 'title');

  /// Reference to `rule_id` attribute.
  TfRef<String> get ruleId => TfRef.attribute<String>(this, 'rule_id');

  /// Reference to `zone_id` attribute.
  TfRef<String> get zoneId => TfRef.attribute<String>(this, 'zone_id');
}
