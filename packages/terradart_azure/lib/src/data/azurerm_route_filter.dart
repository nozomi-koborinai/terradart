// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../resource/azurerm_resource_group.dart' show AzurermResourceGroup;
import '../route/azurerm_route_filter.dart';

/// Sensitive field paths for `azurerm_route_filter`.
const Set<String> _azurermRouteFilterSensitive = <String>{};

/// Factory wrapper for `azurerm_route_filter`.
///
/// Use this data source to access information about an existing Route Filter.
final class DataAzurermRouteFilter extends Data {
  DataAzurermRouteFilter(
    super.localName, {
    required TfArg<String> name,
    required RefTo<AzurermResourceGroup> resourceGroupName,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'name': name,
           'resource_group_name': resourceGroupName.encodeAs('name'),
         },
       );

  static const String tfType = 'azurerm_route_filter';

  @override
  Set<String> get sensitiveFields => _azurermRouteFilterSensitive;

  /// A reference to the `azurerm_route_filter` this data source reads, for
  /// arguments typed `RefTo<AzurermRouteFilter>`.
  RefTo<AzurermRouteFilter> get ref => refAs<AzurermRouteFilter>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `rule` attribute.
  TfRef<List<Map<String, Object?>>> get rule =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'rule');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');

  /// Reference to `resource_group_name` attribute.
  TfRef<String> get resourceGroupName =>
      TfRef.attribute<String>(this, 'resource_group_name');
}
