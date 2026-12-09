// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
// ignore_for_file: prefer_relative_imports
import 'package:terradart_core/terradart_core.dart';
import '../account/cloudflare_account.dart' show CloudflareAccount;

/// Sensitive field paths for `cloudflare_pages_projects`.
const Set<String> _cloudflarePagesProjectsSensitive = <String>{
  'result.build_config.web_analytics_token',
  'result.canonical_deployment.build_config.web_analytics_token',
  'result.canonical_deployment.env_vars.*.value',
  'result.deployment_configs.preview.env_vars.*.value',
  'result.deployment_configs.production.env_vars.*.value',
  'result.latest_deployment.build_config.web_analytics_token',
  'result.latest_deployment.env_vars.*.value',
};

/// Factory wrapper for `cloudflare_pages_projects`.
///
/// Accepted Permissions
///
/// - `Pages Metadata Read` - `Pages Read` - `Pages Write`
final class DataCloudflarePagesProjects extends Data {
  static const String tfType = 'cloudflare_pages_projects';

  DataCloudflarePagesProjects(
    super.localName, {
    RefTo<CloudflareAccount>? accountId,
    TfArg<num>? maxItems,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'account_id': ?accountId?.encodeAs('id'),
           'max_items': ?maxItems,
         },
       );

  @override
  Set<String> get sensitiveFields => _cloudflarePagesProjectsSensitive;

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `max_items` attribute.
  TfRef<num> get maxItems => TfRef.attribute<num>(this, 'max_items');
}
