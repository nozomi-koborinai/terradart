// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../eventhub/azurerm_eventhub.dart' show AzurermEventhub;
import '../eventhub/azurerm_eventhub_consumer_group.dart'
    show AzurermEventhubConsumerGroup;
import '../eventhub/azurerm_eventhub_namespace.dart'
    show AzurermEventhubNamespace;
import '../resource/azurerm_resource_group.dart' show AzurermResourceGroup;
import '../stream_analytics/azurerm_stream_analytics_job.dart'
    show AzurermStreamAnalyticsJob;

/// Sensitive field paths for `azurerm_stream_analytics_stream_input_eventhub`.
const Set<String> _azurermStreamAnalyticsStreamInputEventhubSensitive =
    <String>{'shared_access_policy_key'};

/// Stream Analytics Stream Input Eventhub Authentication enum for `authentication_mode`.
extension type const StreamAnalyticsStreamInputEventhubAuthenticationMode._(
  TfArg<String> _
)
    implements TfArg<String> {
  StreamAnalyticsStreamInputEventhubAuthenticationMode.variable(String name)
    : this._(TfArg.variable(name));
  StreamAnalyticsStreamInputEventhubAuthenticationMode.expression(
    String template,
  ) : this._(TfArg.expression(template));
  const StreamAnalyticsStreamInputEventhubAuthenticationMode.arg(
    TfArg<String> arg,
  ) : this._(arg);

  static const msi = StreamAnalyticsStreamInputEventhubAuthenticationMode._(
    TfArgLiteral('Msi'),
  );
  static const connectionstring =
      StreamAnalyticsStreamInputEventhubAuthenticationMode._(
        TfArgLiteral('ConnectionString'),
      );

  static const List<StreamAnalyticsStreamInputEventhubAuthenticationMode>
  values = [msi, connectionstring];
}

/// Typed helper for the `serialization` block of
/// `azurerm_stream_analytics_stream_input_eventhub` (derived from provider schema).
@immutable
final class StreamAnalyticsStreamInputEventhubSerialization {
  const StreamAnalyticsStreamInputEventhubSerialization({
    this.encoding,
    this.fieldDelimiter,
    required this.type,
  });

  final StreamAnalyticsStreamInputEventhubEncoding? encoding;

  final StreamAnalyticsStreamInputEventhubFieldDelimiter? fieldDelimiter;

  final StreamAnalyticsStreamInputEventhubType type;

  @internal
  Map<String, Object?> encode() => {
    'encoding': ?encoding?.toTfJson(),
    'field_delimiter': ?fieldDelimiter?.toTfJson(),
    'type': type.toTfJson(),
  };
}

/// `encoding` — derived from the provider schema description.
extension type const StreamAnalyticsStreamInputEventhubEncoding._(
  TfArg<String> _
)
    implements TfArg<String> {
  StreamAnalyticsStreamInputEventhubEncoding.variable(String name)
    : this._(TfArg.variable(name));
  StreamAnalyticsStreamInputEventhubEncoding.expression(String template)
    : this._(TfArg.expression(template));
  const StreamAnalyticsStreamInputEventhubEncoding.arg(TfArg<String> arg)
    : this._(arg);

  static const utf8 = StreamAnalyticsStreamInputEventhubEncoding._(
    TfArgLiteral('UTF8'),
  );

  static const List<StreamAnalyticsStreamInputEventhubEncoding> values = [utf8];
}

/// `field_delimiter` — derived from the provider schema description.
extension type const StreamAnalyticsStreamInputEventhubFieldDelimiter._(
  TfArg<String> _
)
    implements TfArg<String> {
  StreamAnalyticsStreamInputEventhubFieldDelimiter.variable(String name)
    : this._(TfArg.variable(name));
  StreamAnalyticsStreamInputEventhubFieldDelimiter.expression(String template)
    : this._(TfArg.expression(template));
  const StreamAnalyticsStreamInputEventhubFieldDelimiter.arg(TfArg<String> arg)
    : this._(arg);

  static const value = StreamAnalyticsStreamInputEventhubFieldDelimiter._(
    TfArgLiteral(' '),
  );
  static const value2 = StreamAnalyticsStreamInputEventhubFieldDelimiter._(
    TfArgLiteral(','),
  );
  static const value3 = StreamAnalyticsStreamInputEventhubFieldDelimiter._(
    TfArgLiteral('\t'),
  );
  static const value4 = StreamAnalyticsStreamInputEventhubFieldDelimiter._(
    TfArgLiteral('|'),
  );
  static const value5 = StreamAnalyticsStreamInputEventhubFieldDelimiter._(
    TfArgLiteral(';'),
  );

  static const List<StreamAnalyticsStreamInputEventhubFieldDelimiter> values = [
    value,
    value2,
    value3,
    value4,
    value5,
  ];
}

