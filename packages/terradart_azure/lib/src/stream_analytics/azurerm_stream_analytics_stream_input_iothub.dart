// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../iothub/azurerm_iothub.dart' show AzurermIothub;
import '../resource/azurerm_resource_group.dart' show AzurermResourceGroup;
import '../stream_analytics/azurerm_stream_analytics_job.dart'
    show AzurermStreamAnalyticsJob;

/// Sensitive field paths for `azurerm_stream_analytics_stream_input_iothub`.
const Set<String> _azurermStreamAnalyticsStreamInputIothubSensitive = <String>{
  'shared_access_policy_key',
};

/// Typed helper for the `serialization` block of
/// `azurerm_stream_analytics_stream_input_iothub` (derived from provider schema).
@immutable
final class StreamAnalyticsStreamInputIothubSerialization {
  const StreamAnalyticsStreamInputIothubSerialization({
    this.encoding,
    this.fieldDelimiter,
    required this.type,
  });

  final StreamAnalyticsStreamInputIothubEncoding? encoding;

  final StreamAnalyticsStreamInputIothubFieldDelimiter? fieldDelimiter;

  final StreamAnalyticsStreamInputIothubType type;

  @internal
  Map<String, Object?> encode() => {
    'encoding': ?encoding?.toTfJson(),
    'field_delimiter': ?fieldDelimiter?.toTfJson(),
    'type': type.toTfJson(),
  };
}

/// `encoding` — derived from the provider schema description.
extension type const StreamAnalyticsStreamInputIothubEncoding._(TfArg<String> _)
    implements TfArg<String> {
  StreamAnalyticsStreamInputIothubEncoding.variable(String name)
    : this._(TfArg.variable(name));
  StreamAnalyticsStreamInputIothubEncoding.expression(String template)
    : this._(TfArg.expression(template));
  const StreamAnalyticsStreamInputIothubEncoding.arg(TfArg<String> arg)
    : this._(arg);

  static const utf8 = StreamAnalyticsStreamInputIothubEncoding._(
    TfArgLiteral('UTF8'),
  );

  static const List<StreamAnalyticsStreamInputIothubEncoding> values = [utf8];
}

/// `field_delimiter` — derived from the provider schema description.
extension type const StreamAnalyticsStreamInputIothubFieldDelimiter._(
  TfArg<String> _
)
    implements TfArg<String> {
  StreamAnalyticsStreamInputIothubFieldDelimiter.variable(String name)
    : this._(TfArg.variable(name));
  StreamAnalyticsStreamInputIothubFieldDelimiter.expression(String template)
    : this._(TfArg.expression(template));
  const StreamAnalyticsStreamInputIothubFieldDelimiter.arg(TfArg<String> arg)
    : this._(arg);

  static const value = StreamAnalyticsStreamInputIothubFieldDelimiter._(
    TfArgLiteral(' '),
  );
  static const value2 = StreamAnalyticsStreamInputIothubFieldDelimiter._(
    TfArgLiteral(','),
  );
  static const value3 = StreamAnalyticsStreamInputIothubFieldDelimiter._(
    TfArgLiteral('\t'),
  );
  static const value4 = StreamAnalyticsStreamInputIothubFieldDelimiter._(
    TfArgLiteral('|'),
  );
  static const value5 = StreamAnalyticsStreamInputIothubFieldDelimiter._(
    TfArgLiteral(';'),
  );

  static const List<StreamAnalyticsStreamInputIothubFieldDelimiter> values = [
    value,
    value2,
    value3,
    value4,
    value5,
  ];
}

/// `type` — derived from the provider schema description.
extension type const StreamAnalyticsStreamInputIothubType._(TfArg<String> _)
    implements TfArg<String> {
  StreamAnalyticsStreamInputIothubType.variable(String name)
    : this._(TfArg.variable(name));
  StreamAnalyticsStreamInputIothubType.expression(String template)
    : this._(TfArg.expression(template));
  const StreamAnalyticsStreamInputIothubType.arg(TfArg<String> arg)
    : this._(arg);

  static const avro = StreamAnalyticsStreamInputIothubType._(
    TfArgLiteral('Avro'),
  );
  static const csv = StreamAnalyticsStreamInputIothubType._(
    TfArgLiteral('Csv'),
  );
  static const json = StreamAnalyticsStreamInputIothubType._(
    TfArgLiteral('Json'),
  );

  static const List<StreamAnalyticsStreamInputIothubType> values = [
    avro,
    csv,
    json,
  ];
}

/// Factory wrapper for `azurerm_stream_analytics_stream_input_iothub`.
///
/// Manages a Stream Analytics Stream Input IoTHub.
final class AzurermStreamAnalyticsStreamInputIothub extends Resource {
  AzurermStreamAnalyticsStreamInputIothub(
    super.localName, {
    required TfArg<String> endpoint,
    required TfArg<String> eventhubConsumerGroupName,
    required RefTo<AzurermIothub> iothubNamespace,
    required TfArg<String> name,
    required RefTo<AzurermResourceGroup> resourceGroupName,
    required Sensitive<String> sharedAccessPolicyKey,
    required TfArg<String> sharedAccessPolicyName,
    required RefTo<AzurermStreamAnalyticsJob> streamAnalyticsJobName,
    required StreamAnalyticsStreamInputIothubSerialization serialization,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'endpoint': endpoint,
           'eventhub_consumer_group_name': eventhubConsumerGroupName,
           'iothub_namespace': iothubNamespace.encodeAs('name'),
           'name': name,
           'resource_group_name': resourceGroupName.encodeAs('name'),
           'shared_access_policy_key': sharedAccessPolicyKey,
           'shared_access_policy_name': sharedAccessPolicyName,
           'stream_analytics_job_name': streamAnalyticsJobName.encodeAs('name'),
           'serialization': TfArg.literal(serialization.encode()),
         },
       );

  static const String tfType = 'azurerm_stream_analytics_stream_input_iothub';

  @override
  Set<String> get sensitiveFields =>
      _azurermStreamAnalyticsStreamInputIothubSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermStreamAnalyticsStreamInputIothub>`.
  RefTo<AzurermStreamAnalyticsStreamInputIothub> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `endpoint` attribute.
  TfRef<String> get endpoint => TfRef.attribute<String>(this, 'endpoint');

  /// Reference to `eventhub_consumer_group_name` attribute.
  TfRef<String> get eventhubConsumerGroupName =>
      TfRef.attribute<String>(this, 'eventhub_consumer_group_name');

  /// Reference to `iothub_namespace` attribute.
  TfRef<String> get iothubNamespace =>
      TfRef.attribute<String>(this, 'iothub_namespace');

  /// Reference to `resource_group_name` attribute.
  TfRef<String> get resourceGroupName =>
      TfRef.attribute<String>(this, 'resource_group_name');

  /// Reference to `shared_access_policy_key` attribute.
  TfRef<String> get sharedAccessPolicyKey =>
      TfRef.attribute<String>(this, 'shared_access_policy_key');

  /// Reference to `shared_access_policy_name` attribute.
  TfRef<String> get sharedAccessPolicyName =>
      TfRef.attribute<String>(this, 'shared_access_policy_name');

  /// Reference to `stream_analytics_job_name` attribute.
  TfRef<String> get streamAnalyticsJobName =>
      TfRef.attribute<String>(this, 'stream_analytics_job_name');
}
