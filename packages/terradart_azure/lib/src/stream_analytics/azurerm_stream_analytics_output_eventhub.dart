// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../eventhub/azurerm_eventhub.dart' show AzurermEventhub;
import '../eventhub/azurerm_eventhub_namespace.dart'
    show AzurermEventhubNamespace;
import '../resource/azurerm_resource_group.dart' show AzurermResourceGroup;
import '../stream_analytics/azurerm_stream_analytics_job.dart'
    show AzurermStreamAnalyticsJob;

/// Sensitive field paths for `azurerm_stream_analytics_output_eventhub`.
const Set<String> _azurermStreamAnalyticsOutputEventhubSensitive = <String>{
  'shared_access_policy_key',
};

/// Stream Analytics Output Eventhub Authentication enum for `authentication_mode`.
extension type const StreamAnalyticsOutputEventhubAuthenticationMode._(
  TfArg<String> _
)
    implements TfArg<String> {
  StreamAnalyticsOutputEventhubAuthenticationMode.variable(String name)
    : this._(TfArg.variable(name));
  StreamAnalyticsOutputEventhubAuthenticationMode.expression(String template)
    : this._(TfArg.expression(template));
  const StreamAnalyticsOutputEventhubAuthenticationMode.arg(TfArg<String> arg)
    : this._(arg);

  static const msi = StreamAnalyticsOutputEventhubAuthenticationMode._(
    TfArgLiteral('Msi'),
  );
  static const connectionstring =
      StreamAnalyticsOutputEventhubAuthenticationMode._(
        TfArgLiteral('ConnectionString'),
      );

  static const List<StreamAnalyticsOutputEventhubAuthenticationMode> values = [
    msi,
    connectionstring,
  ];
}

/// Typed helper for the `serialization` block of
/// `azurerm_stream_analytics_output_eventhub` (derived from provider schema).
@immutable
final class StreamAnalyticsOutputEventhubSerialization {
  const StreamAnalyticsOutputEventhubSerialization({
    this.encoding,
    this.fieldDelimiter,
    this.format,
    required this.type,
  });

  final StreamAnalyticsOutputEventhubEncoding? encoding;

  final StreamAnalyticsOutputEventhubFieldDelimiter? fieldDelimiter;

  final StreamAnalyticsOutputEventhubFormat? format;

  final StreamAnalyticsOutputEventhubType type;

  @internal
  Map<String, Object?> encode() => {
    'encoding': ?encoding?.toTfJson(),
    'field_delimiter': ?fieldDelimiter?.toTfJson(),
    'format': ?format?.toTfJson(),
    'type': type.toTfJson(),
  };
}

/// `encoding` — derived from the provider schema description.
extension type const StreamAnalyticsOutputEventhubEncoding._(TfArg<String> _)
    implements TfArg<String> {
  StreamAnalyticsOutputEventhubEncoding.variable(String name)
    : this._(TfArg.variable(name));
  StreamAnalyticsOutputEventhubEncoding.expression(String template)
    : this._(TfArg.expression(template));
  const StreamAnalyticsOutputEventhubEncoding.arg(TfArg<String> arg)
    : this._(arg);

  static const utf8 = StreamAnalyticsOutputEventhubEncoding._(
    TfArgLiteral('UTF8'),
  );

  static const List<StreamAnalyticsOutputEventhubEncoding> values = [utf8];
}

/// `field_delimiter` — derived from the provider schema description.
extension type const StreamAnalyticsOutputEventhubFieldDelimiter._(
  TfArg<String> _
)
    implements TfArg<String> {
  StreamAnalyticsOutputEventhubFieldDelimiter.variable(String name)
    : this._(TfArg.variable(name));
  StreamAnalyticsOutputEventhubFieldDelimiter.expression(String template)
    : this._(TfArg.expression(template));
  const StreamAnalyticsOutputEventhubFieldDelimiter.arg(TfArg<String> arg)
    : this._(arg);

  static const value = StreamAnalyticsOutputEventhubFieldDelimiter._(
    TfArgLiteral(' '),
  );
  static const value2 = StreamAnalyticsOutputEventhubFieldDelimiter._(
    TfArgLiteral(','),
  );
  static const value3 = StreamAnalyticsOutputEventhubFieldDelimiter._(
    TfArgLiteral('\t'),
  );
  static const value4 = StreamAnalyticsOutputEventhubFieldDelimiter._(
    TfArgLiteral('|'),
  );
  static const value5 = StreamAnalyticsOutputEventhubFieldDelimiter._(
    TfArgLiteral(';'),
  );

  static const List<StreamAnalyticsOutputEventhubFieldDelimiter> values = [
    value,
    value2,
    value3,
    value4,
    value5,
  ];
}

