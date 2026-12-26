// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;
import '../workers/cloudflare_worker.dart' show CloudflareWorker;
import '../workers/cloudflare_workers_deployment.dart';

/// Sensitive field paths for `cloudflare_workers_deployment`.
const Set<String> _cloudflareWorkersDeploymentSensitive = <String>{};

/// Factory wrapper for `cloudflare_workers_deployment`.
///
/// Accepted Permissions
///
/// - `Individual Workers Admin` - `Individual Workers Content Read-Only` -
/// `Individual Workers Editor` - `Individual Workers Metadata Read-Only` -
/// `Workers Admin` - `Workers Content Read-Only` - `Workers Editor` - `Workers
/// Metadata Read-Only` - `Workers Scripts Read` - `Workers Scripts Write` -
/// `Workers Tail Read`
final class DataCloudflareWorkersDeployment extends Data {
  DataCloudflareWorkersDeployment(
    super.localName, {
    required RefTo<CloudflareAccount> accountId,
    required TfArg<String> deploymentId,
    required RefTo<CloudflareWorker> scriptName,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'account_id': accountId.encodeAs('id'),
           'deployment_id': deploymentId,
           'script_name': scriptName.encodeAs('name'),
         },
       );

  static const String tfType = 'cloudflare_workers_deployment';

  @override
  Set<String> get sensitiveFields => _cloudflareWorkersDeploymentSensitive;

  /// A reference to the `cloudflare_workers_deployment` this data source reads, for
  /// arguments typed `RefTo<CloudflareWorkersDeployment>`.
  RefTo<CloudflareWorkersDeployment> get ref =>
      refAs<CloudflareWorkersDeployment>();

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `author_email` attribute.
  TfRef<String> get authorEmail =>
      TfRef.attribute<String>(this, 'author_email');

  /// Reference to `created_on` attribute.
  TfRef<String> get createdOn => TfRef.attribute<String>(this, 'created_on');

  /// Reference to `source` attribute.
  TfRef<String> get source => TfRef.attribute<String>(this, 'source');

  /// Reference to `strategy` attribute.
  TfRef<String> get strategy => TfRef.attribute<String>(this, 'strategy');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `deployment_id` attribute.
  TfRef<String> get deploymentId =>
      TfRef.attribute<String>(this, 'deployment_id');

  /// Reference to `script_name` attribute.
  TfRef<String> get scriptName => TfRef.attribute<String>(this, 'script_name');
}
