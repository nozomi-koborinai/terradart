// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../discovery_engine/google_discovery_engine_search_engine.dart'
    show GoogleDiscoveryEngineSearchEngine;
import '../discovery_engine/google_discovery_engine_search_engine_iam_policy.dart';

/// Sensitive field paths for `google_discovery_engine_search_engine_iam_policy`.
const Set<String> _googleDiscoveryEngineSearchEngineIamPolicySensitive =
    <String>{};

/// Factory wrapper for `google_discovery_engine_search_engine_iam_policy`.
///
/// Read-only data source on the apply-excluded leftover path
/// (synth + `terraform validate` only). Do not apply.
final class DataGoogleDiscoveryEngineSearchEngineIamPolicy extends Data {
  DataGoogleDiscoveryEngineSearchEngineIamPolicy(
    super.localName, {
    required RefTo<GoogleDiscoveryEngineSearchEngine> collectionId,
    required RefTo<GoogleDiscoveryEngineSearchEngine> engineId,
    TfArg<String>? location,
    TfArg<String>? project,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'collection_id': collectionId.encodeAs('collection_id'),
           'engine_id': engineId.encodeAs('engine_id'),
           'location': ?location,
           'project': ?project,
         },
       );

  static const String tfType =
      'google_discovery_engine_search_engine_iam_policy';

  @override
  Set<String> get sensitiveFields =>
      _googleDiscoveryEngineSearchEngineIamPolicySensitive;

  /// A reference to the `google_discovery_engine_search_engine_iam_policy` this data source reads, for
  /// arguments typed `RefTo<GoogleDiscoveryEngineSearchEngineIamPolicy>`.
  RefTo<GoogleDiscoveryEngineSearchEngineIamPolicy> get ref =>
      refAs<GoogleDiscoveryEngineSearchEngineIamPolicy>();

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `etag` attribute.
  TfRef<String> get etag => TfRef.attribute<String>(this, 'etag');

  /// Reference to `policy_data` attribute.
  TfRef<String> get policyData => TfRef.attribute<String>(this, 'policy_data');

  /// Reference to `collection_id` attribute.
  TfRef<String> get collectionId =>
      TfRef.attribute<String>(this, 'collection_id');

  /// Reference to `engine_id` attribute.
  TfRef<String> get engineId => TfRef.attribute<String>(this, 'engine_id');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');
}
