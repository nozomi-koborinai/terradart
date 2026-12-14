// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;

/// Sensitive field paths for `cloudflare_account_permission_groups`.
const Set<String> _cloudflareAccountPermissionGroupsSensitive = <String>{};

/// Factory wrapper for `cloudflare_account_permission_groups`.
///
/// Accepted Permissions
///
/// - `AI Search Index Engine` - `Account Abuse Protection PII Read` - `Account
/// Firewall Access Rules Read` - `Account Firewall Access Rules Write` -
/// `Account Security Center Insights Read` - `Account Security Center Insights
/// Write` - `Account Security Insights Partner Integrations Read` - `Account
/// Security Insights Partner Integrations Write` - `Account Settings Read` -
/// `Account Settings Write` - `Auto Rag Write Run Engine` - `Billing Read` -
/// `Billing Write` - `DDoS Botnet Feed Read` - `DDoS Botnet Feed Write` - `DDoS
/// Protection Read` - `DDoS Protection Write` - `DNS Firewall Read` - `DNS
/// Firewall Write` - `DNS View Read` - `DNS View Write` - `Load Balancers
/// Account Read` - `Load Balancers Account Write` - `Load Balancing: Monitors
/// and Pools Read` - `Load Balancing: Monitors and Pools Write` -
/// `Observability Read` - `Observability Write` - `SCIM Provisioning` - `Trust
/// and Safety Read` - `Trust and Safety Write` - `Workers Admin` - `Workers
/// Content Read-Only` - `Workers Editor` - `Workers KV Storage Read` - `Workers
/// KV Storage Write` - `Workers Metadata Read-Only` - `Workers R2 Storage
/// Metadata Read` - `Workers R2 Storage Read` - `Workers R2 Storage Write` -
/// `Workers Scripts Read` - `Workers Scripts Write` - `Workers Tail Read` -
/// `Zero Trust: PII Read`
final class DataCloudflareAccountPermissionGroups extends Data {
  DataCloudflareAccountPermissionGroups(
    super.localName, {
    RefTo<CloudflareAccount>? accountId,
    TfArg<String>? id,
    TfArg<String>? label,
    TfArg<num>? maxItems,
    TfArg<String>? name,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'account_id': ?accountId?.encodeAs('id'),
           'id': ?id,
           'label': ?label,
           'max_items': ?maxItems,
           'name': ?name,
         },
       );

  static const String tfType = 'cloudflare_account_permission_groups';

  @override
  Set<String> get sensitiveFields =>
      _cloudflareAccountPermissionGroupsSensitive;

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `label` attribute.
  TfRef<String> get label => TfRef.attribute<String>(this, 'label');

  /// Reference to `max_items` attribute.
  TfRef<num> get maxItems => TfRef.attribute<num>(this, 'max_items');
}
