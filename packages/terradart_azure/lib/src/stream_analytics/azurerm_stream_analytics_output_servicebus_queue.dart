// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../resource/azurerm_resource_group.dart' show AzurermResourceGroup;
import '../servicebus/azurerm_servicebus_namespace.dart'
    show AzurermServicebusNamespace;
import '../servicebus/azurerm_servicebus_queue.dart'
    show AzurermServicebusQueue;
import '../stream_analytics/azurerm_stream_analytics_job.dart'
    show AzurermStreamAnalyticsJob;

/// Sensitive field paths for `azurerm_stream_analytics_output_servicebus_queue`.
const Set<String> _azurermStreamAnalyticsOutputServicebusQueueSensitive =
    <String>{'shared_access_policy_key'};

/// Stream Analytics Output Servicebus Queue Authentication enum for `authentication_mode`.
extension type const StreamAnalyticsOutputServicebusQueueAuthenticationMode._(
  TfArg<String> _
)
    implements TfArg<String> {
  StreamAnalyticsOutputServicebusQueueAuthenticationMode.variable(String name)
    : this._(TfArg.variable(name));
  StreamAnalyticsOutputServicebusQueueAuthenticationMode.expression(
    String template,
  ) : this._(TfArg.expression(template));
  const StreamAnalyticsOutputServicebusQueueAuthenticationMode.arg(
    TfArg<String> arg,
  ) : this._(arg);

  static const connectionstring =
      StreamAnalyticsOutputServicebusQueueAuthenticationMode._(
        TfArgLiteral('ConnectionString'),
      );
  static const msi = StreamAnalyticsOutputServicebusQueueAuthenticationMode._(
    TfArgLiteral('Msi'),
  );

  static const List<StreamAnalyticsOutputServicebusQueueAuthenticationMode>
  values = [connectionstring, msi];
}

/// Typed helper for the `serialization` block of
/// `azurerm_stream_analytics_output_servicebus_queue` (derived from provider schema).
@immutable
final class StreamAnalyticsOutputServicebusQueueSerialization {
  const StreamAnalyticsOutputServicebusQueueSerialization({
    this.encoding,
    this.fieldDelimiter,
    this.format,
    required this.type,
  });

  final StreamAnalyticsOutputServicebusQueueEncoding? encoding;

  final StreamAnalyticsOutputServicebusQueueFieldDelimiter? fieldDelimiter;

  final StreamAnalyticsOutputServicebusQueueFormat? format;

  final StreamAnalyticsOutputServicebusQueueType type;

  @internal
  Map<String, Object?> encode() => {
    'encoding': ?encoding?.toTfJson(),
    'field_delimiter': ?fieldDelimiter?.toTfJson(),
    'format': ?format?.toTfJson(),
    'type': type.toTfJson(),
  };
}

/// `encoding` — derived from the provider schema description.
extension type const StreamAnalyticsOutputServicebusQueueEncoding._(
  TfArg<String> _
)
    implements TfArg<String> {
  StreamAnalyticsOutputServicebusQueueEncoding.variable(String name)
    : this._(TfArg.variable(name));
  StreamAnalyticsOutputServicebusQueueEncoding.expression(String template)
    : this._(TfArg.expression(template));
  const StreamAnalyticsOutputServicebusQueueEncoding.arg(TfArg<String> arg)
    : this._(arg);

  static const utf8 = StreamAnalyticsOutputServicebusQueueEncoding._(
    TfArgLiteral('UTF8'),
  );

  static const List<StreamAnalyticsOutputServicebusQueueEncoding> values = [
    utf8,
  ];
}

/// `field_delimiter` — derived from the provider schema description.
extension type const StreamAnalyticsOutputServicebusQueueFieldDelimiter._(
  TfArg<String> _
)
    implements TfArg<String> {
  StreamAnalyticsOutputServicebusQueueFieldDelimiter.variable(String name)
    : this._(TfArg.variable(name));
  StreamAnalyticsOutputServicebusQueueFieldDelimiter.expression(String template)
    : this._(TfArg.expression(template));
  const StreamAnalyticsOutputServicebusQueueFieldDelimiter.arg(
    TfArg<String> arg,
  ) : this._(arg);

  static const value = StreamAnalyticsOutputServicebusQueueFieldDelimiter._(
    TfArgLiteral(' '),
  );
  static const value2 = StreamAnalyticsOutputServicebusQueueFieldDelimiter._(
    TfArgLiteral(','),
  );
  static const value3 = StreamAnalyticsOutputServicebusQueueFieldDelimiter._(
    TfArgLiteral('\t'),
  );
  static const value4 = StreamAnalyticsOutputServicebusQueueFieldDelimiter._(
    TfArgLiteral('|'),
  );
  static const value5 = StreamAnalyticsOutputServicebusQueueFieldDelimiter._(
    TfArgLiteral(';'),
  );

  static const List<StreamAnalyticsOutputServicebusQueueFieldDelimiter> values =
      [value, value2, value3, value4, value5];
}

