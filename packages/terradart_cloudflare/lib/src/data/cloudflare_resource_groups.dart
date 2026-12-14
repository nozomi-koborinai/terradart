// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;

/// Sensitive field paths for `cloudflare_resource_groups`.
const Set<String> _cloudflareResourceGroupsSensitive = <String>{};

/// Factory wrapper for `cloudflare_resource_groups`.
///
/// Accepted Permissions
///
/// - `Account Settings Read` - `Account Settings Write` - `SCIM Provisioning`
final class DataCloudflareResourceGroups extends Data {
  DataCloudflareResourceGroups(
    super.localName, {
    RefTo<CloudflareAccount>? accountId,
    TfArg<String>? id,
    TfArg<num>? maxItems,
    TfArg<String>? name,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'account_id': ?accountId?.encodeAs('id'),
           'id': ?id,
           'max_items': ?maxItems,
           'name': ?name,
         },
       );

  static const String tfType = 'cloudflare_resource_groups';

  @override
  Set<String> get sensitiveFields => _cloudflareResourceGroupsSensitive;

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `max_items` attribute.
  TfRef<num> get maxItems => TfRef.attribute<num>(this, 'max_items');
}
