// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;
import '../queues/cloudflare_queue.dart' show CloudflareQueue;
import '../queues/cloudflare_queue_consumer.dart';

/// Sensitive field paths for `cloudflare_queue_consumer`.
const Set<String> _cloudflareQueueConsumerSensitive = <String>{};

/// Factory wrapper for `cloudflare_queue_consumer`.
///
/// Accepted Permissions
///
/// - `Queues Metadata Read` - `Queues Read` - `Queues Write` - `Workers Admin`
/// - `Workers Content Read-Only` - `Workers Editor` - `Workers Metadata
/// Read-Only` - `Workers Scripts Read` - `Workers Scripts Write`
final class DataCloudflareQueueConsumer extends Data {
  DataCloudflareQueueConsumer(
    super.localName, {
    required RefTo<CloudflareAccount> accountId,
    required TfArg<String> consumerId,
    required RefTo<CloudflareQueue> queueId,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'account_id': accountId.encodeAs('id'),
           'consumer_id': consumerId,
           'queue_id': queueId.encodeAs('id'),
         },
       );

  static const String tfType = 'cloudflare_queue_consumer';

  @override
  Set<String> get sensitiveFields => _cloudflareQueueConsumerSensitive;

  /// A reference to the `cloudflare_queue_consumer` this data source reads, for
  /// arguments typed `RefTo<CloudflareQueueConsumer>`.
  RefTo<CloudflareQueueConsumer> get ref => refAs<CloudflareQueueConsumer>();

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `created_on` attribute.
  TfRef<String> get createdOn => TfRef.attribute<String>(this, 'created_on');

  /// Reference to `dead_letter_queue` attribute.
  TfRef<String> get deadLetterQueue =>
      TfRef.attribute<String>(this, 'dead_letter_queue');

  /// Reference to `queue_name` attribute.
  TfRef<String> get queueName => TfRef.attribute<String>(this, 'queue_name');

  /// Reference to `script_name` attribute.
  TfRef<String> get scriptName => TfRef.attribute<String>(this, 'script_name');

  /// Reference to `type` attribute.
  TfRef<String> get type => TfRef.attribute<String>(this, 'type');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `consumer_id` attribute.
  TfRef<String> get consumerId => TfRef.attribute<String>(this, 'consumer_id');

  /// Reference to `queue_id` attribute.
  TfRef<String> get queueId => TfRef.attribute<String>(this, 'queue_id');
}
