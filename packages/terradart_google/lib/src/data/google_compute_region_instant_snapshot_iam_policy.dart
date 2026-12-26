// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../compute/google_compute_region_instant_snapshot.dart'
    show GoogleComputeRegionInstantSnapshot;
import '../compute/google_compute_region_instant_snapshot_iam_policy.dart';

/// Sensitive field paths for `google_compute_region_instant_snapshot_iam_policy`.
const Set<String> _googleComputeRegionInstantSnapshotIamPolicySensitive =
    <String>{};

/// Factory wrapper for `google_compute_region_instant_snapshot_iam_policy`.
///
/// Read-only data source on the apply-excluded leftover path
/// (synth + `terraform validate` only). Do not apply.
final class DataGoogleComputeRegionInstantSnapshotIamPolicy extends Data {
  DataGoogleComputeRegionInstantSnapshotIamPolicy(
    super.localName, {
    required RefTo<GoogleComputeRegionInstantSnapshot> name,
    TfArg<String>? project,
    TfArg<String>? region,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'name': name.encodeAs('name'),
           'project': ?project,
           'region': ?region,
         },
       );

  static const String tfType =
      'google_compute_region_instant_snapshot_iam_policy';

  @override
  Set<String> get sensitiveFields =>
      _googleComputeRegionInstantSnapshotIamPolicySensitive;

  /// A reference to the `google_compute_region_instant_snapshot_iam_policy` this data source reads, for
  /// arguments typed `RefTo<GoogleComputeRegionInstantSnapshotIamPolicy>`.
  RefTo<GoogleComputeRegionInstantSnapshotIamPolicy> get ref =>
      refAs<GoogleComputeRegionInstantSnapshotIamPolicy>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `etag` attribute.
  TfRef<String> get etag => TfRef.attribute<String>(this, 'etag');

  /// Reference to `policy_data` attribute.
  TfRef<String> get policyData => TfRef.attribute<String>(this, 'policy_data');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
