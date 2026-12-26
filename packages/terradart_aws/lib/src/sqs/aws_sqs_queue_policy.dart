// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../sqs/aws_sqs_queue.dart' show AwsSqsQueue;

/// Sensitive field paths for `aws_sqs_queue_policy`.
const Set<String> _awsSqsQueuePolicySensitive = <String>{};

/// Factory wrapper for `aws_sqs_queue_policy`.
final class AwsSqsQueuePolicy extends Resource {
  AwsSqsQueuePolicy(
    super.localName, {
    required TfArg<String> policy,
    required RefTo<AwsSqsQueue> queueUrl,
    TfArg<String>? region,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'policy': policy,
           'queue_url': queueUrl.encodeAs('id'),
           'region': ?region,
         },
       );

  static const String tfType = 'aws_sqs_queue_policy';

  @override
  Set<String> get sensitiveFields => _awsSqsQueuePolicySensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsSqsQueuePolicy>`.
  RefTo<AwsSqsQueuePolicy> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `policy` attribute.
  TfRef<String> get policy => TfRef.attribute<String>(this, 'policy');

  /// Reference to `queue_url` attribute.
  TfRef<String> get queueUrl => TfRef.attribute<String>(this, 'queue_url');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
