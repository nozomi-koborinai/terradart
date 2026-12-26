// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../cloudfront/aws_cloudfront_key_value_store.dart'
    show AwsCloudfrontKeyValueStore;

/// Sensitive field paths for `aws_cloudfrontkeyvaluestore_key`.
const Set<String> _awsCloudfrontkeyvaluestoreKeySensitive = <String>{};

/// Factory wrapper for `aws_cloudfrontkeyvaluestore_key`.
final class AwsCloudfrontkeyvaluestoreKey extends Resource {
  AwsCloudfrontkeyvaluestoreKey(
    super.localName, {
    required TfArg<String> key,
    required RefTo<AwsCloudfrontKeyValueStore> keyValueStoreArn,
    required TfArg<String> value,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'key': key,
           'key_value_store_arn': keyValueStoreArn.encodeAs('arn'),
           'value': value,
         },
       );

  static const String tfType = 'aws_cloudfrontkeyvaluestore_key';

  @override
  Set<String> get sensitiveFields => _awsCloudfrontkeyvaluestoreKeySensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsCloudfrontkeyvaluestoreKey>`.
  RefTo<AwsCloudfrontkeyvaluestoreKey> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `total_size_in_bytes` attribute.
  TfRef<num> get totalSizeInBytes =>
      TfRef.attribute<num>(this, 'total_size_in_bytes');

  /// Reference to `key` attribute.
  TfRef<String> get key => TfRef.attribute<String>(this, 'key');

  /// Reference to `key_value_store_arn` attribute.
  TfRef<String> get keyValueStoreArn =>
      TfRef.attribute<String>(this, 'key_value_store_arn');

  /// Reference to `value` attribute.
  TfRef<String> get value => TfRef.attribute<String>(this, 'value');
}
