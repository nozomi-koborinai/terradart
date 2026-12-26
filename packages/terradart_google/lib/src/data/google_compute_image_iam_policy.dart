// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../compute/google_compute_image.dart' show GoogleComputeImage;
import '../compute/google_compute_image_iam_policy.dart';

/// Sensitive field paths for `google_compute_image_iam_policy`.
const Set<String> _googleComputeImageIamPolicySensitive = <String>{};

/// Factory wrapper for `google_compute_image_iam_policy`.
///
/// Read-only data source on the apply-excluded leftover path
/// (synth + `terraform validate` only). Do not apply.
final class DataGoogleComputeImageIamPolicy extends Data {
  DataGoogleComputeImageIamPolicy(
    super.localName, {
    required RefTo<GoogleComputeImage> image,
    TfArg<String>? project,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {'image': image.encodeAs('name'), 'project': ?project},
       );

  static const String tfType = 'google_compute_image_iam_policy';

  @override
  Set<String> get sensitiveFields => _googleComputeImageIamPolicySensitive;

  /// A reference to the `google_compute_image_iam_policy` this data source reads, for
  /// arguments typed `RefTo<GoogleComputeImageIamPolicy>`.
  RefTo<GoogleComputeImageIamPolicy> get ref =>
      refAs<GoogleComputeImageIamPolicy>();

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `etag` attribute.
  TfRef<String> get etag => TfRef.attribute<String>(this, 'etag');

  /// Reference to `policy_data` attribute.
  TfRef<String> get policyData => TfRef.attribute<String>(this, 'policy_data');

  /// Reference to `image` attribute.
  TfRef<String> get image => TfRef.attribute<String>(this, 'image');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');
}
