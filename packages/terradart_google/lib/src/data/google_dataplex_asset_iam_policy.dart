// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../dataplex/google_dataplex_asset.dart' show GoogleDataplexAsset;
import '../dataplex/google_dataplex_asset_iam_policy.dart';

/// Sensitive field paths for `google_dataplex_asset_iam_policy`.
const Set<String> _googleDataplexAssetIamPolicySensitive = <String>{};

/// Factory wrapper for `google_dataplex_asset_iam_policy`.
///
/// Read-only data source on the apply-excluded leftover path
/// (synth + `terraform validate` only). Do not apply.
final class DataGoogleDataplexAssetIamPolicy extends Data {
  DataGoogleDataplexAssetIamPolicy(
    super.localName, {
    required RefTo<GoogleDataplexAsset> asset,
    required TfArg<String> dataplexZone,
    required TfArg<String> lake,
    TfArg<String>? location,
    TfArg<String>? project,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'asset': asset.encodeAs('name'),
           'dataplex_zone': dataplexZone,
           'lake': lake,
           'location': ?location,
           'project': ?project,
         },
       );

  static const String tfType = 'google_dataplex_asset_iam_policy';

  @override
  Set<String> get sensitiveFields => _googleDataplexAssetIamPolicySensitive;

  /// A reference to the `google_dataplex_asset_iam_policy` this data source reads, for
  /// arguments typed `RefTo<GoogleDataplexAssetIamPolicy>`.
  RefTo<GoogleDataplexAssetIamPolicy> get ref =>
      refAs<GoogleDataplexAssetIamPolicy>();

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `etag` attribute.
  TfRef<String> get etag => TfRef.attribute<String>(this, 'etag');

  /// Reference to `policy_data` attribute.
  TfRef<String> get policyData => TfRef.attribute<String>(this, 'policy_data');

  /// Reference to `asset` attribute.
  TfRef<String> get asset => TfRef.attribute<String>(this, 'asset');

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
