// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../compute/google_compute_snapshot.dart' show GoogleComputeSnapshot;
import '../compute/google_compute_snapshot_iam_policy.dart';

/// Sensitive field paths for `google_compute_snapshot_iam_policy`.
const Set<String> _googleComputeSnapshotIamPolicySensitive = <String>{};

/// Factory wrapper for `google_compute_snapshot_iam_policy`.
///
/// Read-only data source on the apply-excluded leftover path
/// (synth + `terraform validate` only). Do not apply.
final class DataGoogleComputeSnapshotIamPolicy extends Data {
  DataGoogleComputeSnapshotIamPolicy(
    super.localName, {
    required RefTo<GoogleComputeSnapshot> name,
    TfArg<String>? project,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {'name': name.encodeAs('name'), 'project': ?project},
       );

  static const String tfType = 'google_compute_snapshot_iam_policy';

  @override
  Set<String> get sensitiveFields => _googleComputeSnapshotIamPolicySensitive;

  /// A reference to the `google_compute_snapshot_iam_policy` this data source reads, for
  /// arguments typed `RefTo<GoogleComputeSnapshotIamPolicy>`.
  RefTo<GoogleComputeSnapshotIamPolicy> get ref =>
      refAs<GoogleComputeSnapshotIamPolicy>();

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
}
