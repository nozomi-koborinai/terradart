// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
// ignore_for_file: prefer_relative_imports
import 'package:terradart_core/terradart_core.dart';
import '../r2/cloudflare_r2_data_catalog.dart';
import '../account/cloudflare_account.dart' show CloudflareAccount;

/// Sensitive field paths for `cloudflare_r2_data_catalog`.
const Set<String> _cloudflareR2DataCatalogSensitive = <String>{};

/// Factory wrapper for `cloudflare_r2_data_catalog`.
///
/// Accepted Permissions
///
/// - `Workers R2 Data Catalog Read` - `Workers R2 Data Catalog Write` -
/// `Workers R2 SQL Read`
final class DataCloudflareR2DataCatalog extends Data {
  static const String tfType = 'cloudflare_r2_data_catalog';

  DataCloudflareR2DataCatalog(
    super.localName, {
    RefTo<CloudflareAccount>? accountId,
    required TfArg<String> bucketName,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'account_id': ?accountId?.encodeAs('id'),
           'bucket_name': bucketName,
         },
       );

  @override
  Set<String> get sensitiveFields => _cloudflareR2DataCatalogSensitive;

  /// A reference to the `cloudflare_r2_data_catalog` this data source reads, for
  /// arguments typed `RefTo<CloudflareR2DataCatalog>`.
  RefTo<CloudflareR2DataCatalog> get ref =>
      RefTo.read(this); // ignore: invalid_use_of_internal_member

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `bucket` attribute.
  TfRef<String> get bucket => TfRef.attribute<String>(this, 'bucket');

  /// Reference to `catalog_uri` attribute.
  TfRef<String> get catalogUri => TfRef.attribute<String>(this, 'catalog_uri');

  /// Reference to `credential_status` attribute.
  TfRef<String> get credentialStatus =>
      TfRef.attribute<String>(this, 'credential_status');

  /// Reference to `jurisdiction` attribute.
  TfRef<String> get jurisdiction =>
      TfRef.attribute<String>(this, 'jurisdiction');

  /// Reference to `status` attribute.
  TfRef<String> get status => TfRef.attribute<String>(this, 'status');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `bucket_name` attribute.
  TfRef<String> get bucketName => TfRef.attribute<String>(this, 'bucket_name');
}
