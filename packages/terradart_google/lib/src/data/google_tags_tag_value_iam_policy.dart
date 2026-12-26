// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../tags/google_tags_tag_value.dart' show GoogleTagsTagValue;
import '../tags/google_tags_tag_value_iam_policy.dart';

/// Sensitive field paths for `google_tags_tag_value_iam_policy`.
const Set<String> _googleTagsTagValueIamPolicySensitive = <String>{};

/// Factory wrapper for `google_tags_tag_value_iam_policy`.
///
/// Read-only data source on the apply-excluded leftover path
/// (synth + `terraform validate` only). Do not apply.
final class DataGoogleTagsTagValueIamPolicy extends Data {
  DataGoogleTagsTagValueIamPolicy(
    super.localName, {
    required RefTo<GoogleTagsTagValue> tagValue,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {'tag_value': tagValue.encodeAs('name')},
       );

  static const String tfType = 'google_tags_tag_value_iam_policy';

  @override
  Set<String> get sensitiveFields => _googleTagsTagValueIamPolicySensitive;

  /// A reference to the `google_tags_tag_value_iam_policy` this data source reads, for
  /// arguments typed `RefTo<GoogleTagsTagValueIamPolicy>`.
  RefTo<GoogleTagsTagValueIamPolicy> get ref =>
      refAs<GoogleTagsTagValueIamPolicy>();

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `etag` attribute.
  TfRef<String> get etag => TfRef.attribute<String>(this, 'etag');

  /// Reference to `policy_data` attribute.
  TfRef<String> get policyData => TfRef.attribute<String>(this, 'policy_data');

  /// Reference to `tag_value` attribute.
  TfRef<String> get tagValue => TfRef.attribute<String>(this, 'tag_value');
}
