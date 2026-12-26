// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;
import '../r2/cloudflare_r2_bucket.dart' show CloudflareR2Bucket;
import '../r2/cloudflare_r2_bucket_lifecycle.dart';

/// Sensitive field paths for `cloudflare_r2_bucket_lifecycle`.
const Set<String> _cloudflareR2BucketLifecycleSensitive = <String>{};

/// Factory wrapper for `cloudflare_r2_bucket_lifecycle`.
final class DataCloudflareR2BucketLifecycle extends Data {
  DataCloudflareR2BucketLifecycle(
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

  static const String tfType = 'cloudflare_r2_bucket_lifecycle';

  @override
  Set<String> get sensitiveFields => _cloudflareR2BucketLifecycleSensitive;

  /// A reference to the `cloudflare_r2_bucket_lifecycle` this data source reads, for
  /// arguments typed `RefTo<CloudflareR2BucketLifecycle>`.
  RefTo<CloudflareR2BucketLifecycle> get ref =>
      refAs<CloudflareR2BucketLifecycle>();

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `bucket_name` attribute.
  TfRef<String> get bucketName => TfRef.attribute<String>(this, 'bucket_name');
}
