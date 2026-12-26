// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../api_management/azurerm_api_management.dart'
    show AzurermApiManagement;
import '../api_management/azurerm_api_management_api.dart'
    show AzurermApiManagementApi;
import '../api_management/azurerm_api_management_api_operation.dart'
    show AzurermApiManagementApiOperation;
import '../resource/azurerm_resource_group.dart' show AzurermResourceGroup;

/// Sensitive field paths for `azurerm_api_management_api_operation_policy`.
const Set<String> _azurermApiManagementApiOperationPolicySensitive = <String>{};

/// At most one of `xml_content`, `xml_link` on `azurerm_api_management_api_operation_policy`: the provider rejects
/// more than one, so each variant sets one of them and a
/// null choice sets none.
///
/// Pick one with a dot shorthand: `.xmlContent(...)`.
sealed class ApiManagementApiOperationPolicyXml {
  const ApiManagementApiOperationPolicyXml();

  /// Sets `xml_content`.
  const factory ApiManagementApiOperationPolicyXml.xmlContent(
    TfArg<String> xmlContent,
  ) = ApiManagementApiOperationPolicyXmlContent;

  /// Sets `xml_link`.
  const factory ApiManagementApiOperationPolicyXml.xmlLink(
    TfArg<String> xmlLink,
  ) = ApiManagementApiOperationPolicyXmlLink;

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

/// The [ApiManagementApiOperationPolicyXml.xmlContent] choice: sets `xml_content`.
final class ApiManagementApiOperationPolicyXmlContent
    extends ApiManagementApiOperationPolicyXml {
  const ApiManagementApiOperationPolicyXmlContent(this.xmlContent);

  final TfArg<String> xmlContent;

  @internal
  @override
  String get blockKey => 'xml_content';

  @internal
  @override
  Map<String, Object?> encode() => {'xml_content': xmlContent.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'xml_content': xmlContent};
}

/// The [ApiManagementApiOperationPolicyXml.xmlLink] choice: sets `xml_link`.
final class ApiManagementApiOperationPolicyXmlLink
    extends ApiManagementApiOperationPolicyXml {
  const ApiManagementApiOperationPolicyXmlLink(this.xmlLink);

  final TfArg<String> xmlLink;

  @internal
  @override
  String get blockKey => 'xml_link';

  @internal
  @override
  Map<String, Object?> encode() => {'xml_link': xmlLink.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'xml_link': xmlLink};
}

/// Factory wrapper for `azurerm_api_management_api_operation_policy`.
///
/// Manages an API Management API Operation Policy.
final class AzurermApiManagementApiOperationPolicy extends Resource {
  AzurermApiManagementApiOperationPolicy(
    super.localName, {
    required RefTo<AzurermApiManagement> apiManagementName,
    required RefTo<AzurermApiManagementApi> apiName,
    required RefTo<AzurermApiManagementApiOperation> operationId,
    required RefTo<AzurermResourceGroup> resourceGroupName,
    ApiManagementApiOperationPolicyXml? xml,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'api_management_name': apiManagementName.encodeAs('name'),
           'api_name': apiName.encodeAs('name'),
           'operation_id': operationId.encodeAs('operation_id'),
           'resource_group_name': resourceGroupName.encodeAs('name'),
           ...?xml?.argMap,
         },
       );

  static const String tfType = 'azurerm_api_management_api_operation_policy';

  @override
  Set<String> get sensitiveFields =>
      _azurermApiManagementApiOperationPolicySensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermApiManagementApiOperationPolicy>`.
  RefTo<AzurermApiManagementApiOperationPolicy> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `api_management_name` attribute.
  TfRef<String> get apiManagementName =>
      TfRef.attribute<String>(this, 'api_management_name');

  /// Reference to `api_name` attribute.
  TfRef<String> get apiName => TfRef.attribute<String>(this, 'api_name');

  /// Reference to `operation_id` attribute.
  TfRef<String> get operationId =>
      TfRef.attribute<String>(this, 'operation_id');

  /// Reference to `resource_group_name` attribute.
  TfRef<String> get resourceGroupName =>
      TfRef.attribute<String>(this, 'resource_group_name');

  /// Reference to `xml_content` attribute.
  TfRef<String> get xmlContent => TfRef.attribute<String>(this, 'xml_content');

  /// Reference to `xml_link` attribute.
  TfRef<String> get xmlLink => TfRef.attribute<String>(this, 'xml_link');
}
