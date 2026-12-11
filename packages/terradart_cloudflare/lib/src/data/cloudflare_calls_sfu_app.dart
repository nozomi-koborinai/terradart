// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;
import '../calls/cloudflare_calls_sfu_app.dart';

/// Sensitive field paths for `cloudflare_calls_sfu_app`.
const Set<String> _cloudflareCallsSfuAppSensitive = <String>{};

/// Factory wrapper for `cloudflare_calls_sfu_app`.
///
/// Accepted Permissions
///
/// - `Calls Read` - `Calls Write` - `Realtime` - `Realtime Admin` - `Realtime
/// Read`
final class DataCloudflareCallsSfuApp extends Data {
  DataCloudflareCallsSfuApp(
    super.localName, {
    required RefTo<CloudflareAccount> accountId,
    required TfArg<String> appId,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {'account_id': accountId.encodeAs('id'), 'app_id': appId},
       );

  static const String tfType = 'cloudflare_calls_sfu_app';

  @override
  Set<String> get sensitiveFields => _cloudflareCallsSfuAppSensitive;

  /// A reference to the `cloudflare_calls_sfu_app` this data source reads, for
  /// arguments typed `RefTo<CloudflareCallsSfuApp>`.
  RefTo<CloudflareCallsSfuApp> get ref => refAs<CloudflareCallsSfuApp>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `created` attribute.
  TfRef<String> get created => TfRef.attribute<String>(this, 'created');

  /// Reference to `modified` attribute.
  TfRef<String> get modified => TfRef.attribute<String>(this, 'modified');

  /// Reference to `uid` attribute.
  TfRef<String> get uid => TfRef.attribute<String>(this, 'uid');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `app_id` attribute.
  TfRef<String> get appId => TfRef.attribute<String>(this, 'app_id');
}
