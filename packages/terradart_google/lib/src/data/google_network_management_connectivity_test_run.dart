// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../network/google_network_management_connectivity_test.dart'
    show GoogleNetworkManagementConnectivityTest;

/// Sensitive field paths for `google_network_management_connectivity_test_run`.
const Set<String> _googleNetworkManagementConnectivityTestRunSensitive =
    <String>{};

/// Factory wrapper for `google_network_management_connectivity_test_run`.
///
/// Read-only data source on the apply-excluded leftover path
/// (synth + `terraform validate` only). Do not apply.
final class DataGoogleNetworkManagementConnectivityTestRun extends Data {
  DataGoogleNetworkManagementConnectivityTestRun(
    super.localName, {
    required RefTo<GoogleNetworkManagementConnectivityTest> name,
    TfArg<String>? project,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {'name': name.encodeAs('name'), 'project': ?project},
       );

  static const String tfType =
      'google_network_management_connectivity_test_run';

  @override
  Set<String> get sensitiveFields =>
      _googleNetworkManagementConnectivityTestRunSensitive;

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `reachability_details` attribute.
  TfRef<List<Map<String, Object?>>> get reachabilityDetails =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'reachability_details');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');
}
