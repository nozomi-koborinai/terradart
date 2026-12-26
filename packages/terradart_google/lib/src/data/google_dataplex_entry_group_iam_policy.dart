// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../dataplex/google_dataplex_entry_group.dart'
    show GoogleDataplexEntryGroup;
import '../dataplex/google_dataplex_entry_group_iam_policy.dart';

/// Sensitive field paths for `google_dataplex_entry_group_iam_policy`.
const Set<String> _googleDataplexEntryGroupIamPolicySensitive = <String>{};

/// Factory wrapper for `google_dataplex_entry_group_iam_policy`.
///
/// Read-only data source on the apply-excluded leftover path
/// (synth + `terraform validate` only). Do not apply.
final class DataGoogleDataplexEntryGroupIamPolicy extends Data {
  DataGoogleDataplexEntryGroupIamPolicy(
    super.localName, {
    required RefTo<GoogleDataplexEntryGroup> entryGroupId,
    TfArg<String>? location,
    TfArg<String>? project,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'entry_group_id': entryGroupId.encodeAs('entry_group_id'),
           'location': ?location,
           'project': ?project,
         },
       );

  static const String tfType = 'google_dataplex_entry_group_iam_policy';

  @override
  Set<String> get sensitiveFields =>
      _googleDataplexEntryGroupIamPolicySensitive;

  /// A reference to the `google_dataplex_entry_group_iam_policy` this data source reads, for
  /// arguments typed `RefTo<GoogleDataplexEntryGroupIamPolicy>`.
  RefTo<GoogleDataplexEntryGroupIamPolicy> get ref =>
      refAs<GoogleDataplexEntryGroupIamPolicy>();

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `etag` attribute.
  TfRef<String> get etag => TfRef.attribute<String>(this, 'etag');

  /// Reference to `policy_data` attribute.
  TfRef<String> get policyData => TfRef.attribute<String>(this, 'policy_data');

  /// Reference to `entry_group_id` attribute.
  TfRef<String> get entryGroupId =>
      TfRef.attribute<String>(this, 'entry_group_id');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');
}
