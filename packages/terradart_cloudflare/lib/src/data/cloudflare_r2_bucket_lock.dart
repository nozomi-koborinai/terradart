// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;
import '../r2/cloudflare_r2_bucket.dart' show CloudflareR2Bucket;
import '../r2/cloudflare_r2_bucket_lock.dart';

/// Sensitive field paths for `cloudflare_r2_bucket_lock`.
const Set<String> _cloudflareR2BucketLockSensitive = <String>{};

/// Factory wrapper for `cloudflare_r2_bucket_lock`.
final class DataCloudflareR2BucketLock extends Data {
  DataCloudflareR2BucketLock(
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

  static const String tfType = 'cloudflare_r2_bucket_lock';

  @override
  Set<String> get sensitiveFields => _cloudflareR2BucketLockSensitive;

  /// A reference to the `cloudflare_r2_bucket_lock` this data source reads, for
  /// arguments typed `RefTo<CloudflareR2BucketLock>`.
  RefTo<CloudflareR2BucketLock> get ref => refAs<CloudflareR2BucketLock>();

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `bucket_name` attribute.
  TfRef<String> get bucketName => TfRef.attribute<String>(this, 'bucket_name');
}
