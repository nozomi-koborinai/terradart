// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../resiliencehubv2/aws_resiliencehubv2_policy.dart'
    show AwsResiliencehubv2Policy;
import '../resiliencehubv2/aws_resiliencehubv2_system.dart'
    show AwsResiliencehubv2System;

/// Sensitive field paths for `aws_resiliencehubv2_user_journey`.
const Set<String> _awsResiliencehubv2UserJourneySensitive = <String>{};

/// Factory wrapper for `aws_resiliencehubv2_user_journey`.
final class AwsResiliencehubv2UserJourney extends Resource {
  AwsResiliencehubv2UserJourney(
    super.localName, {
    TfArg<String>? description,
    required TfArg<String> name,
    RefTo<AwsResiliencehubv2Policy>? policyArn,
    TfArg<String>? region,
    required RefTo<AwsResiliencehubv2System> systemArn,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'description': ?description,
           'name': name,
           'policy_arn': ?policyArn?.encodeAs('arn'),
           'region': ?region,
           'system_arn': systemArn.encodeAs('arn'),
         },
       );

  static const String tfType = 'aws_resiliencehubv2_user_journey';

  @override
  Set<String> get sensitiveFields => _awsResiliencehubv2UserJourneySensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsResiliencehubv2UserJourney>`.
  RefTo<AwsResiliencehubv2UserJourney> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `user_journey_id` attribute.
  TfRef<String> get userJourneyId =>
      TfRef.attribute<String>(this, 'user_journey_id');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `policy_arn` attribute.
  TfRef<String> get policyArn => TfRef.attribute<String>(this, 'policy_arn');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `system_arn` attribute.
  TfRef<String> get systemArn => TfRef.attribute<String>(this, 'system_arn');
}
