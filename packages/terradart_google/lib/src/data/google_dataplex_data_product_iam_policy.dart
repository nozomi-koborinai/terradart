// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../dataplex/google_dataplex_data_product.dart'
    show GoogleDataplexDataProduct;
import '../dataplex/google_dataplex_data_product_iam_policy.dart';

/// Sensitive field paths for `google_dataplex_data_product_iam_policy`.
const Set<String> _googleDataplexDataProductIamPolicySensitive = <String>{};

/// Factory wrapper for `google_dataplex_data_product_iam_policy`.
///
/// Read-only data source on the apply-excluded leftover path
/// (synth + `terraform validate` only). Do not apply.
final class DataGoogleDataplexDataProductIamPolicy extends Data {
  DataGoogleDataplexDataProductIamPolicy(
    super.localName, {
    required RefTo<GoogleDataplexDataProduct> dataProductId,
    TfArg<String>? location,
    TfArg<String>? project,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'data_product_id': dataProductId.encodeAs('data_product_id'),
           'location': ?location,
           'project': ?project,
         },
       );

  static const String tfType = 'google_dataplex_data_product_iam_policy';

  @override
  Set<String> get sensitiveFields =>
      _googleDataplexDataProductIamPolicySensitive;

  /// A reference to the `google_dataplex_data_product_iam_policy` this data source reads, for
  /// arguments typed `RefTo<GoogleDataplexDataProductIamPolicy>`.
  RefTo<GoogleDataplexDataProductIamPolicy> get ref =>
      refAs<GoogleDataplexDataProductIamPolicy>();

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `etag` attribute.
  TfRef<String> get etag => TfRef.attribute<String>(this, 'etag');

  /// Reference to `policy_data` attribute.
  TfRef<String> get policyData => TfRef.attribute<String>(this, 'policy_data');

  /// Reference to `data_product_id` attribute.
  TfRef<String> get dataProductId =>
      TfRef.attribute<String>(this, 'data_product_id');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');
}
