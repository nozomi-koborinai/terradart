// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;
import '../workers/cloudflare_worker.dart' show CloudflareWorker;
import '../workers/cloudflare_worker_version.dart';

/// Sensitive field paths for `cloudflare_worker_version`.
const Set<String> _cloudflareWorkerVersionSensitive = <String>{
  'assets.jwt',
  'bindings.key_base64',
  'bindings.key_jwk',
  'bindings.text',
};

/// Data Worker Version enum for `include`.
extension type const DataWorkerVersionInclude._(TfArg<String> _)
    implements TfArg<String> {
  DataWorkerVersionInclude.variable(String name) : this._(TfArg.variable(name));
  DataWorkerVersionInclude.expression(String template)
    : this._(TfArg.expression(template));
  const DataWorkerVersionInclude.arg(TfArg<String> arg) : this._(arg);

  static const modules = DataWorkerVersionInclude._(TfArgLiteral('modules'));

  static const List<DataWorkerVersionInclude> values = [modules];
}

/// Factory wrapper for `cloudflare_worker_version`.
///
/// Accepted Permissions
///
/// - `Individual Workers Admin` - `Individual Workers Content Read-Only` -
/// `Individual Workers Editor` - `Workers Admin` - `Workers Content Read-Only`
/// - `Workers Editor` - `Workers Scripts Read` - `Workers Scripts Write` -
/// `Workers Tail Read`
final class DataCloudflareWorkerVersion extends Data {
  DataCloudflareWorkerVersion(
    super.localName, {
    required RefTo<CloudflareAccount> accountId,
    DataWorkerVersionInclude? include,
    required TfArg<String> versionId,
    required RefTo<CloudflareWorker> workerId,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'account_id': accountId.encodeAs('id'),
           'include': ?include,
           'version_id': versionId,
           'worker_id': workerId.encodeAs('id'),
         },
       );

  static const String tfType = 'cloudflare_worker_version';

  @override
  Set<String> get sensitiveFields => _cloudflareWorkerVersionSensitive;

  /// A reference to the `cloudflare_worker_version` this data source reads, for
  /// arguments typed `RefTo<CloudflareWorkerVersion>`.
  RefTo<CloudflareWorkerVersion> get ref => refAs<CloudflareWorkerVersion>();

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `author_email` attribute.
  TfRef<String> get authorEmail =>
      TfRef.attribute<String>(this, 'author_email');

  /// Reference to `author_id` attribute.
  TfRef<String> get authorId => TfRef.attribute<String>(this, 'author_id');

  /// Reference to `compatibility_date` attribute.
  TfRef<String> get compatibilityDate =>
      TfRef.attribute<String>(this, 'compatibility_date');

  /// Reference to `compatibility_flags` attribute.
  TfRef<List<String>> get compatibilityFlags =>
      TfRef.attribute<List<String>>(this, 'compatibility_flags');

  /// Reference to `created_on` attribute.
  TfRef<String> get createdOn => TfRef.attribute<String>(this, 'created_on');

  /// Reference to `main_module` attribute.
  TfRef<String> get mainModule => TfRef.attribute<String>(this, 'main_module');

  /// Reference to `main_script_base64` attribute.
  TfRef<String> get mainScriptBase64 =>
      TfRef.attribute<String>(this, 'main_script_base64');

  /// Reference to `migration_tag` attribute.
  TfRef<String> get migrationTag =>
      TfRef.attribute<String>(this, 'migration_tag');

  /// Reference to `number` attribute.
  TfRef<num> get number => TfRef.attribute<num>(this, 'number');

  /// Reference to `source` attribute.
  TfRef<String> get source => TfRef.attribute<String>(this, 'source');

  /// Reference to `startup_time_ms` attribute.
  TfRef<num> get startupTimeMs => TfRef.attribute<num>(this, 'startup_time_ms');

  /// Reference to `urls` attribute.
  TfRef<List<String>> get urls => TfRef.attribute<List<String>>(this, 'urls');

  /// Reference to `usage_model` attribute.
  TfRef<String> get usageModel => TfRef.attribute<String>(this, 'usage_model');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `include` attribute.
  TfRef<String> get include => TfRef.attribute<String>(this, 'include');

  /// Reference to `version_id` attribute.
  TfRef<String> get versionId => TfRef.attribute<String>(this, 'version_id');

  /// Reference to `worker_id` attribute.
  TfRef<String> get workerId => TfRef.attribute<String>(this, 'worker_id');
}
