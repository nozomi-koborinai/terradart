// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
// ignore_for_file: prefer_relative_imports
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;

/// Sensitive field paths for `cloudflare_calls_sfu_app`.
const Set<String> _cloudflareCallsSfuAppSensitive = <String>{'secret'};

/// Factory wrapper for `cloudflare_calls_sfu_app`.
///
/// Accepted Permissions
///
/// - `Calls Read` - `Calls Write` - `Realtime` - `Realtime Admin` - `Realtime
/// Read`
final class CloudflareCallsSfuApp extends Resource {
  static const String tfType = 'cloudflare_calls_sfu_app';

  CloudflareCallsSfuApp(
    super.localName, {
    required RefTo<CloudflareAccount> accountId,
    TfArg<String>? appId,
    TfArg<String>? name,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'account_id': accountId.encodeAs('id'),
           'app_id': ?appId,
           'name': ?name,
         },
       );

  @override
  Set<String> get sensitiveFields => _cloudflareCallsSfuAppSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<CloudflareCallsSfuApp>`.
  RefTo<CloudflareCallsSfuApp> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `created` attribute.
  TfRef<String> get created => TfRef.attribute<String>(this, 'created');

  /// Reference to `modified` attribute.
  TfRef<String> get modified => TfRef.attribute<String>(this, 'modified');

  /// Reference to `secret` attribute.
  TfRef<String> get secret => TfRef.attribute<String>(this, 'secret');

  /// Reference to `uid` attribute.
  TfRef<String> get uid => TfRef.attribute<String>(this, 'uid');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `app_id` attribute.
  TfRef<String> get appId => TfRef.attribute<String>(this, 'app_id');
}