/// `type` — derived from the provider schema description.
extension type const StreamAnalyticsStreamInputEventhubType._(TfArg<String> _)
    implements TfArg<String> {
  StreamAnalyticsStreamInputEventhubType.variable(String name)
    : this._(TfArg.variable(name));
  StreamAnalyticsStreamInputEventhubType.expression(String template)
    : this._(TfArg.expression(template));
  const StreamAnalyticsStreamInputEventhubType.arg(TfArg<String> arg)
    : this._(arg);

  static const avro = StreamAnalyticsStreamInputEventhubType._(
    TfArgLiteral('Avro'),
  );
  static const csv = StreamAnalyticsStreamInputEventhubType._(
    TfArgLiteral('Csv'),
  );
  static const json = StreamAnalyticsStreamInputEventhubType._(
    TfArgLiteral('Json'),
  );

  static const List<StreamAnalyticsStreamInputEventhubType> values = [
    avro,
    csv,
    json,
  ];
}

/// Factory wrapper for `azurerm_stream_analytics_stream_input_eventhub`.
///
/// Manages a Stream Analytics Stream Input EventHub.
final class AzurermStreamAnalyticsStreamInputEventhub extends Resource {
  AzurermStreamAnalyticsStreamInputEventhub(
    super.localName, {
    StreamAnalyticsStreamInputEventhubAuthenticationMode? authenticationMode,
    RefTo<AzurermEventhubConsumerGroup>? eventhubConsumerGroupName,
    required RefTo<AzurermEventhub> eventhubName,
    required TfArg<String> name,
    TfArg<String>? partitionKey,
    required RefTo<AzurermResourceGroup> resourceGroupName,
    required RefTo<AzurermEventhubNamespace> servicebusNamespace,
    Sensitive<String>? sharedAccessPolicyKey,
    TfArg<String>? sharedAccessPolicyName,
    required RefTo<AzurermStreamAnalyticsJob> streamAnalyticsJobName,
    required StreamAnalyticsStreamInputEventhubSerialization serialization,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'authentication_mode': ?authenticationMode,
           'eventhub_consumer_group_name': ?eventhubConsumerGroupName?.encodeAs(
             'name',
           ),
           'eventhub_name': eventhubName.encodeAs('name'),
           'name': name,
           'partition_key': ?partitionKey,
           'resource_group_name': resourceGroupName.encodeAs('name'),
           'servicebus_namespace': servicebusNamespace.encodeAs('name'),
           'shared_access_policy_key': ?sharedAccessPolicyKey,
           'shared_access_policy_name': ?sharedAccessPolicyName,
           'stream_analytics_job_name': streamAnalyticsJobName.encodeAs('name'),
           'serialization': TfArg.literal(serialization.encode()),
         },
       );

  static const String tfType = 'azurerm_stream_analytics_stream_input_eventhub';

  @override
  Set<String> get sensitiveFields =>
      _azurermStreamAnalyticsStreamInputEventhubSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermStreamAnalyticsStreamInputEventhub>`.
  RefTo<AzurermStreamAnalyticsStreamInputEventhub> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `authentication_mode` attribute.
  TfRef<String> get authenticationMode =>
      TfRef.attribute<String>(this, 'authentication_mode');

  /// Reference to `eventhub_consumer_group_name` attribute.
  TfRef<String> get eventhubConsumerGroupName =>
      TfRef.attribute<String>(this, 'eventhub_consumer_group_name');

  /// Reference to `eventhub_name` attribute.
  TfRef<String> get eventhubName =>
      TfRef.attribute<String>(this, 'eventhub_name');

  /// Reference to `partition_key` attribute.
  TfRef<String> get partitionKey =>
      TfRef.attribute<String>(this, 'partition_key');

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
}
