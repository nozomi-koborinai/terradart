// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../dataplex/google_dataplex_zone.dart' show GoogleDataplexZone;
import '../dataplex/google_dataplex_zone_iam_policy.dart';

/// Sensitive field paths for `google_dataplex_zone_iam_policy`.
const Set<String> _googleDataplexZoneIamPolicySensitive = <String>{};

/// Factory wrapper for `google_dataplex_zone_iam_policy`.
///
/// Read-only data source on the apply-excluded leftover path
/// (synth + `terraform validate` only). Do not apply.
final class DataGoogleDataplexZoneIamPolicy extends Data {
  DataGoogleDataplexZoneIamPolicy(
    super.localName, {
    required RefTo<GoogleDataplexZone> dataplexZone,
    required TfArg<String> lake,
    TfArg<String>? location,
    TfArg<String>? project,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'dataplex_zone': dataplexZone.encodeAs('name'),
           'lake': lake,
           'location': ?location,
           'project': ?project,
         },
       );

  static const String tfType = 'google_dataplex_zone_iam_policy';

  @override
  Set<String> get sensitiveFields => _googleDataplexZoneIamPolicySensitive;

  /// A reference to the `google_dataplex_zone_iam_policy` this data source reads, for
  /// arguments typed `RefTo<GoogleDataplexZoneIamPolicy>`.
  RefTo<GoogleDataplexZoneIamPolicy> get ref =>
      refAs<GoogleDataplexZoneIamPolicy>();

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `etag` attribute.
  TfRef<String> get etag => TfRef.attribute<String>(this, 'etag');

  /// Reference to `policy_data` attribute.
  TfRef<String> get policyData => TfRef.attribute<String>(this, 'policy_data');

  /// Reference to `dataplex_zone` attribute.
  TfRef<String> get dataplexZone =>
      TfRef.attribute<String>(this, 'dataplex_zone');

  /// Reference to `lake` attribute.
  TfRef<String> get lake => TfRef.attribute<String>(this, 'lake');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');
}
