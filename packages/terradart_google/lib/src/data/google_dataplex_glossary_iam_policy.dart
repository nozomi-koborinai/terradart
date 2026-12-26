// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../dataplex/google_dataplex_glossary.dart' show GoogleDataplexGlossary;
import '../dataplex/google_dataplex_glossary_iam_policy.dart';

/// Sensitive field paths for `google_dataplex_glossary_iam_policy`.
const Set<String> _googleDataplexGlossaryIamPolicySensitive = <String>{};

/// Factory wrapper for `google_dataplex_glossary_iam_policy`.
///
/// Read-only data source on the apply-excluded leftover path
/// (synth + `terraform validate` only). Do not apply.
final class DataGoogleDataplexGlossaryIamPolicy extends Data {
  DataGoogleDataplexGlossaryIamPolicy(
    super.localName, {
    required RefTo<GoogleDataplexGlossary> glossaryId,
    TfArg<String>? location,
    TfArg<String>? project,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'glossary_id': glossaryId.encodeAs('glossary_id'),
           'location': ?location,
           'project': ?project,
         },
       );

  static const String tfType = 'google_dataplex_glossary_iam_policy';

  @override
  Set<String> get sensitiveFields => _googleDataplexGlossaryIamPolicySensitive;

  /// A reference to the `google_dataplex_glossary_iam_policy` this data source reads, for
  /// arguments typed `RefTo<GoogleDataplexGlossaryIamPolicy>`.
  RefTo<GoogleDataplexGlossaryIamPolicy> get ref =>
      refAs<GoogleDataplexGlossaryIamPolicy>();

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `etag` attribute.
  TfRef<String> get etag => TfRef.attribute<String>(this, 'etag');

  /// Reference to `policy_data` attribute.
  TfRef<String> get policyData => TfRef.attribute<String>(this, 'policy_data');

  /// Reference to `glossary_id` attribute.
  TfRef<String> get glossaryId => TfRef.attribute<String>(this, 'glossary_id');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');
}
