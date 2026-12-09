// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
// ignore_for_file: prefer_relative_imports
import 'package:terradart_core/terradart_core.dart';
import '../queues/cloudflare_queue.dart';
import '../account/cloudflare_account.dart' show CloudflareAccount;

/// Sensitive field paths for `cloudflare_queue`.
const Set<String> _cloudflareQueueSensitive = <String>{};

/// Factory wrapper for `cloudflare_queue`.
///
/// Accepted Permissions
///
/// - `Queues Metadata Read` - `Queues Read` - `Queues Write` - `Workers Admin`
/// - `Workers Content Read-Only` - `Workers Editor` - `Workers Metadata
/// Read-Only` - `Workers Scripts Read` - `Workers Scripts Write`
final class DataCloudflareQueue extends Data {
  static const String tfType = 'cloudflare_queue';

  DataCloudflareQueue(
    super.localName, {
    RefTo<CloudflareAccount>? accountId,
    required TfArg<String> queueId,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'account_id': ?accountId?.encodeAs('id'),
           'queue_id': queueId,
         },
       );

  @override
  Set<String> get sensitiveFields => _cloudflareQueueSensitive;

  /// A reference to the `cloudflare_queue` this data source reads, for
  /// arguments typed `RefTo<CloudflareQueue>`.
  RefTo<CloudflareQueue> get ref =>
      RefTo.read(this); // ignore: invalid_use_of_internal_member

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `consumers_total_count` attribute.
  TfRef<num> get consumersTotalCount =>
      TfRef.attribute<num>(this, 'consumers_total_count');

  /// Reference to `created_on` attribute.
  TfRef<String> get createdOn => TfRef.attribute<String>(this, 'created_on');

  /// Reference to `jurisdiction` attribute.
  TfRef<String> get jurisdiction =>
      TfRef.attribute<String>(this, 'jurisdiction');

  /// Reference to `modified_on` attribute.
  TfRef<String> get modifiedOn => TfRef.attribute<String>(this, 'modified_on');

  /// Reference to `producers_total_count` attribute.
  TfRef<num> get producersTotalCount =>
      TfRef.attribute<num>(this, 'producers_total_count');

  /// Reference to `queue_name` attribute.
  TfRef<String> get queueName => TfRef.attribute<String>(this, 'queue_name');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `queue_id` attribute.
  TfRef<String> get queueId => TfRef.attribute<String>(this, 'queue_id');
}
