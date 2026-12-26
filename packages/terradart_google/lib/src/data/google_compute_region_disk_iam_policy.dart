// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../compute/google_compute_region_disk.dart'
    show GoogleComputeRegionDisk;
import '../compute/google_compute_region_disk_iam_policy.dart';

/// Sensitive field paths for `google_compute_region_disk_iam_policy`.
const Set<String> _googleComputeRegionDiskIamPolicySensitive = <String>{};

/// Factory wrapper for `google_compute_region_disk_iam_policy`.
///
/// Read-only data source on the apply-excluded leftover path
/// (synth + `terraform validate` only). Do not apply.
final class DataGoogleComputeRegionDiskIamPolicy extends Data {
  DataGoogleComputeRegionDiskIamPolicy(
    super.localName, {
    required RefTo<GoogleComputeRegionDisk> name,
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

  static const String tfType = 'google_compute_region_disk_iam_policy';

  @override
  Set<String> get sensitiveFields => _googleComputeRegionDiskIamPolicySensitive;

  /// A reference to the `google_compute_region_disk_iam_policy` this data source reads, for
  /// arguments typed `RefTo<GoogleComputeRegionDiskIamPolicy>`.
  RefTo<GoogleComputeRegionDiskIamPolicy> get ref =>
      refAs<GoogleComputeRegionDiskIamPolicy>();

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
