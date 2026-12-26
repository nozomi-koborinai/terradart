// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;
import '../cloudforce_one/cloudflare_cloudforce_one_request.dart'
    show CloudflareCloudforceOneRequest;
import '../cloudforce_one/cloudflare_cloudforce_one_request_asset.dart';

/// Sensitive field paths for `cloudflare_cloudforce_one_request_asset`.
const Set<String> _cloudflareCloudforceOneRequestAssetSensitive = <String>{};

/// Factory wrapper for `cloudflare_cloudforce_one_request_asset`.
///
/// Accepted Permissions
///
/// - `Cloudforce One Read` - `Cloudforce One Write`
final class DataCloudflareCloudforceOneRequestAsset extends Data {
  DataCloudflareCloudforceOneRequestAsset(
    super.localName, {
    required RefTo<CloudflareAccount> accountId,
    required TfArg<String> assetId,
    required RefTo<CloudflareCloudforceOneRequest> requestId,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'account_id': accountId.encodeAs('id'),
           'asset_id': assetId,
           'request_id': requestId.encodeAs('id'),
         },
       );

  static const String tfType = 'cloudflare_cloudforce_one_request_asset';

  @override
  Set<String> get sensitiveFields =>
      _cloudflareCloudforceOneRequestAssetSensitive;

  /// A reference to the `cloudflare_cloudforce_one_request_asset` this data source reads, for
  /// arguments typed `RefTo<CloudflareCloudforceOneRequestAsset>`.
  RefTo<CloudflareCloudforceOneRequestAsset> get ref =>
      refAs<CloudflareCloudforceOneRequestAsset>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `created` attribute.
  TfRef<String> get created => TfRef.attribute<String>(this, 'created');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `file_type` attribute.
  TfRef<String> get fileType => TfRef.attribute<String>(this, 'file_type');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `asset_id` attribute.
  TfRef<String> get assetId => TfRef.attribute<String>(this, 'asset_id');

  /// Reference to `request_id` attribute.
  TfRef<String> get requestId => TfRef.attribute<String>(this, 'request_id');
}
