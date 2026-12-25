// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../tags/google_tags_tag_key.dart' show GoogleTagsTagKey;
import '../tags/google_tags_tag_key_iam_policy.dart';

/// Sensitive field paths for `google_tags_tag_key_iam_policy`.
const Set<String> _googleTagsTagKeyIamPolicySensitive = <String>{};

/// Factory wrapper for `google_tags_tag_key_iam_policy`.
///
/// Read-only data source on the apply-excluded leftover path
/// (synth + `terraform validate` only). Do not apply.
final class DataGoogleTagsTagKeyIamPolicy extends Data {
  DataGoogleTagsTagKeyIamPolicy(
    super.localName, {
    required RefTo<GoogleTagsTagKey> tagKey,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {'tag_key': tagKey.encodeAs('name')},
       );

  static const String tfType = 'google_tags_tag_key_iam_policy';

  @override
  Set<String> get sensitiveFields => _googleTagsTagKeyIamPolicySensitive;

  /// A reference to the `google_tags_tag_key_iam_policy` this data source reads, for
  /// arguments typed `RefTo<GoogleTagsTagKeyIamPolicy>`.
  RefTo<GoogleTagsTagKeyIamPolicy> get ref =>
      refAs<GoogleTagsTagKeyIamPolicy>();

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `etag` attribute.
  TfRef<String> get etag => TfRef.attribute<String>(this, 'etag');

  /// Reference to `policy_data` attribute.
  TfRef<String> get policyData => TfRef.attribute<String>(this, 'policy_data');

  /// Reference to `tag_key` attribute.
  TfRef<String> get tagKey => TfRef.attribute<String>(this, 'tag_key');
}
