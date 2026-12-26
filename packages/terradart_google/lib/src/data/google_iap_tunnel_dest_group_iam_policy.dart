// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../iap/google_iap_tunnel_dest_group.dart' show GoogleIapTunnelDestGroup;
import '../iap/google_iap_tunnel_dest_group_iam_policy.dart';

/// Sensitive field paths for `google_iap_tunnel_dest_group_iam_policy`.
const Set<String> _googleIapTunnelDestGroupIamPolicySensitive = <String>{};

/// Factory wrapper for `google_iap_tunnel_dest_group_iam_policy`.
///
/// Read-only data source on the apply-excluded leftover path
/// (synth + `terraform validate` only). Do not apply.
final class DataGoogleIapTunnelDestGroupIamPolicy extends Data {
  DataGoogleIapTunnelDestGroupIamPolicy(
    super.localName, {
    required RefTo<GoogleIapTunnelDestGroup> destGroup,
    TfArg<String>? project,
    TfArg<String>? region,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'dest_group': destGroup.encodeAs('group_name'),
           'project': ?project,
           'region': ?region,
         },
       );

  static const String tfType = 'google_iap_tunnel_dest_group_iam_policy';

  @override
  Set<String> get sensitiveFields =>
      _googleIapTunnelDestGroupIamPolicySensitive;

  /// A reference to the `google_iap_tunnel_dest_group_iam_policy` this data source reads, for
  /// arguments typed `RefTo<GoogleIapTunnelDestGroupIamPolicy>`.
  RefTo<GoogleIapTunnelDestGroupIamPolicy> get ref =>
      refAs<GoogleIapTunnelDestGroupIamPolicy>();

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `etag` attribute.
  TfRef<String> get etag => TfRef.attribute<String>(this, 'etag');

  /// Reference to `policy_data` attribute.
  TfRef<String> get policyData => TfRef.attribute<String>(this, 'policy_data');

  /// Reference to `dest_group` attribute.
  TfRef<String> get destGroup => TfRef.attribute<String>(this, 'dest_group');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
