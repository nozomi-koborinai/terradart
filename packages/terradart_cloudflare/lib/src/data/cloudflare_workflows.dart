// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
// ignore_for_file: prefer_relative_imports
import 'package:terradart_core/terradart_core.dart';
import '../account/cloudflare_account.dart' show CloudflareAccount;

/// Sensitive field paths for `cloudflare_workflows`.
const Set<String> _cloudflareWorkflowsSensitive = <String>{};

/// Factory wrapper for `cloudflare_workflows`.
///
/// Accepted Permissions
///
/// - `Granular Workers Scripts Read` - `Individual Workers Admin` - `Individual
/// Workers Content Read-Only` - `Individual Workers Editor` - `Individual
/// Workers Metadata Read-Only` - `Workers Admin` - `Workers Content Read-Only`
/// - `Workers Editor` - `Workers Metadata Read-Only` - `Workers Scripts Read` -
/// `Workers Scripts Write` - `Workers Tail Read`
final class DataCloudflareWorkflows extends Data {
  static const String tfType = 'cloudflare_workflows';

  DataCloudflareWorkflows(
    super.localName, {
    RefTo<CloudflareAccount>? accountId,
    TfArg<num>? maxItems,
    TfArg<String>? search,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'account_id': ?accountId?.encodeAs('id'),
           'max_items': ?maxItems,
           'search': ?search,
         },
       );

  @override
  Set<String> get sensitiveFields => _cloudflareWorkflowsSensitive;

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `max_items` attribute.
  TfRef<num> get maxItems => TfRef.attribute<num>(this, 'max_items');

  /// Reference to `search` attribute.
  TfRef<String> get search => TfRef.attribute<String>(this, 'search');
}
