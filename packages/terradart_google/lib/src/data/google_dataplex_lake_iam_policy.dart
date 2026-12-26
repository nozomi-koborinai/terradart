// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../dataplex/google_dataplex_lake.dart' show GoogleDataplexLake;
import '../dataplex/google_dataplex_lake_iam_policy.dart';

/// Sensitive field paths for `google_dataplex_lake_iam_policy`.
const Set<String> _googleDataplexLakeIamPolicySensitive = <String>{};

/// Factory wrapper for `google_dataplex_lake_iam_policy`.
///
/// Read-only data source on the apply-excluded leftover path
/// (synth + `terraform validate` only). Do not apply.
final class DataGoogleDataplexLakeIamPolicy extends Data {
  DataGoogleDataplexLakeIamPolicy(
    super.localName, {
    required RefTo<GoogleDataplexLake> lake,
    TfArg<String>? location,
    TfArg<String>? project,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'lake': lake.encodeAs('name'),
           'location': ?location,
           'project': ?project,
         },
       );

  static const String tfType = 'google_dataplex_lake_iam_policy';

  @override
  Set<String> get sensitiveFields => _googleDataplexLakeIamPolicySensitive;

  /// A reference to the `google_dataplex_lake_iam_policy` this data source reads, for
  /// arguments typed `RefTo<GoogleDataplexLakeIamPolicy>`.
  RefTo<GoogleDataplexLakeIamPolicy> get ref =>
      refAs<GoogleDataplexLakeIamPolicy>();

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `etag` attribute.
  TfRef<String> get etag => TfRef.attribute<String>(this, 'etag');

  /// Reference to `policy_data` attribute.
  TfRef<String> get policyData => TfRef.attribute<String>(this, 'policy_data');

  /// Reference to `lake` attribute.
  TfRef<String> get lake => TfRef.attribute<String>(this, 'lake');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');
}
