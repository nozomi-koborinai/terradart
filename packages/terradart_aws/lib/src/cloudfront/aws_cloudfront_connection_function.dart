// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../cloudfront/aws_cloudfront_key_value_store.dart'
    show AwsCloudfrontKeyValueStore;

/// Sensitive field paths for `aws_cloudfront_connection_function`.
const Set<String> _awsCloudfrontConnectionFunctionSensitive = <String>{};

/// Typed helper for the `connection_function_config` block of
/// `aws_cloudfront_connection_function` (derived from provider schema).
@immutable
final class CloudfrontConnectionFunctionConfig {
  const CloudfrontConnectionFunctionConfig({
    required this.comment,
    required this.runtime,
    this.keyValueStoreAssociation,
  });

  final TfArg<String> comment;

  final CloudfrontConnectionFunctionRuntime runtime;

  final List<CloudfrontConnectionFunctionKeyValueStoreAssociation>?
  keyValueStoreAssociation;

  @internal
  Map<String, Object?> encode() => {
    'comment': comment.toTfJson(),
    'runtime': runtime.toTfJson(),
    if (keyValueStoreAssociation != null)
      'key_value_store_association': [
        for (final e in keyValueStoreAssociation!) e.encode(),
      ],
  };
}

/// `runtime` — derived from the provider schema description.
extension type const CloudfrontConnectionFunctionRuntime._(TfArg<String> _)
    implements TfArg<String> {
  CloudfrontConnectionFunctionRuntime.variable(String name)
    : this._(TfArg.variable(name));
  CloudfrontConnectionFunctionRuntime.expression(String template)
    : this._(TfArg.expression(template));
  const CloudfrontConnectionFunctionRuntime.arg(TfArg<String> arg)
    : this._(arg);

  static const cloudfrontJs1p0 = CloudfrontConnectionFunctionRuntime._(
    TfArgLiteral('cloudfront-js-1.0'),
  );
  static const cloudfrontJs2p0 = CloudfrontConnectionFunctionRuntime._(
    TfArgLiteral('cloudfront-js-2.0'),
  );

  static const List<CloudfrontConnectionFunctionRuntime> values = [
    cloudfrontJs1p0,
    cloudfrontJs2p0,
  ];
}

/// Typed helper for the `connection_function_config.key_value_store_association` block of
/// `aws_cloudfront_connection_function` (derived from provider schema).
@immutable
final class CloudfrontConnectionFunctionKeyValueStoreAssociation {
  const CloudfrontConnectionFunctionKeyValueStoreAssociation({
    required this.keyValueStoreArn,
  });

  final RefTo<AwsCloudfrontKeyValueStore> keyValueStoreArn;

  @internal
  Map<String, Object?> encode() => {
    'key_value_store_arn': keyValueStoreArn.encodeAs('arn').toTfJson(),
  };
}

/// Factory wrapper for `aws_cloudfront_connection_function`.
final class AwsCloudfrontConnectionFunction extends Resource {
  AwsCloudfrontConnectionFunction(
    super.localName, {
    required TfArg<String> connectionFunctionCode,
    required TfArg<String> name,
    TfArg<bool>? publish,
    TfArg<Map<String, String>>? tags,
    List<CloudfrontConnectionFunctionConfig>? connectionFunctionConfig,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'connection_function_code': connectionFunctionCode,
           'name': name,
           'publish': ?publish,
           'tags': ?tags,
           if (connectionFunctionConfig != null)
             'connection_function_config': TfArg.literal([
               for (final e in connectionFunctionConfig) e.encode(),
             ]),
         },
       );

  static const String tfType = 'aws_cloudfront_connection_function';

  @override
  Set<String> get sensitiveFields => _awsCloudfrontConnectionFunctionSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsCloudfrontConnectionFunction>`.
  RefTo<AwsCloudfrontConnectionFunction> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `connection_function_arn` attribute.
  TfRef<String> get connectionFunctionArn =>
      TfRef.attribute<String>(this, 'connection_function_arn');

  /// Reference to `etag` attribute.
  TfRef<String> get etag => TfRef.attribute<String>(this, 'etag');

  /// Reference to `live_stage_etag` attribute.
  TfRef<String> get liveStageEtag =>
      TfRef.attribute<String>(this, 'live_stage_etag');

  /// Reference to `status` attribute.
  TfRef<String> get status => TfRef.attribute<String>(this, 'status');

  /// Reference to `tags_all` attribute.
  TfRef<Map<String, String>> get tagsAll =>
      TfRef.attribute<Map<String, String>>(this, 'tags_all');

  /// Reference to `connection_function_code` attribute.
  TfRef<String> get connectionFunctionCode =>
      TfRef.attribute<String>(this, 'connection_function_code');

  /// Reference to `publish` attribute.
  TfRef<bool> get publish => TfRef.attribute<bool>(this, 'publish');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');
}