/// `format` — derived from the provider schema description.
extension type const StreamAnalyticsOutputServicebusQueueFormat._(
  TfArg<String> _
)
    implements TfArg<String> {
  StreamAnalyticsOutputServicebusQueueFormat.variable(String name)
    : this._(TfArg.variable(name));
  StreamAnalyticsOutputServicebusQueueFormat.expression(String template)
    : this._(TfArg.expression(template));
  const StreamAnalyticsOutputServicebusQueueFormat.arg(TfArg<String> arg)
    : this._(arg);

  static const array = StreamAnalyticsOutputServicebusQueueFormat._(
    TfArgLiteral('Array'),
  );
  static const lineseparated = StreamAnalyticsOutputServicebusQueueFormat._(
    TfArgLiteral('LineSeparated'),
  );

  static const List<StreamAnalyticsOutputServicebusQueueFormat> values = [
    array,
    lineseparated,
  ];
}

/// `type` — derived from the provider schema description.
extension type const StreamAnalyticsOutputServicebusQueueType._(TfArg<String> _)
    implements TfArg<String> {
  StreamAnalyticsOutputServicebusQueueType.variable(String name)
    : this._(TfArg.variable(name));
  StreamAnalyticsOutputServicebusQueueType.expression(String template)
    : this._(TfArg.expression(template));
  const StreamAnalyticsOutputServicebusQueueType.arg(TfArg<String> arg)
    : this._(arg);

  static const avro = StreamAnalyticsOutputServicebusQueueType._(
    TfArgLiteral('Avro'),
  );
  static const csv = StreamAnalyticsOutputServicebusQueueType._(
    TfArgLiteral('Csv'),
  );
  static const json = StreamAnalyticsOutputServicebusQueueType._(
    TfArgLiteral('Json'),
  );
  static const parquet = StreamAnalyticsOutputServicebusQueueType._(
    TfArgLiteral('Parquet'),
  );

  static const List<StreamAnalyticsOutputServicebusQueueType> values = [
    avro,
    csv,
    json,
    parquet,
  ];
}

/// Factory wrapper for `azurerm_stream_analytics_output_servicebus_queue`.
///
/// Manages a Stream Analytics Output to a ServiceBus Queue.
final class AzurermStreamAnalyticsOutputServicebusQueue extends Resource {
  AzurermStreamAnalyticsOutputServicebusQueue(
    super.localName, {
    StreamAnalyticsOutputServicebusQueueAuthenticationMode? authenticationMode,
    required TfArg<String> name,
    TfArg<List<String>>? propertyColumns,
    required RefTo<AzurermServicebusQueue> queueName,
    required RefTo<AzurermResourceGroup> resourceGroupName,
    required RefTo<AzurermServicebusNamespace> servicebusNamespace,
    Sensitive<String>? sharedAccessPolicyKey,
    TfArg<String>? sharedAccessPolicyName,
    required RefTo<AzurermStreamAnalyticsJob> streamAnalyticsJobName,
    TfArg<Map<String, String>>? systemPropertyColumns,
    required StreamAnalyticsOutputServicebusQueueSerialization serialization,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'authentication_mode': ?authenticationMode,
           'name': name,
           'property_columns': ?propertyColumns,
           'queue_name': queueName.encodeAs('name'),
           'resource_group_name': resourceGroupName.encodeAs('name'),
           'servicebus_namespace': servicebusNamespace.encodeAs('name'),
           'shared_access_policy_key': ?sharedAccessPolicyKey,
           'shared_access_policy_name': ?sharedAccessPolicyName,
           'stream_analytics_job_name': streamAnalyticsJobName.encodeAs('name'),
           'system_property_columns': ?systemPropertyColumns,
           'serialization': TfArg.literal(serialization.encode()),
         },
       );

  static const String tfType =
      'azurerm_stream_analytics_output_servicebus_queue';

  @override
  Set<String> get sensitiveFields =>
      _azurermStreamAnalyticsOutputServicebusQueueSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermStreamAnalyticsOutputServicebusQueue>`.
  RefTo<AzurermStreamAnalyticsOutputServicebusQueue> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `authentication_mode` attribute.
  TfRef<String> get authenticationMode =>
      TfRef.attribute<String>(this, 'authentication_mode');

  /// Reference to `property_columns` attribute.
  TfRef<List<String>> get propertyColumns =>
      TfRef.attribute<List<String>>(this, 'property_columns');

  /// Reference to `queue_name` attribute.
  TfRef<String> get queueName => TfRef.attribute<String>(this, 'queue_name');

  /// Reference to `resource_group_name` attribute.
  TfRef<String> get resourceGroupName =>
      TfRef.attribute<String>(this, 'resource_group_name');

  /// Reference to `servicebus_namespace` attribute.
  TfRef<String> get servicebusNamespace =>
      TfRef.attribute<String>(this, 'servicebus_namespace');

  /// Reference to `shared_access_policy_key` attribute.
  TfRef<String> get sharedAccessPolicyKey =>
      TfRef.attribute<String>(this, 'shared_access_policy_key');

  /// Reference to `shared_access_policy_name` attribute.
  TfRef<String> get sharedAccessPolicyName =>
      TfRef.attribute<String>(this, 'shared_access_policy_name');

  /// Reference to `stream_analytics_job_name` attribute.
  TfRef<String> get streamAnalyticsJobName =>
      TfRef.attribute<String>(this, 'stream_analytics_job_name');

  /// Reference to `system_property_columns` attribute.
  TfRef<Map<String, String>> get systemPropertyColumns =>
      TfRef.attribute<Map<String, String>>(this, 'system_property_columns');
}
