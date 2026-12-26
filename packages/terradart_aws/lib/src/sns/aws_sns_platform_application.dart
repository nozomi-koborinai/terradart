// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../iam/aws_iam_role.dart' show AwsIamRole;
import '../sns/aws_sns_topic.dart' show AwsSnsTopic;

/// Sensitive field paths for `aws_sns_platform_application`.
const Set<String> _awsSnsPlatformApplicationSensitive = <String>{
  'platform_credential',
  'platform_principal',
};

/// Factory wrapper for `aws_sns_platform_application`.
final class AwsSnsPlatformApplication extends Resource {
  AwsSnsPlatformApplication(
    super.localName, {
    TfArg<String>? applePlatformBundleId,
    TfArg<String>? applePlatformTeamId,
    RefTo<AwsSnsTopic>? eventDeliveryFailureTopicArn,
    RefTo<AwsSnsTopic>? eventEndpointCreatedTopicArn,
    RefTo<AwsSnsTopic>? eventEndpointDeletedTopicArn,
    RefTo<AwsSnsTopic>? eventEndpointUpdatedTopicArn,
    RefTo<AwsIamRole>? failureFeedbackRoleArn,
    required TfArg<String> name,
    required TfArg<String> platform,
    required Sensitive<String> platformCredential,
    Sensitive<String>? platformPrincipal,
    TfArg<String>? region,
    RefTo<AwsIamRole>? successFeedbackRoleArn,
    TfArg<String>? successFeedbackSampleRate,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'apple_platform_bundle_id': ?applePlatformBundleId,
           'apple_platform_team_id': ?applePlatformTeamId,
           'event_delivery_failure_topic_arn': ?eventDeliveryFailureTopicArn
               ?.encodeAs('arn'),
           'event_endpoint_created_topic_arn': ?eventEndpointCreatedTopicArn
               ?.encodeAs('arn'),
           'event_endpoint_deleted_topic_arn': ?eventEndpointDeletedTopicArn
               ?.encodeAs('arn'),
           'event_endpoint_updated_topic_arn': ?eventEndpointUpdatedTopicArn
               ?.encodeAs('arn'),
           'failure_feedback_role_arn': ?failureFeedbackRoleArn?.encodeAs(
             'arn',
           ),
           'name': name,
           'platform': platform,
           'platform_credential': platformCredential,
           'platform_principal': ?platformPrincipal,
           'region': ?region,
           'success_feedback_role_arn': ?successFeedbackRoleArn?.encodeAs(
             'arn',
           ),
           'success_feedback_sample_rate': ?successFeedbackSampleRate,
         },
       );

  static const String tfType = 'aws_sns_platform_application';

  @override
  Set<String> get sensitiveFields => _awsSnsPlatformApplicationSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsSnsPlatformApplication>`.
  RefTo<AwsSnsPlatformApplication> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `apple_platform_bundle_id` attribute.
  TfRef<String> get applePlatformBundleId =>
      TfRef.attribute<String>(this, 'apple_platform_bundle_id');

  /// Reference to `apple_platform_team_id` attribute.
  TfRef<String> get applePlatformTeamId =>
      TfRef.attribute<String>(this, 'apple_platform_team_id');

  /// Reference to `event_delivery_failure_topic_arn` attribute.
  TfRef<String> get eventDeliveryFailureTopicArn =>
      TfRef.attribute<String>(this, 'event_delivery_failure_topic_arn');

  /// Reference to `event_endpoint_created_topic_arn` attribute.
  TfRef<String> get eventEndpointCreatedTopicArn =>
      TfRef.attribute<String>(this, 'event_endpoint_created_topic_arn');

  /// Reference to `event_endpoint_deleted_topic_arn` attribute.
  TfRef<String> get eventEndpointDeletedTopicArn =>
      TfRef.attribute<String>(this, 'event_endpoint_deleted_topic_arn');

  /// Reference to `event_endpoint_updated_topic_arn` attribute.
  TfRef<String> get eventEndpointUpdatedTopicArn =>
      TfRef.attribute<String>(this, 'event_endpoint_updated_topic_arn');

  /// Reference to `failure_feedback_role_arn` attribute.
  TfRef<String> get failureFeedbackRoleArn =>
      TfRef.attribute<String>(this, 'failure_feedback_role_arn');

  /// Reference to `platform` attribute.
  TfRef<String> get platform => TfRef.attribute<String>(this, 'platform');

  /// Reference to `platform_credential` attribute.
  TfRef<String> get platformCredential =>
      TfRef.attribute<String>(this, 'platform_credential');

  /// Reference to `platform_principal` attribute.
  TfRef<String> get platformPrincipal =>
      TfRef.attribute<String>(this, 'platform_principal');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `success_feedback_role_arn` attribute.
  TfRef<String> get successFeedbackRoleArn =>
      TfRef.attribute<String>(this, 'success_feedback_role_arn');

  /// Reference to `success_feedback_sample_rate` attribute.
  TfRef<String> get successFeedbackSampleRate =>
      TfRef.attribute<String>(this, 'success_feedback_sample_rate');
}
