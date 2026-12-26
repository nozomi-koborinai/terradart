// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../compute/google_compute_instance.dart' show GoogleComputeInstance;
import '../iap/google_iap_tunnel_instance_iam_policy.dart';

/// Sensitive field paths for `google_iap_tunnel_instance_iam_policy`.
const Set<String> _googleIapTunnelInstanceIamPolicySensitive = <String>{};

/// Factory wrapper for `google_iap_tunnel_instance_iam_policy`.
///
/// Read-only data source on the apply-excluded leftover path
/// (synth + `terraform validate` only). Do not apply.
final class DataGoogleIapTunnelInstanceIamPolicy extends Data {
  DataGoogleIapTunnelInstanceIamPolicy(
    super.localName, {
    required RefTo<GoogleComputeInstance> instance,
    TfArg<String>? project,
    TfArg<String>? zone,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'instance': instance.encodeAs('name'),
           'project': ?project,
           'zone': ?zone,
         },
       );

  static const String tfType = 'google_iap_tunnel_instance_iam_policy';

  @override
  Set<String> get sensitiveFields => _googleIapTunnelInstanceIamPolicySensitive;

  /// A reference to the `google_iap_tunnel_instance_iam_policy` this data source reads, for
  /// arguments typed `RefTo<GoogleIapTunnelInstanceIamPolicy>`.
  RefTo<GoogleIapTunnelInstanceIamPolicy> get ref =>
      refAs<GoogleIapTunnelInstanceIamPolicy>();

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `etag` attribute.
  TfRef<String> get etag => TfRef.attribute<String>(this, 'etag');

  /// Reference to `policy_data` attribute.
  TfRef<String> get policyData => TfRef.attribute<String>(this, 'policy_data');

  /// Reference to `instance` attribute.
  TfRef<String> get instance => TfRef.attribute<String>(this, 'instance');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');

  /// Reference to `zone` attribute.
  TfRef<String> get zone => TfRef.attribute<String>(this, 'zone');
}
