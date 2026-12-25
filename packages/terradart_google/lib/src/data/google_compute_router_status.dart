// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../compute/google_compute_router.dart' show GoogleComputeRouter;

/// Sensitive field paths for `google_compute_router_status`.
const Set<String> _googleComputeRouterStatusSensitive = <String>{};

/// Factory wrapper for `google_compute_router_status`.
///
/// Read-only data source on the apply-excluded leftover path
/// (synth + `terraform validate` only). Do not apply.
final class DataGoogleComputeRouterStatus extends Data {
  DataGoogleComputeRouterStatus(
    super.localName, {
    required RefTo<GoogleComputeRouter> name,
    TfArg<String>? project,
    TfArg<String>? region,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'name': name.encodeAs('name'),
           'project': ?project,
           'region': ?region,
         },
       );

  static const String tfType = 'google_compute_router_status';

  @override
  Set<String> get sensitiveFields => _googleComputeRouterStatusSensitive;

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `best_routes` attribute.
  TfRef<List<Map<String, Object?>>> get bestRoutes =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'best_routes');

  /// Reference to `best_routes_for_router` attribute.
  TfRef<List<Map<String, Object?>>> get bestRoutesForRouter =>
      TfRef.attribute<List<Map<String, Object?>>>(
        this,
        'best_routes_for_router',
      );

  /// Reference to `network` attribute.
  TfRef<String> get network => TfRef.attribute<String>(this, 'network');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
