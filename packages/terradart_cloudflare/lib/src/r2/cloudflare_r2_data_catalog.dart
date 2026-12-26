// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;
import '../r2/cloudflare_r2_bucket.dart' show CloudflareR2Bucket;

/// Sensitive field paths for `cloudflare_r2_data_catalog`.
const Set<String> _cloudflareR2DataCatalogSensitive = <String>{
  'credential.token',
};

/// Typed helper for the `credential` block of
/// `cloudflare_r2_data_catalog` (derived from provider schema).
@immutable
final class R2DataCatalogCredential {
  const R2DataCatalogCredential({required this.token});

  final Sensitive<String> token;

  @internal
  Map<String, Object?> encode() => {'token': token.toTfJson()};
}

/// Factory wrapper for `cloudflare_r2_data_catalog`.
///
/// Accepted Permissions
///
/// - `Workers R2 Data Catalog Read` - `Workers R2 Data Catalog Write` -
/// `Workers R2 SQL Read`
final class CloudflareR2DataCatalog extends Resource {
  CloudflareR2DataCatalog(
    super.localName, {
    required RefTo<CloudflareAccount> accountId,
    required RefTo<CloudflareR2Bucket> bucketName,
    R2DataCatalogCredential? credential,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'account_id': accountId.encodeAs('id'),
           'bucket_name': bucketName.encodeAs('name'),
           if (credential != null)
             'credential': TfArg.literal(credential.encode()),
         },
       );

  static const String tfType = 'cloudflare_r2_data_catalog';

  @override
  Set<String> get sensitiveFields => _cloudflareR2DataCatalogSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<CloudflareR2DataCatalog>`.
  RefTo<CloudflareR2DataCatalog> get ref => RefTo.of(this);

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
