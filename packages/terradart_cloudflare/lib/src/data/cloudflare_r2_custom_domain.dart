// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;
import '../r2/cloudflare_r2_bucket.dart' show CloudflareR2Bucket;
import '../r2/cloudflare_r2_custom_domain.dart';

/// Sensitive field paths for `cloudflare_r2_custom_domain`.
const Set<String> _cloudflareR2CustomDomainSensitive = <String>{};

/// Factory wrapper for `cloudflare_r2_custom_domain`.
///
/// Accepted Permissions
///
/// - `AI Search Index Engine` - `Auto Rag Write Run Engine` - `Workers R2
/// Storage Metadata Read` - `Workers R2 Storage Read` - `Workers R2 Storage
/// Write`
final class DataCloudflareR2CustomDomain extends Data {
  DataCloudflareR2CustomDomain(
    super.localName, {
    required RefTo<CloudflareAccount> accountId,
    required RefTo<CloudflareR2Bucket> bucketName,
    required TfArg<String> domain,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'account_id': accountId.encodeAs('id'),
           'bucket_name': bucketName.encodeAs('name'),
           'domain': domain,
         },
       );

  static const String tfType = 'cloudflare_r2_custom_domain';

  @override
  Set<String> get sensitiveFields => _cloudflareR2CustomDomainSensitive;

  /// A reference to the `cloudflare_r2_custom_domain` this data source reads, for
  /// arguments typed `RefTo<CloudflareR2CustomDomain>`.
  RefTo<CloudflareR2CustomDomain> get ref => refAs<CloudflareR2CustomDomain>();

  /// Reference to `ciphers` attribute.
  TfRef<List<String>> get ciphers =>
      TfRef.attribute<List<String>>(this, 'ciphers');

  /// Reference to `enabled` attribute.
  TfRef<bool> get enabled => TfRef.attribute<bool>(this, 'enabled');

  /// Reference to `min_tls` attribute.
  TfRef<String> get minTls => TfRef.attribute<String>(this, 'min_tls');

  /// Reference to `zone_id` attribute.
  TfRef<String> get zoneId => TfRef.attribute<String>(this, 'zone_id');

  /// Reference to `zone_name` attribute.
  TfRef<String> get zoneName => TfRef.attribute<String>(this, 'zone_name');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `bucket_name` attribute.
  TfRef<String> get bucketName => TfRef.attribute<String>(this, 'bucket_name');

  /// Reference to `domain` attribute.
  TfRef<String> get domain => TfRef.attribute<String>(this, 'domain');
}
