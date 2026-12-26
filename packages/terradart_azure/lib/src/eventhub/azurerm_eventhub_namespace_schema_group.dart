// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../eventhub/azurerm_eventhub_namespace.dart'
    show AzurermEventhubNamespace;

/// Sensitive field paths for `azurerm_eventhub_namespace_schema_group`.
const Set<String> _azurermEventhubNamespaceSchemaGroupSensitive = <String>{};

/// Eventhub Namespace Schema Group Schema enum for `schema_compatibility`.
extension type const EventhubNamespaceSchemaGroupSchemaCompatibility._(
  TfArg<String> _
)
    implements TfArg<String> {
  EventhubNamespaceSchemaGroupSchemaCompatibility.variable(String name)
    : this._(TfArg.variable(name));
  EventhubNamespaceSchemaGroupSchemaCompatibility.expression(String template)
    : this._(TfArg.expression(template));
  const EventhubNamespaceSchemaGroupSchemaCompatibility.arg(TfArg<String> arg)
    : this._(arg);

  static const backward = EventhubNamespaceSchemaGroupSchemaCompatibility._(
    TfArgLiteral('Backward'),
  );
  static const forward = EventhubNamespaceSchemaGroupSchemaCompatibility._(
    TfArgLiteral('Forward'),
  );
  static const none = EventhubNamespaceSchemaGroupSchemaCompatibility._(
    TfArgLiteral('None'),
  );

  static const List<EventhubNamespaceSchemaGroupSchemaCompatibility> values = [
    backward,
    forward,
    none,
  ];
}

/// Eventhub Namespace Schema Group Schema enum for `schema_type`.
extension type const EventhubNamespaceSchemaGroupSchemaType._(TfArg<String> _)
    implements TfArg<String> {
  EventhubNamespaceSchemaGroupSchemaType.variable(String name)
    : this._(TfArg.variable(name));
  EventhubNamespaceSchemaGroupSchemaType.expression(String template)
    : this._(TfArg.expression(template));
  const EventhubNamespaceSchemaGroupSchemaType.arg(TfArg<String> arg)
    : this._(arg);

  static const unknown = EventhubNamespaceSchemaGroupSchemaType._(
    TfArgLiteral('Unknown'),
  );
  static const avro = EventhubNamespaceSchemaGroupSchemaType._(
    TfArgLiteral('Avro'),
  );
  static const json = EventhubNamespaceSchemaGroupSchemaType._(
    TfArgLiteral('Json'),
  );

  static const List<EventhubNamespaceSchemaGroupSchemaType> values = [
    unknown,
    avro,
    json,
  ];
}

/// Factory wrapper for `azurerm_eventhub_namespace_schema_group`.
///
/// Manages a Schema Group for an EventHub Namespace.
final class AzurermEventhubNamespaceSchemaGroup extends Resource {
  AzurermEventhubNamespaceSchemaGroup(
    super.localName, {
    required TfArg<String> name,
    required RefTo<AzurermEventhubNamespace> namespaceId,
    required EventhubNamespaceSchemaGroupSchemaCompatibility
    schemaCompatibility,
    required EventhubNamespaceSchemaGroupSchemaType schemaType,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'name': name,
           'namespace_id': namespaceId.encodeAs('id'),
           'schema_compatibility': schemaCompatibility,
           'schema_type': schemaType,
         },
       );

  static const String tfType = 'azurerm_eventhub_namespace_schema_group';

  @override
  Set<String> get sensitiveFields =>
      _azurermEventhubNamespaceSchemaGroupSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermEventhubNamespaceSchemaGroup>`.
  RefTo<AzurermEventhubNamespaceSchemaGroup> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `namespace_id` attribute.
  TfRef<String> get namespaceId =>
      TfRef.attribute<String>(this, 'namespace_id');

  /// Reference to `schema_compatibility` attribute.
  TfRef<String> get schemaCompatibility =>
      TfRef.attribute<String>(this, 'schema_compatibility');

  /// Reference to `schema_type` attribute.
  TfRef<String> get schemaType => TfRef.attribute<String>(this, 'schema_type');
}
