// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
// ignore_for_file: prefer_relative_imports
import 'package:terradart_core/terradart_core.dart';
import '../data_factory/azurerm_data_factory.dart';
import '../resource/azurerm_resource_group.dart' show AzurermResourceGroup;

/// Sensitive field paths for `azurerm_data_factory`.
const Set<String> _azurermDataFactorySensitive = <String>{};

/// Factory wrapper for `azurerm_data_factory`.
///
/// Use this data source to access information about an existing Azure Data
/// Factory (Version 2).
final class DataAzurermDataFactory extends Data {
  static const String tfType = 'azurerm_data_factory';

  DataAzurermDataFactory(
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

  @override
  Set<String> get sensitiveFields => _azurermDataFactorySensitive;

  /// A reference to the `azurerm_data_factory` this data source reads, for
  /// arguments typed `RefTo<AzurermDataFactory>`.
  RefTo<AzurermDataFactory> get ref =>
      RefTo.read(this); // ignore: invalid_use_of_internal_member

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `github_configuration` attribute.
  TfRef<List<Map<String, Object?>>> get githubConfiguration =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'github_configuration');

  /// Reference to `identity` attribute.
  TfRef<List<Map<String, Object?>>> get identity =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'identity');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');

  /// Reference to `vsts_configuration` attribute.
  TfRef<List<Map<String, Object?>>> get vstsConfiguration =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'vsts_configuration');

  /// Reference to `resource_group_name` attribute.
  TfRef<String> get resourceGroupName =>
      TfRef.attribute<String>(this, 'resource_group_name');
}
