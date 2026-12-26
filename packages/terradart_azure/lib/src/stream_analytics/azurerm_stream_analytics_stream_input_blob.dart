// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../resource/azurerm_resource_group.dart' show AzurermResourceGroup;
import '../storage/azurerm_storage_account.dart' show AzurermStorageAccount;
import '../storage/azurerm_storage_container.dart' show AzurermStorageContainer;
import '../stream_analytics/azurerm_stream_analytics_job.dart'
    show AzurermStreamAnalyticsJob;

/// Sensitive field paths for `azurerm_stream_analytics_stream_input_blob`.
const Set<String> _azurermStreamAnalyticsStreamInputBlobSensitive = <String>{
  'storage_account_key',
};

/// Stream Analytics Stream Input Blob Authentication enum for `authentication_mode`.
extension type const StreamAnalyticsStreamInputBlobAuthenticationMode._(
  TfArg<String> _
)
    implements TfArg<String> {
  StreamAnalyticsStreamInputBlobAuthenticationMode.variable(String name)
    : this._(TfArg.variable(name));
  StreamAnalyticsStreamInputBlobAuthenticationMode.expression(String template)
    : this._(TfArg.expression(template));
  const StreamAnalyticsStreamInputBlobAuthenticationMode.arg(TfArg<String> arg)
    : this._(arg);

  static const connectionString =
      StreamAnalyticsStreamInputBlobAuthenticationMode._(
        TfArgLiteral('ConnectionString'),
      );
  static const msi = StreamAnalyticsStreamInputBlobAuthenticationMode._(
    TfArgLiteral('Msi'),
  );

  static const List<StreamAnalyticsStreamInputBlobAuthenticationMode> values = [
    connectionString,
    msi,
  ];
}

/// Typed helper for the `serialization` block of
/// `azurerm_stream_analytics_stream_input_blob` (derived from provider schema).
@immutable
final class StreamAnalyticsStreamInputBlobSerialization {
  const StreamAnalyticsStreamInputBlobSerialization({
    this.encoding,
    this.fieldDelimiter,
    required this.type,
  });

  final StreamAnalyticsStreamInputBlobEncoding? encoding;

  final StreamAnalyticsStreamInputBlobFieldDelimiter? fieldDelimiter;

  final StreamAnalyticsStreamInputBlobType type;

  @internal
  Map<String, Object?> encode() => {
    'encoding': ?encoding?.toTfJson(),
    'field_delimiter': ?fieldDelimiter?.toTfJson(),
    'type': type.toTfJson(),
  };
}

/// `encoding` — derived from the provider schema description.
extension type const StreamAnalyticsStreamInputBlobEncoding._(TfArg<String> _)
    implements TfArg<String> {
  StreamAnalyticsStreamInputBlobEncoding.variable(String name)
    : this._(TfArg.variable(name));
  StreamAnalyticsStreamInputBlobEncoding.expression(String template)
    : this._(TfArg.expression(template));
  const StreamAnalyticsStreamInputBlobEncoding.arg(TfArg<String> arg)
    : this._(arg);

  static const utf8 = StreamAnalyticsStreamInputBlobEncoding._(
    TfArgLiteral('UTF8'),
  );

  static const List<StreamAnalyticsStreamInputBlobEncoding> values = [utf8];
}

/// `field_delimiter` — derived from the provider schema description.
extension type const StreamAnalyticsStreamInputBlobFieldDelimiter._(
  TfArg<String> _
)
    implements TfArg<String> {
  StreamAnalyticsStreamInputBlobFieldDelimiter.variable(String name)
    : this._(TfArg.variable(name));
  StreamAnalyticsStreamInputBlobFieldDelimiter.expression(String template)
    : this._(TfArg.expression(template));
  const StreamAnalyticsStreamInputBlobFieldDelimiter.arg(TfArg<String> arg)
    : this._(arg);

  static const value = StreamAnalyticsStreamInputBlobFieldDelimiter._(
    TfArgLiteral(' '),
  );
  static const value2 = StreamAnalyticsStreamInputBlobFieldDelimiter._(
    TfArgLiteral(','),
  );
  static const value3 = StreamAnalyticsStreamInputBlobFieldDelimiter._(
    TfArgLiteral('\t'),
  );
  static const value4 = StreamAnalyticsStreamInputBlobFieldDelimiter._(
    TfArgLiteral('|'),
  );
  static const value5 = StreamAnalyticsStreamInputBlobFieldDelimiter._(
    TfArgLiteral(';'),
  );

  static const List<StreamAnalyticsStreamInputBlobFieldDelimiter> values = [
    value,
    value2,
    value3,
    value4,
    value5,
  ];
}

