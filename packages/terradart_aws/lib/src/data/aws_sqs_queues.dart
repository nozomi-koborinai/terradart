// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../sqs/aws_sqs_queue.dart' show AwsSqsQueue;

/// Sensitive field paths for `aws_sqs_queues`.
const Set<String> _awsSqsQueuesSensitive = <String>{};

/// Factory wrapper for `aws_sqs_queues`.
final class DataAwsSqsQueues extends Data {
  DataAwsSqsQueues(
    super.localName, {
    RefTo<AwsSqsQueue>? queueNamePrefix,
    TfArg<String>? region,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'queue_name_prefix': ?queueNamePrefix?.encodeAs('name'),
           'region': ?region,
         },
       );

  static const String tfType = 'aws_sqs_queues';

  @override
  Set<String> get sensitiveFields => _awsSqsQueuesSensitive;

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `queue_urls` attribute.
  TfRef<List<String>> get queueUrls =>
      TfRef.attribute<List<String>>(this, 'queue_urls');

  /// Reference to `queue_name_prefix` attribute.
  TfRef<String> get queueNamePrefix =>
      TfRef.attribute<String>(this, 'queue_name_prefix');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
