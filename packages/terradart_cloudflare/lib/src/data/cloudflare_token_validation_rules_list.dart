// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../zone/cloudflare_zone.dart' show CloudflareZone;

/// Sensitive field paths for `cloudflare_token_validation_rules_list`.
const Set<String> _cloudflareTokenValidationRulesListSensitive = <String>{};

/// Data Token Validation Rules List enum for `action`.
extension type const DataTokenValidationRulesListAction._(TfArg<String> _)
    implements TfArg<String> {
  DataTokenValidationRulesListAction.variable(String name)
    : this._(TfArg.variable(name));
  DataTokenValidationRulesListAction.expression(String template)
    : this._(TfArg.expression(template));
  const DataTokenValidationRulesListAction.arg(TfArg<String> arg) : this._(arg);

  static const log = DataTokenValidationRulesListAction._(TfArgLiteral('log'));
  static const block = DataTokenValidationRulesListAction._(
    TfArgLiteral('block'),
  );

  static const List<DataTokenValidationRulesListAction> values = [log, block];
}

/// Factory wrapper for `cloudflare_token_validation_rules_list`.
///
/// Accepted Permissions
///
/// - `Account API Gateway` - `Account API Gateway Read` - `Domain API Gateway`
/// - `Domain API Gateway Read`
final class DataCloudflareTokenValidationRulesList extends Data {
  DataCloudflareTokenValidationRulesList(
    super.localName, {
    DataTokenValidationRulesListAction? action,
    TfArg<bool>? enabled,
    TfArg<String>? host,
    TfArg<String>? hostname,
    TfArg<String>? id,
    TfArg<num>? maxItems,
    TfArg<String>? ruleId,
    TfArg<List<String>>? tokenConfiguration,
    RefTo<CloudflareZone>? zoneId,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'action': ?action,
           'enabled': ?enabled,
           'host': ?host,
           'hostname': ?hostname,
           'id': ?id,
           'max_items': ?maxItems,
           'rule_id': ?ruleId,
           'token_configuration': ?tokenConfiguration,
           'zone_id': ?zoneId?.encodeAs('id'),
         },
       );

  static const String tfType = 'cloudflare_token_validation_rules_list';

  @override
  Set<String> get sensitiveFields =>
      _cloudflareTokenValidationRulesListSensitive;

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `action` attribute.
  TfRef<String> get action => TfRef.attribute<String>(this, 'action');

  /// Reference to `enabled` attribute.
  TfRef<bool> get enabled => TfRef.attribute<bool>(this, 'enabled');

  /// Reference to `host` attribute.
  TfRef<String> get host => TfRef.attribute<String>(this, 'host');

  /// Reference to `hostname` attribute.
  TfRef<String> get hostname => TfRef.attribute<String>(this, 'hostname');

  /// Reference to `max_items` attribute.
  TfRef<num> get maxItems => TfRef.attribute<num>(this, 'max_items');

  /// Reference to `rule_id` attribute.
  TfRef<String> get ruleId => TfRef.attribute<String>(this, 'rule_id');

  /// Reference to `token_configuration` attribute.
  TfRef<List<String>> get tokenConfiguration =>
      TfRef.attribute<List<String>>(this, 'token_configuration');

  /// Reference to `zone_id` attribute.
  TfRef<String> get zoneId => TfRef.attribute<String>(this, 'zone_id');
}
