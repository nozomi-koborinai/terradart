// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
// ignore_for_file: prefer_relative_imports
import 'package:terradart_core/terradart_core.dart';
import '../account/cloudflare_account.dart' show CloudflareAccount;

/// Sensitive field paths for `cloudflare_account_permission_group`.
const Set<String> _cloudflareAccountPermissionGroupSensitive = <String>{};

/// Factory wrapper for `cloudflare_account_permission_group`.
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
final class DataCloudflareAccountPermissionGroup extends Data {
  static const String tfType = 'cloudflare_account_permission_group';

  DataCloudflareAccountPermissionGroup(
    super.localName, {
    required RefTo<CloudflareAccount> accountId,
    required TfArg<String> permissionGroupId,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'account_id': accountId.encodeAs('id'),
           'permission_group_id': permissionGroupId,
         },
       );

  @override
  Set<String> get sensitiveFields => _cloudflareAccountPermissionGroupSensitive;

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `permission_group_id` attribute.
  TfRef<String> get permissionGroupId =>
      TfRef.attribute<String>(this, 'permission_group_id');
}
