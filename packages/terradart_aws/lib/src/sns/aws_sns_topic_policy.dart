// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../sns/aws_sns_topic.dart' show AwsSnsTopic;

/// Sensitive field paths for `aws_sns_topic_policy`.
const Set<String> _awsSnsTopicPolicySensitive = <String>{};

/// Factory wrapper for `aws_sns_topic_policy`.
final class AwsSnsTopicPolicy extends Resource {
  AwsSnsTopicPolicy(
    super.localName, {
    required RefTo<AwsSnsTopic> arn,
    required TfArg<String> policy,
    TfArg<String>? region,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'arn': arn.encodeAs('arn'),
           'policy': policy,
           'region': ?region,
         },
       );

  static const String tfType = 'aws_sns_topic_policy';

  @override
  Set<String> get sensitiveFields => _awsSnsTopicPolicySensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsSnsTopicPolicy>`.
  RefTo<AwsSnsTopicPolicy> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `owner` attribute.
  TfRef<String> get owner => TfRef.attribute<String>(this, 'owner');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `policy` attribute.
  TfRef<String> get policy => TfRef.attribute<String>(this, 'policy');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
