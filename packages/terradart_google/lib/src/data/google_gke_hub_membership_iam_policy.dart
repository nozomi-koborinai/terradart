// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../container/google_gke_hub_membership.dart'
    show GoogleGkeHubMembership;
import '../container/google_gke_hub_membership_iam_policy.dart';

/// Sensitive field paths for `google_gke_hub_membership_iam_policy`.
const Set<String> _googleGkeHubMembershipIamPolicySensitive = <String>{};

/// Factory wrapper for `google_gke_hub_membership_iam_policy`.
///
/// Read-only data source on the apply-excluded leftover path
/// (synth + `terraform validate` only). Do not apply.
final class DataGoogleGkeHubMembershipIamPolicy extends Data {
  DataGoogleGkeHubMembershipIamPolicy(
    super.localName, {
    TfArg<String>? location,
    required RefTo<GoogleGkeHubMembership> membershipId,
    TfArg<String>? project,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'location': ?location,
           'membership_id': membershipId.encodeAs('membership_id'),
           'project': ?project,
         },
       );

  static const String tfType = 'google_gke_hub_membership_iam_policy';

  @override
  Set<String> get sensitiveFields => _googleGkeHubMembershipIamPolicySensitive;

  /// A reference to the `google_gke_hub_membership_iam_policy` this data source reads, for
  /// arguments typed `RefTo<GoogleGkeHubMembershipIamPolicy>`.
  RefTo<GoogleGkeHubMembershipIamPolicy> get ref =>
      refAs<GoogleGkeHubMembershipIamPolicy>();

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `etag` attribute.
  TfRef<String> get etag => TfRef.attribute<String>(this, 'etag');

  /// Reference to `policy_data` attribute.
  TfRef<String> get policyData => TfRef.attribute<String>(this, 'policy_data');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `membership_id` attribute.
  TfRef<String> get membershipId =>
      TfRef.attribute<String>(this, 'membership_id');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');
}
