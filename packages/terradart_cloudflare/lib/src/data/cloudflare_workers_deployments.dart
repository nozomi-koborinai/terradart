// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;
import '../workers/cloudflare_worker.dart' show CloudflareWorker;

/// Sensitive field paths for `cloudflare_workers_deployments`.
const Set<String> _cloudflareWorkersDeploymentsSensitive = <String>{};

/// Factory wrapper for `cloudflare_workers_deployments`.
///
/// Accepted Permissions
///
/// - `Individual Workers Admin` - `Individual Workers Content Read-Only` -
/// `Individual Workers Editor` - `Individual Workers Metadata Read-Only` -
/// `Workers Admin` - `Workers Content Read-Only` - `Workers Editor` - `Workers
/// Metadata Read-Only` - `Workers Scripts Read` - `Workers Scripts Write` -
/// `Workers Tail Read`
final class DataCloudflareWorkersDeployments extends Data {
  DataCloudflareWorkersDeployments(
    super.localName, {
    required RefTo<CloudflareAccount> accountId,
    TfArg<num>? maxItems,
    required RefTo<CloudflareWorker> scriptName,
    TfArg<String>? since,
    TfArg<String>? until,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'account_id': accountId.encodeAs('id'),
           'max_items': ?maxItems,
           'script_name': scriptName.encodeAs('name'),
           'since': ?since,
           'until': ?until,
         },
       );

  static const String tfType = 'cloudflare_workers_deployments';

  @override
  Set<String> get sensitiveFields => _cloudflareWorkersDeploymentsSensitive;

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `max_items` attribute.
  TfRef<num> get maxItems => TfRef.attribute<num>(this, 'max_items');

  /// Reference to `script_name` attribute.
  TfRef<String> get scriptName => TfRef.attribute<String>(this, 'script_name');

  /// Reference to `since` attribute.
  TfRef<String> get since => TfRef.attribute<String>(this, 'since');

  /// Reference to `until` attribute.
  TfRef<String> get until => TfRef.attribute<String>(this, 'until');
}
