// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;
import '../pages/cloudflare_pages_project.dart' show CloudflarePagesProject;

/// Sensitive field paths for `cloudflare_pages_domains`.
const Set<String> _cloudflarePagesDomainsSensitive = <String>{};

/// Factory wrapper for `cloudflare_pages_domains`.
///
/// Accepted Permissions
///
/// - `Pages Metadata Read` - `Pages Read` - `Pages Write`
final class DataCloudflarePagesDomains extends Data {
  DataCloudflarePagesDomains(
    super.localName, {
    RefTo<CloudflareAccount>? accountId,
    TfArg<num>? maxItems,
    required RefTo<CloudflarePagesProject> projectName,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'account_id': ?accountId?.encodeAs('id'),
           'max_items': ?maxItems,
           'project_name': projectName.encodeAs('name'),
         },
       );

  static const String tfType = 'cloudflare_pages_domains';

  @override
  Set<String> get sensitiveFields => _cloudflarePagesDomainsSensitive;

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `max_items` attribute.
  TfRef<num> get maxItems => TfRef.attribute<num>(this, 'max_items');

  /// Reference to `project_name` attribute.
  TfRef<String> get projectName =>
      TfRef.attribute<String>(this, 'project_name');
}
