// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../kms/aws_kms_custom_key_store.dart';

/// Sensitive field paths for `aws_kms_custom_key_store`.
const Set<String> _awsKmsCustomKeyStoreSensitive = <String>{};

/// At most one of `custom_key_store_id`, `custom_key_store_name` on `data.aws_kms_custom_key_store`: the provider rejects
/// more than one, so each variant sets one of them and a
/// null choice sets none.
///
/// Pick one with a dot shorthand: `.customKeyStoreId(...)`.
sealed class DataKmsCustomKeyStoreLookup {
  const DataKmsCustomKeyStoreLookup();

  /// Sets `custom_key_store_id`.
  const factory DataKmsCustomKeyStoreLookup.customKeyStoreId(
    TfArg<String> customKeyStoreId,
  ) = DataKmsCustomKeyStoreLookupCustomKeyStoreId;

  /// Sets `custom_key_store_name`.
  const factory DataKmsCustomKeyStoreLookup.customKeyStoreName(
    TfArg<String> customKeyStoreName,
  ) = DataKmsCustomKeyStoreLookupCustomKeyStoreName;

  /// The Terraform argument this choice sets.
  @internal
  String get blockKey;

  @internal
  Map<String, Object?> encode();

  /// The resource arguments behind [encode], as the caller's
  /// [TfArg]s.
  @internal
  Map<String, TfArg<Object?>> get argMap;
}

/// The [DataKmsCustomKeyStoreLookup.customKeyStoreId] choice: sets `custom_key_store_id`.
final class DataKmsCustomKeyStoreLookupCustomKeyStoreId
    extends DataKmsCustomKeyStoreLookup {
  const DataKmsCustomKeyStoreLookupCustomKeyStoreId(this.customKeyStoreId);

  final TfArg<String> customKeyStoreId;

  @internal
  @override
  String get blockKey => 'custom_key_store_id';

  @internal
  @override
  Map<String, Object?> encode() => {
    'custom_key_store_id': customKeyStoreId.toTfJson(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'custom_key_store_id': customKeyStoreId,
  };
}

/// The [DataKmsCustomKeyStoreLookup.customKeyStoreName] choice: sets `custom_key_store_name`.
final class DataKmsCustomKeyStoreLookupCustomKeyStoreName
    extends DataKmsCustomKeyStoreLookup {
  const DataKmsCustomKeyStoreLookupCustomKeyStoreName(this.customKeyStoreName);

  final TfArg<String> customKeyStoreName;

  @internal
  @override
  String get blockKey => 'custom_key_store_name';

  @internal
  @override
  Map<String, Object?> encode() => {
    'custom_key_store_name': customKeyStoreName.toTfJson(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'custom_key_store_name': customKeyStoreName,
  };
}

/// Factory wrapper for `aws_kms_custom_key_store`.
final class DataAwsKmsCustomKeyStore extends Data {
  DataAwsKmsCustomKeyStore(
    super.localName, {
    DataKmsCustomKeyStoreLookup? lookup,
    TfArg<String>? region,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {...?lookup?.argMap, 'region': ?region},
       );

  static const String tfType = 'aws_kms_custom_key_store';

  @override
  Set<String> get sensitiveFields => _awsKmsCustomKeyStoreSensitive;

  /// A reference to the `aws_kms_custom_key_store` this data source reads, for
  /// arguments typed `RefTo<AwsKmsCustomKeyStore>`.
  RefTo<AwsKmsCustomKeyStore> get ref => refAs<AwsKmsCustomKeyStore>();

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `cloud_hsm_cluster_id` attribute.
  TfRef<String> get cloudHsmClusterId =>
      TfRef.attribute<String>(this, 'cloud_hsm_cluster_id');

  /// Reference to `connection_state` attribute.
  TfRef<String> get connectionState =>
      TfRef.attribute<String>(this, 'connection_state');

  /// Reference to `creation_date` attribute.
  TfRef<String> get creationDate =>
      TfRef.attribute<String>(this, 'creation_date');

  /// Reference to `trust_anchor_certificate` attribute.
  TfRef<String> get trustAnchorCertificate =>
      TfRef.attribute<String>(this, 'trust_anchor_certificate');

  /// Reference to `custom_key_store_id` attribute.
  TfRef<String> get customKeyStoreId =>
      TfRef.attribute<String>(this, 'custom_key_store_id');

  /// Reference to `custom_key_store_name` attribute.
  TfRef<String> get customKeyStoreName =>
      TfRef.attribute<String>(this, 'custom_key_store_name');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
