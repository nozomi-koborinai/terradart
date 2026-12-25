// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../dataplex/google_dataplex_datascan.dart' show GoogleDataplexDatascan;

/// Sensitive field paths for `google_dataplex_data_quality_rules`.
const Set<String> _googleDataplexDataQualityRulesSensitive = <String>{};

/// Factory wrapper for `google_dataplex_data_quality_rules`.
///
/// Read-only data source on the apply-excluded leftover path
/// (synth + `terraform validate` only). Do not apply.
final class DataGoogleDataplexDataQualityRules extends Data {
  DataGoogleDataplexDataQualityRules(
    super.localName, {
    required RefTo<GoogleDataplexDatascan> dataScanId,
    TfArg<String>? location,
    TfArg<String>? project,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'data_scan_id': dataScanId.encodeAs('data_scan_id'),
           'location': ?location,
           'project': ?project,
         },
       );

  static const String tfType = 'google_dataplex_data_quality_rules';

  @override
  Set<String> get sensitiveFields => _googleDataplexDataQualityRulesSensitive;

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `rules` attribute.
  TfRef<List<Map<String, Object?>>> get rules =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'rules');

  /// Reference to `data_scan_id` attribute.
  TfRef<String> get dataScanId => TfRef.attribute<String>(this, 'data_scan_id');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');
}
