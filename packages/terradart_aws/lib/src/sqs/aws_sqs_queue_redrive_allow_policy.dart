// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../sqs/aws_sqs_queue.dart' show AwsSqsQueue;

/// Sensitive field paths for `aws_sqs_queue_redrive_allow_policy`.
const Set<String> _awsSqsQueueRedriveAllowPolicySensitive = <String>{};

/// Factory wrapper for `aws_sqs_queue_redrive_allow_policy`.
final class AwsSqsQueueRedriveAllowPolicy extends Resource {
  AwsSqsQueueRedriveAllowPolicy(
    super.localName, {
    required RefTo<AwsSqsQueue> queueUrl,
    required TfArg<String> redriveAllowPolicy,
    TfArg<String>? region,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'queue_url': queueUrl.encodeAs('id'),
           'redrive_allow_policy': redriveAllowPolicy,
           'region': ?region,
         },
       );

  static const String tfType = 'aws_sqs_queue_redrive_allow_policy';

  @override
  Set<String> get sensitiveFields => _awsSqsQueueRedriveAllowPolicySensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsSqsQueueRedriveAllowPolicy>`.
  RefTo<AwsSqsQueueRedriveAllowPolicy> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `queue_url` attribute.
  TfRef<String> get queueUrl => TfRef.attribute<String>(this, 'queue_url');

  /// Reference to `redrive_allow_policy` attribute.
  TfRef<String> get redriveAllowPolicy =>
      TfRef.attribute<String>(this, 'redrive_allow_policy');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
