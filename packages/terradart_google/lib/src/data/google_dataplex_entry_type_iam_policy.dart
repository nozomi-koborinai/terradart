// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../dataplex/google_dataplex_entry_type.dart'
    show GoogleDataplexEntryType;
import '../dataplex/google_dataplex_entry_type_iam_policy.dart';

/// Sensitive field paths for `google_dataplex_entry_type_iam_policy`.
const Set<String> _googleDataplexEntryTypeIamPolicySensitive = <String>{};

/// Factory wrapper for `google_dataplex_entry_type_iam_policy`.
///
/// Read-only data source on the apply-excluded leftover path
/// (synth + `terraform validate` only). Do not apply.
final class DataGoogleDataplexEntryTypeIamPolicy extends Data {
  DataGoogleDataplexEntryTypeIamPolicy(
    super.localName, {
    required RefTo<GoogleDataplexEntryType> entryTypeId,
    TfArg<String>? location,
    TfArg<String>? project,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'entry_type_id': entryTypeId.encodeAs('entry_type_id'),
           'location': ?location,
           'project': ?project,
         },
       );

  static const String tfType = 'google_dataplex_entry_type_iam_policy';

  @override
  Set<String> get sensitiveFields => _googleDataplexEntryTypeIamPolicySensitive;

  /// A reference to the `google_dataplex_entry_type_iam_policy` this data source reads, for
  /// arguments typed `RefTo<GoogleDataplexEntryTypeIamPolicy>`.
  RefTo<GoogleDataplexEntryTypeIamPolicy> get ref =>
      refAs<GoogleDataplexEntryTypeIamPolicy>();

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `etag` attribute.
  TfRef<String> get etag => TfRef.attribute<String>(this, 'etag');

  /// Reference to `policy_data` attribute.
  TfRef<String> get policyData => TfRef.attribute<String>(this, 'policy_data');

  /// Reference to `entry_type_id` attribute.
  TfRef<String> get entryTypeId =>
      TfRef.attribute<String>(this, 'entry_type_id');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');
}
