// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../design/google_design_center_space.dart' show GoogleDesignCenterSpace;
import '../design/google_design_center_space_iam_policy.dart';

/// Sensitive field paths for `google_design_center_space_iam_policy`.
const Set<String> _googleDesignCenterSpaceIamPolicySensitive = <String>{};

/// Factory wrapper for `google_design_center_space_iam_policy`.
///
/// Read-only data source on the apply-excluded leftover path
/// (synth + `terraform validate` only). Do not apply.
final class DataGoogleDesignCenterSpaceIamPolicy extends Data {
  DataGoogleDesignCenterSpaceIamPolicy(
    super.localName, {
    TfArg<String>? location,
    TfArg<String>? project,
    required RefTo<GoogleDesignCenterSpace> spaceId,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'location': ?location,
           'project': ?project,
           'space_id': spaceId.encodeAs('space_id'),
         },
       );

  static const String tfType = 'google_design_center_space_iam_policy';

  @override
  Set<String> get sensitiveFields => _googleDesignCenterSpaceIamPolicySensitive;

  /// A reference to the `google_design_center_space_iam_policy` this data source reads, for
  /// arguments typed `RefTo<GoogleDesignCenterSpaceIamPolicy>`.
  RefTo<GoogleDesignCenterSpaceIamPolicy> get ref =>
      refAs<GoogleDesignCenterSpaceIamPolicy>();

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `etag` attribute.
  TfRef<String> get etag => TfRef.attribute<String>(this, 'etag');

  /// Reference to `policy_data` attribute.
  TfRef<String> get policyData => TfRef.attribute<String>(this, 'policy_data');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');

  /// Reference to `space_id` attribute.
  TfRef<String> get spaceId => TfRef.attribute<String>(this, 'space_id');
}
