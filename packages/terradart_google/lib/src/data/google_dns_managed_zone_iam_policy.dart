// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../dns/google_dns_managed_zone.dart' show GoogleDnsManagedZone;
import '../dns/google_dns_managed_zone_iam_policy.dart';

/// Sensitive field paths for `google_dns_managed_zone_iam_policy`.
const Set<String> _googleDnsManagedZoneIamPolicySensitive = <String>{};

/// Factory wrapper for `google_dns_managed_zone_iam_policy`.
///
/// Read-only data source on the apply-excluded leftover path
/// (synth + `terraform validate` only). Do not apply.
final class DataGoogleDnsManagedZoneIamPolicy extends Data {
  DataGoogleDnsManagedZoneIamPolicy(
    super.localName, {
    required RefTo<GoogleDnsManagedZone> managedZone,
    TfArg<String>? project,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'managed_zone': managedZone.encodeAs('name'),
           'project': ?project,
         },
       );

  static const String tfType = 'google_dns_managed_zone_iam_policy';

  @override
  Set<String> get sensitiveFields => _googleDnsManagedZoneIamPolicySensitive;

  /// A reference to the `google_dns_managed_zone_iam_policy` this data source reads, for
  /// arguments typed `RefTo<GoogleDnsManagedZoneIamPolicy>`.
  RefTo<GoogleDnsManagedZoneIamPolicy> get ref =>
      refAs<GoogleDnsManagedZoneIamPolicy>();

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `etag` attribute.
  TfRef<String> get etag => TfRef.attribute<String>(this, 'etag');

  /// Reference to `policy_data` attribute.
  TfRef<String> get policyData => TfRef.attribute<String>(this, 'policy_data');

  /// Reference to `managed_zone` attribute.
  TfRef<String> get managedZone =>
      TfRef.attribute<String>(this, 'managed_zone');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');
}
