// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../zone/cloudflare_zone.dart' show CloudflareZone;

/// Sensitive field paths for `cloudflare_dcv_delegation`.
const Set<String> _cloudflareDcvDelegationSensitive = <String>{};

/// Factory wrapper for `cloudflare_dcv_delegation`.
///
/// Accepted Permissions
///
/// - `SSL and Certificates Read` - `SSL and Certificates Write`
final class DataCloudflareDcvDelegation extends Data {
  DataCloudflareDcvDelegation(
    super.localName, {
    RefTo<CloudflareZone>? zoneId,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {'zone_id': ?zoneId?.encodeAs('id')},
       );

  static const String tfType = 'cloudflare_dcv_delegation';

  @override
  Set<String> get sensitiveFields => _cloudflareDcvDelegationSensitive;

  /// Reference to `uuid` attribute.
  TfRef<String> get uuid => TfRef.attribute<String>(this, 'uuid');

  /// Reference to `zone_id` attribute.
  TfRef<String> get zoneId => TfRef.attribute<String>(this, 'zone_id');
}
