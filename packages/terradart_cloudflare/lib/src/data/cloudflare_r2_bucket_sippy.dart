// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;
import '../r2/cloudflare_r2_bucket.dart' show CloudflareR2Bucket;
import '../r2/cloudflare_r2_bucket_sippy.dart';

/// Sensitive field paths for `cloudflare_r2_bucket_sippy`.
const Set<String> _cloudflareR2BucketSippySensitive = <String>{};

/// Factory wrapper for `cloudflare_r2_bucket_sippy`.
final class DataCloudflareR2BucketSippy extends Data {
  DataCloudflareR2BucketSippy(
    super.localName, {
    required RefTo<CloudflareAccount> accountId,
    required RefTo<CloudflareR2Bucket> bucketName,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'account_id': accountId.encodeAs('id'),
           'bucket_name': bucketName.encodeAs('name'),
         },
       );

  static const String tfType = 'cloudflare_r2_bucket_sippy';

  @override
  Set<String> get sensitiveFields => _cloudflareR2BucketSippySensitive;

  /// A reference to the `cloudflare_r2_bucket_sippy` this data source reads, for
  /// arguments typed `RefTo<CloudflareR2BucketSippy>`.
  RefTo<CloudflareR2BucketSippy> get ref => refAs<CloudflareR2BucketSippy>();

  /// Reference to `enabled` attribute.
  TfRef<bool> get enabled => TfRef.attribute<bool>(this, 'enabled');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `bucket_name` attribute.
  TfRef<String> get bucketName => TfRef.attribute<String>(this, 'bucket_name');
}
