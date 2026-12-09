// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
// ignore_for_file: prefer_relative_imports
import 'package:terradart_core/terradart_core.dart';
import '../rules/cloudflare_page_rule.dart';
import '../zone/cloudflare_zone.dart' show CloudflareZone;

/// Sensitive field paths for `cloudflare_page_rule`.
const Set<String> _cloudflarePageRuleSensitive = <String>{};

/// Factory wrapper for `cloudflare_page_rule`.
///
/// Accepted Permissions
///
/// - `Access: Apps Read` - `Access: Apps Revoke` - `Access: Apps Write` -
/// `Access: Apps and Policies Read` - `Access: Apps and Policies Revoke` -
/// `Access: Apps and Policies Write` - `Access: Mutual TLS Certificates Write`
/// - `Access: Organizations, Identity Providers, and Groups Write` - `Access:
/// Policies Read` - `Access: Policies Write` - `Account Abuse Protection PII
/// Read` - `Analytics Read` - `Apps Write` - `Cache Purge` - `DNS Read` - `DNS
/// Write` - `Firewall Services Read` - `Firewall Services Write` - `Load
/// Balancers Read` - `Load Balancers Write` - `Logs Read` - `Logs Write` -
/// `Observability Read` - `Observability Write` - `Page Rules Read` - `Page
/// Rules Write` - `Precursor Read` - `Precursor Write` - `Registrar Domains
/// Admin` - `Registrar Domains Read` - `Registrar Sandbox Domains Admin` -
/// `Registrar Sandbox Domains Read` - `SSL and Certificates Read` - `SSL and
/// Certificates Write` - `Stream Read` - `Stream Write` - `Trust and Safety
/// Read` - `Trust and Safety Write` - `Workers Admin` - `Workers Content
/// Read-Only` - `Workers Editor` - `Workers Metadata Read-Only` - `Workers
/// Routes Read` - `Workers Routes Write` - `Workers Scripts Read` - `Workers
/// Scripts Write` - `Zaraz Admin` - `Zaraz Edit` - `Zaraz Read` - `Zero Trust:
/// PII Read` - `Zone Read` - `Zone Security Center Insights Read` - `Zone
/// Security Center Insights Write` - `Zone Security Insights Partner Assets
/// Read` - `Zone Settings Read` - `Zone Settings Write` - `Zone Write`
final class DataCloudflarePageRule extends Data {
  static const String tfType = 'cloudflare_page_rule';

  DataCloudflarePageRule(
    super.localName, {
    required TfArg<String> pageruleId,
    RefTo<CloudflareZone>? zoneId,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'pagerule_id': pageruleId,
           'zone_id': ?zoneId?.encodeAs('id'),
         },
       );

  @override
  Set<String> get sensitiveFields => _cloudflarePageRuleSensitive;

  /// A reference to the `cloudflare_page_rule` this data source reads, for
  /// arguments typed `RefTo<CloudflarePageRule>`.
  RefTo<CloudflarePageRule> get ref =>
      RefTo.read(this); // ignore: invalid_use_of_internal_member

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `created_on` attribute.
  TfRef<String> get createdOn => TfRef.attribute<String>(this, 'created_on');

  /// Reference to `modified_on` attribute.
  TfRef<String> get modifiedOn => TfRef.attribute<String>(this, 'modified_on');

  /// Reference to `priority` attribute.
  TfRef<num> get priority => TfRef.attribute<num>(this, 'priority');

  /// Reference to `status` attribute.
  TfRef<String> get status => TfRef.attribute<String>(this, 'status');

  /// Reference to `pagerule_id` attribute.
  TfRef<String> get pageruleId => TfRef.attribute<String>(this, 'pagerule_id');

  /// Reference to `zone_id` attribute.
  TfRef<String> get zoneId => TfRef.attribute<String>(this, 'zone_id');
}
