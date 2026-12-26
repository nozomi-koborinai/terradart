// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../container/google_gke_hub_scope.dart' show GoogleGkeHubScope;
import '../container/google_gke_hub_scope_iam_policy.dart';

/// Sensitive field paths for `google_gke_hub_scope_iam_policy`.
const Set<String> _googleGkeHubScopeIamPolicySensitive = <String>{};

/// Factory wrapper for `google_gke_hub_scope_iam_policy`.
///
/// Read-only data source on the apply-excluded leftover path
/// (synth + `terraform validate` only). Do not apply.
final class DataGoogleGkeHubScopeIamPolicy extends Data {
  DataGoogleGkeHubScopeIamPolicy(
    super.localName, {
    TfArg<String>? project,
    required RefTo<GoogleGkeHubScope> scopeId,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'project': ?project,
           'scope_id': scopeId.encodeAs('scope_id'),
         },
       );

  static const String tfType = 'google_gke_hub_scope_iam_policy';

  @override
  Set<String> get sensitiveFields => _googleGkeHubScopeIamPolicySensitive;

  /// A reference to the `google_gke_hub_scope_iam_policy` this data source reads, for
  /// arguments typed `RefTo<GoogleGkeHubScopeIamPolicy>`.
  RefTo<GoogleGkeHubScopeIamPolicy> get ref =>
      refAs<GoogleGkeHubScopeIamPolicy>();

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `etag` attribute.
  TfRef<String> get etag => TfRef.attribute<String>(this, 'etag');

  /// Reference to `policy_data` attribute.
  TfRef<String> get policyData => TfRef.attribute<String>(this, 'policy_data');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');

  /// Reference to `scope_id` attribute.
  TfRef<String> get scopeId => TfRef.attribute<String>(this, 'scope_id');
}