/// `format` — derived from the provider schema description.
extension type const StreamAnalyticsOutputEventhubFormat._(TfArg<String> _)
    implements TfArg<String> {
  StreamAnalyticsOutputEventhubFormat.variable(String name)
    : this._(TfArg.variable(name));
  StreamAnalyticsOutputEventhubFormat.expression(String template)
    : this._(TfArg.expression(template));
  const StreamAnalyticsOutputEventhubFormat.arg(TfArg<String> arg)
    : this._(arg);

  static const array = StreamAnalyticsOutputEventhubFormat._(
    TfArgLiteral('Array'),
  );
  static const lineseparated = StreamAnalyticsOutputEventhubFormat._(
    TfArgLiteral('LineSeparated'),
  );

  static const List<StreamAnalyticsOutputEventhubFormat> values = [
    array,
    lineseparated,
  ];
}

/// `type` — derived from the provider schema description.
extension type const StreamAnalyticsOutputEventhubType._(TfArg<String> _)
    implements TfArg<String> {
  StreamAnalyticsOutputEventhubType.variable(String name)
    : this._(TfArg.variable(name));
  StreamAnalyticsOutputEventhubType.expression(String template)
    : this._(TfArg.expression(template));
  const StreamAnalyticsOutputEventhubType.arg(TfArg<String> arg) : this._(arg);

  static const avro = StreamAnalyticsOutputEventhubType._(TfArgLiteral('Avro'));
  static const csv = StreamAnalyticsOutputEventhubType._(TfArgLiteral('Csv'));
  static const json = StreamAnalyticsOutputEventhubType._(TfArgLiteral('Json'));
  static const parquet = StreamAnalyticsOutputEventhubType._(
    TfArgLiteral('Parquet'),
  );

  static const List<StreamAnalyticsOutputEventhubType> values = [
    avro,
    csv,
    json,
    parquet,
  ];
}

/// Factory wrapper for `azurerm_stream_analytics_output_eventhub`.
///
/// Manages a Stream Analytics Output to an EventHub.
final class AzurermStreamAnalyticsOutputEventhub extends Resource {
  AzurermStreamAnalyticsOutputEventhub(
    super.localName, {
    StreamAnalyticsOutputEventhubAuthenticationMode? authenticationMode,
    required RefTo<AzurermEventhub> eventhubName,
    required TfArg<String> name,
    TfArg<String>? partitionKey,
    TfArg<List<String>>? propertyColumns,
    required RefTo<AzurermResourceGroup> resourceGroupName,
    required RefTo<AzurermEventhubNamespace> servicebusNamespace,
    Sensitive<String>? sharedAccessPolicyKey,
    TfArg<String>? sharedAccessPolicyName,
    required RefTo<AzurermStreamAnalyticsJob> streamAnalyticsJobName,
    required StreamAnalyticsOutputEventhubSerialization serialization,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'authentication_mode': ?authenticationMode,
           'eventhub_name': eventhubName.encodeAs('name'),
           'name': name,
           'partition_key': ?partitionKey,
           'property_columns': ?propertyColumns,
           'resource_group_name': resourceGroupName.encodeAs('name'),
           'servicebus_namespace': servicebusNamespace.encodeAs('name'),
           'shared_access_policy_key': ?sharedAccessPolicyKey,
           'shared_access_policy_name': ?sharedAccessPolicyName,
           'stream_analytics_job_name': streamAnalyticsJobName.encodeAs('name'),
           'serialization': TfArg.literal(serialization.encode()),
         },
       );

  static const String tfType = 'azurerm_stream_analytics_output_eventhub';

  @override
  Set<String> get sensitiveFields =>
      _azurermStreamAnalyticsOutputEventhubSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermStreamAnalyticsOutputEventhub>`.
  RefTo<AzurermStreamAnalyticsOutputEventhub> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `authentication_mode` attribute.
  TfRef<String> get authenticationMode =>
      TfRef.attribute<String>(this, 'authentication_mode');

  /// Reference to `eventhub_name` attribute.
  TfRef<String> get eventhubName =>
      TfRef.attribute<String>(this, 'eventhub_name');

  /// Reference to `partition_key` attribute.
  TfRef<String> get partitionKey =>
      TfRef.attribute<String>(this, 'partition_key');

  /// Reference to `property_columns` attribute.
  TfRef<List<String>> get propertyColumns =>
      TfRef.attribute<List<String>>(this, 'property_columns');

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
