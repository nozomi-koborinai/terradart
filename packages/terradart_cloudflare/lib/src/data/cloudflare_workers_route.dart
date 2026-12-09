// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
// ignore_for_file: prefer_relative_imports
import 'package:terradart_core/terradart_core.dart';
import '../workers/cloudflare_workers_route.dart';
import '../zone/cloudflare_zone.dart' show CloudflareZone;

/// Sensitive field paths for `cloudflare_workers_route`.
const Set<String> _cloudflareWorkersRouteSensitive = <String>{};

/// Factory wrapper for `cloudflare_workers_route`.
///
/// Accepted Permissions
///
/// - `Workers Metadata Read-Only` - `Workers Routes Read` - `Workers Routes
/// Write`
final class DataCloudflareWorkersRoute extends Data {
  static const String tfType = 'cloudflare_workers_route';

  DataCloudflareWorkersRoute(
    super.localName, {
    required TfArg<String> routeId,
    RefTo<CloudflareZone>? zoneId,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {'route_id': routeId, 'zone_id': ?zoneId?.encodeAs('id')},
       );

  @override
  Set<String> get sensitiveFields => _cloudflareWorkersRouteSensitive;

  /// A reference to the `cloudflare_workers_route` this data source reads, for
  /// arguments typed `RefTo<CloudflareWorkersRoute>`.
  RefTo<CloudflareWorkersRoute> get ref =>
      RefTo.read(this); // ignore: invalid_use_of_internal_member

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `pattern` attribute.
  TfRef<String> get pattern => TfRef.attribute<String>(this, 'pattern');

  /// Reference to `script` attribute.
  TfRef<String> get script => TfRef.attribute<String>(this, 'script');

  /// Reference to `route_id` attribute.
  TfRef<String> get routeId => TfRef.attribute<String>(this, 'route_id');

  /// Reference to `zone_id` attribute.
  TfRef<String> get zoneId => TfRef.attribute<String>(this, 'zone_id');
}
