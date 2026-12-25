// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../pubsub/google_pubsub_subscription.dart'
    show GooglePubsubSubscription;
import '../pubsub/google_pubsub_subscription_iam_policy.dart';

/// Sensitive field paths for `google_pubsub_subscription_iam_policy`.
const Set<String> _googlePubsubSubscriptionIamPolicySensitive = <String>{};

/// Factory wrapper for `google_pubsub_subscription_iam_policy`.
///
/// Read-only data source on the apply-excluded leftover path
/// (synth + `terraform validate` only). Do not apply.
final class DataGooglePubsubSubscriptionIamPolicy extends Data {
  DataGooglePubsubSubscriptionIamPolicy(
    super.localName, {
    TfArg<String>? project,
    required RefTo<GooglePubsubSubscription> subscription,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'project': ?project,
           'subscription': subscription.encodeAs('id'),
         },
       );

  static const String tfType = 'google_pubsub_subscription_iam_policy';

  @override
  Set<String> get sensitiveFields =>
      _googlePubsubSubscriptionIamPolicySensitive;

  /// A reference to the `google_pubsub_subscription_iam_policy` this data source reads, for
  /// arguments typed `RefTo<GooglePubsubSubscriptionIamPolicy>`.
  RefTo<GooglePubsubSubscriptionIamPolicy> get ref =>
      refAs<GooglePubsubSubscriptionIamPolicy>();

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `etag` attribute.
  TfRef<String> get etag => TfRef.attribute<String>(this, 'etag');

  /// Reference to `policy_data` attribute.
  TfRef<String> get policyData => TfRef.attribute<String>(this, 'policy_data');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');

  /// Reference to `subscription` attribute.
  TfRef<String> get subscription =>
      TfRef.attribute<String>(this, 'subscription');
}