/// `type` — derived from the provider schema description.
extension type const StreamAnalyticsStreamInputBlobType._(TfArg<String> _)
    implements TfArg<String> {
  StreamAnalyticsStreamInputBlobType.variable(String name)
    : this._(TfArg.variable(name));
  StreamAnalyticsStreamInputBlobType.expression(String template)
    : this._(TfArg.expression(template));
  const StreamAnalyticsStreamInputBlobType.arg(TfArg<String> arg) : this._(arg);

  static const avro = StreamAnalyticsStreamInputBlobType._(
    TfArgLiteral('Avro'),
  );
  static const csv = StreamAnalyticsStreamInputBlobType._(TfArgLiteral('Csv'));
  static const json = StreamAnalyticsStreamInputBlobType._(
    TfArgLiteral('Json'),
  );

  static const List<StreamAnalyticsStreamInputBlobType> values = [
    avro,
    csv,
    json,
  ];
}

/// Factory wrapper for `azurerm_stream_analytics_stream_input_blob`.
///
/// Manages a Stream Analytics Stream Input Blob.
final class AzurermStreamAnalyticsStreamInputBlob extends Resource {
  AzurermStreamAnalyticsStreamInputBlob(
    super.localName, {
    StreamAnalyticsStreamInputBlobAuthenticationMode? authenticationMode,
    required TfArg<String> dateFormat,
    required TfArg<String> name,
    required TfArg<String> pathPattern,
    required RefTo<AzurermResourceGroup> resourceGroupName,
    required Sensitive<String> storageAccountKey,
    required RefTo<AzurermStorageAccount> storageAccountName,
    required RefTo<AzurermStorageContainer> storageContainerName,
    required RefTo<AzurermStreamAnalyticsJob> streamAnalyticsJobName,
    required TfArg<String> timeFormat,
    required StreamAnalyticsStreamInputBlobSerialization serialization,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'authentication_mode': ?authenticationMode,
           'date_format': dateFormat,
           'name': name,
           'path_pattern': pathPattern,
           'resource_group_name': resourceGroupName.encodeAs('name'),
           'storage_account_key': storageAccountKey,
           'storage_account_name': storageAccountName.encodeAs('name'),
           'storage_container_name': storageContainerName.encodeAs('name'),
           'stream_analytics_job_name': streamAnalyticsJobName.encodeAs('name'),
           'time_format': timeFormat,
           'serialization': TfArg.literal(serialization.encode()),
         },
       );

  static const String tfType = 'azurerm_stream_analytics_stream_input_blob';

  @override
  Set<String> get sensitiveFields =>
      _azurermStreamAnalyticsStreamInputBlobSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermStreamAnalyticsStreamInputBlob>`.
  RefTo<AzurermStreamAnalyticsStreamInputBlob> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `authentication_mode` attribute.
  TfRef<String> get authenticationMode =>
      TfRef.attribute<String>(this, 'authentication_mode');

  /// Reference to `date_format` attribute.
  TfRef<String> get dateFormat => TfRef.attribute<String>(this, 'date_format');

  /// Reference to `path_pattern` attribute.
  TfRef<String> get pathPattern =>
      TfRef.attribute<String>(this, 'path_pattern');

  /// Reference to `resource_group_name` attribute.
  TfRef<String> get resourceGroupName =>
      TfRef.attribute<String>(this, 'resource_group_name');

  /// Reference to `storage_account_key` attribute.
  TfRef<String> get storageAccountKey =>
      TfRef.attribute<String>(this, 'storage_account_key');

  /// Reference to `storage_account_name` attribute.
  TfRef<String> get storageAccountName =>
      TfRef.attribute<String>(this, 'storage_account_name');

  /// Reference to `storage_container_name` attribute.
  TfRef<String> get storageContainerName =>
      TfRef.attribute<String>(this, 'storage_container_name');

  /// Reference to `stream_analytics_job_name` attribute.
  TfRef<String> get streamAnalyticsJobName =>
      TfRef.attribute<String>(this, 'stream_analytics_job_name');

  /// Reference to `time_format` attribute.
  TfRef<String> get timeFormat => TfRef.attribute<String>(this, 'time_format');
}
