// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;
import '../queues/cloudflare_queue.dart' show CloudflareQueue;
import '../r2/cloudflare_r2_bucket.dart' show CloudflareR2Bucket;
import '../r2/cloudflare_r2_bucket_event_notification.dart';

/// Sensitive field paths for `cloudflare_r2_bucket_event_notification`.
const Set<String> _cloudflareR2BucketEventNotificationSensitive = <String>{};

/// Factory wrapper for `cloudflare_r2_bucket_event_notification`.
///
/// Accepted Permissions
///
/// - `AI Search Index Engine` - `Auto Rag Write Run Engine` - `Workers R2
/// Storage Metadata Read` - `Workers R2 Storage Read` - `Workers R2 Storage
/// Write`
final class DataCloudflareR2BucketEventNotification extends Data {
  DataCloudflareR2BucketEventNotification(
    super.localName, {
    required RefTo<CloudflareAccount> accountId,
    required RefTo<CloudflareR2Bucket> bucketName,
    required RefTo<CloudflareQueue> queueId,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'account_id': accountId.encodeAs('id'),
           'bucket_name': bucketName.encodeAs('name'),
           'queue_id': queueId.encodeAs('id'),
         },
       );

  static const String tfType = 'cloudflare_r2_bucket_event_notification';

  @override
  Set<String> get sensitiveFields =>
      _cloudflareR2BucketEventNotificationSensitive;

  /// A reference to the `cloudflare_r2_bucket_event_notification` this data source reads, for
  /// arguments typed `RefTo<CloudflareR2BucketEventNotification>`.
  RefTo<CloudflareR2BucketEventNotification> get ref =>
      refAs<CloudflareR2BucketEventNotification>();

  /// Reference to `queue_name` attribute.
  TfRef<String> get queueName => TfRef.attribute<String>(this, 'queue_name');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `bucket_name` attribute.
  TfRef<String> get bucketName => TfRef.attribute<String>(this, 'bucket_name');

  /// Reference to `queue_id` attribute.
  TfRef<String> get queueId => TfRef.attribute<String>(this, 'queue_id');
}
