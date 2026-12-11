// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;

/// Sensitive field paths for `cloudflare_account_role`.
const Set<String> _cloudflareAccountRoleSensitive = <String>{};

/// Factory wrapper for `cloudflare_account_role`.
///
/// Accepted Permissions
///
/// - `Account Settings Read` - `Account Settings Write` - `SCIM Provisioning`
final class DataCloudflareAccountRole extends Data {
  DataCloudflareAccountRole(
    super.localName, {
    required RefTo<CloudflareAccount> accountId,
    required TfArg<String> roleId,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {'account_id': accountId.encodeAs('id'), 'role_id': roleId},
       );

  static const String tfType = 'cloudflare_account_role';

  @override
  Set<String> get sensitiveFields => _cloudflareAccountRoleSensitive;

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `role_id` attribute.
  TfRef<String> get roleId => TfRef.attribute<String>(this, 'role_id');
}
