// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;
import '../rules/cloudflare_ruleset.dart';
import '../zone/cloudflare_zone.dart' show CloudflareZone;

/// Sensitive field paths for `cloudflare_ruleset`.
const Set<String> _cloudflareRulesetSensitive = <String>{};

/// Exactly one of `account_id`, `zone_id` on `data.cloudflare_ruleset`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.accountId(...)`.
sealed class DataRulesetScope {
  const DataRulesetScope();

  /// Sets `account_id`.
  const factory DataRulesetScope.accountId(RefTo<CloudflareAccount> accountId) =
      DataRulesetScopeAccountId;

  /// Sets `zone_id`.
  const factory DataRulesetScope.zoneId(RefTo<CloudflareZone> zoneId) =
      DataRulesetScopeZoneId;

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

/// The [DataRulesetScope.accountId] choice: sets `account_id`.
final class DataRulesetScopeAccountId extends DataRulesetScope {
  const DataRulesetScopeAccountId(this.accountId);

  final RefTo<CloudflareAccount> accountId;

  @internal
  @override
  String get blockKey => 'account_id';

  @internal
  @override
  Map<String, Object?> encode() => {
    'account_id': accountId.encodeAs('id').toTfJson(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'account_id': accountId.encodeAs('id'),
  };
}

/// The [DataRulesetScope.zoneId] choice: sets `zone_id`.
final class DataRulesetScopeZoneId extends DataRulesetScope {
  const DataRulesetScopeZoneId(this.zoneId);

  final RefTo<CloudflareZone> zoneId;

  @internal
  @override
  String get blockKey => 'zone_id';

  @internal
  @override
  Map<String, Object?> encode() => {
    'zone_id': zoneId.encodeAs('id').toTfJson(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'zone_id': zoneId.encodeAs('id')};
}

/// Exactly one of `id`, `ruleset_id` on `data.cloudflare_ruleset`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.id(...)`.
sealed class DataRulesetLookup {
  const DataRulesetLookup();

  /// Sets `id`.
  const factory DataRulesetLookup.id(TfArg<String> id) = DataRulesetLookupId;

  /// Sets `ruleset_id`.
  const factory DataRulesetLookup.rulesetId(TfArg<String> rulesetId) =
      DataRulesetLookupRulesetId;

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

/// The [DataRulesetLookup.id] choice: sets `id`.
final class DataRulesetLookupId extends DataRulesetLookup {
  const DataRulesetLookupId(this.id);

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

/// The [DataRulesetLookup.rulesetId] choice: sets `ruleset_id`.
final class DataRulesetLookupRulesetId extends DataRulesetLookup {
  const DataRulesetLookupRulesetId(this.rulesetId);

  final TfArg<String> rulesetId;

  @internal
  @override
  String get blockKey => 'ruleset_id';

  @internal
  @override
  Map<String, Object?> encode() => {'ruleset_id': rulesetId.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'ruleset_id': rulesetId};
}

/// Factory wrapper for `cloudflare_ruleset`.
final class DataCloudflareRuleset extends Data {
  DataCloudflareRuleset(
    super.localName, {
    required DataRulesetScope scope,
    required DataRulesetLookup lookup,
    TfArg<bool>? includeRules,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           ...scope.argMap,
           ...lookup.argMap,
           'include_rules': ?includeRules,
         },
       );

  static const String tfType = 'cloudflare_ruleset';

  @override
  Set<String> get sensitiveFields => _cloudflareRulesetSensitive;

  /// A reference to the `cloudflare_ruleset` this data source reads, for
  /// arguments typed `RefTo<CloudflareRuleset>`.
  RefTo<CloudflareRuleset> get ref => refAs<CloudflareRuleset>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `kind` attribute.
  TfRef<String> get kindAttr => TfRef.attribute<String>(this, 'kind');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `last_updated` attribute.
  TfRef<String> get lastUpdated =>
      TfRef.attribute<String>(this, 'last_updated');

  /// Reference to `phase` attribute.
  TfRef<String> get phase => TfRef.attribute<String>(this, 'phase');

  /// Reference to `version` attribute.
  TfRef<String> get version => TfRef.attribute<String>(this, 'version');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `include_rules` attribute.
  TfRef<bool> get includeRules => TfRef.attribute<bool>(this, 'include_rules');

  /// Reference to `ruleset_id` attribute.
  TfRef<String> get rulesetId => TfRef.attribute<String>(this, 'ruleset_id');

  /// Reference to `zone_id` attribute.
  TfRef<String> get zoneId => TfRef.attribute<String>(this, 'zone_id');
}
