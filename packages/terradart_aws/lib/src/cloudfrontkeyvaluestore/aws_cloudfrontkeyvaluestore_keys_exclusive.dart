// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../cloudfront/aws_cloudfront_key_value_store.dart'
    show AwsCloudfrontKeyValueStore;

/// Sensitive field paths for `aws_cloudfrontkeyvaluestore_keys_exclusive`.
const Set<String> _awsCloudfrontkeyvaluestoreKeysExclusiveSensitive =
    <String>{};

/// Typed helper for the `resource_key_value_pair` block of
/// `aws_cloudfrontkeyvaluestore_keys_exclusive` (derived from provider schema).
@immutable
final class CloudfrontkeyvaluestoreKeysExclusiveResourceKeyValuePair {
  const CloudfrontkeyvaluestoreKeysExclusiveResourceKeyValuePair({
    required this.key,
    required this.value,
  });

  final TfArg<String> key;

  final TfArg<String> value;

  @internal
  Map<String, Object?> encode() => {
    'key': key.toTfJson(),
    'value': value.toTfJson(),
  };
}

/// Factory wrapper for `aws_cloudfrontkeyvaluestore_keys_exclusive`.
final class AwsCloudfrontkeyvaluestoreKeysExclusive extends Resource {
  AwsCloudfrontkeyvaluestoreKeysExclusive(
    super.localName, {
    required RefTo<AwsCloudfrontKeyValueStore> keyValueStoreArn,
    TfArg<num>? maxBatchSize,
    List<CloudfrontkeyvaluestoreKeysExclusiveResourceKeyValuePair>?
    resourceKeyValuePair,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'key_value_store_arn': keyValueStoreArn.encodeAs('arn'),
           'max_batch_size': ?maxBatchSize,
           if (resourceKeyValuePair != null)
             'resource_key_value_pair': TfArg.literal([
               for (final e in resourceKeyValuePair) e.encode(),
             ]),
         },
       );

  static const String tfType = 'aws_cloudfrontkeyvaluestore_keys_exclusive';

  @override
  Set<String> get sensitiveFields =>
      _awsCloudfrontkeyvaluestoreKeysExclusiveSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsCloudfrontkeyvaluestoreKeysExclusive>`.
  RefTo<AwsCloudfrontkeyvaluestoreKeysExclusive> get ref => RefTo.of(this);

  /// Reference to `total_size_in_bytes` attribute.
  TfRef<num> get totalSizeInBytes =>
      TfRef.attribute<num>(this, 'total_size_in_bytes');

  /// Reference to `key_value_store_arn` attribute.
  TfRef<String> get keyValueStoreArn =>
      TfRef.attribute<String>(this, 'key_value_store_arn');

  /// Reference to `max_batch_size` attribute.
  TfRef<num> get maxBatchSize => TfRef.attribute<num>(this, 'max_batch_size');
}
