// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;
import '../field/cloudflare_field_extractor.dart';

/// Sensitive field paths for `cloudflare_field_extractor`.
const Set<String> _cloudflareFieldExtractorSensitive = <String>{};

/// Factory wrapper for `cloudflare_field_extractor`.
final class DataCloudflareFieldExtractor extends Data {
  DataCloudflareFieldExtractor(
    super.localName, {
    required RefTo<CloudflareAccount> accountId,
    required TfArg<String> extractor,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'account_id': accountId.encodeAs('id'),
           'extractor': extractor,
         },
       );

  static const String tfType = 'cloudflare_field_extractor';

  @override
  Set<String> get sensitiveFields => _cloudflareFieldExtractorSensitive;

  /// A reference to the `cloudflare_field_extractor` this data source reads, for
  /// arguments typed `RefTo<CloudflareFieldExtractor>`.
  RefTo<CloudflareFieldExtractor> get ref => refAs<CloudflareFieldExtractor>();

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `extractor` attribute.
  TfRef<String> get extractor => TfRef.attribute<String>(this, 'extractor');
}
