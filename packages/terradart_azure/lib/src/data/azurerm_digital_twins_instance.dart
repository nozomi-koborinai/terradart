// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
// ignore_for_file: prefer_relative_imports
import 'package:terradart_core/terradart_core.dart';
import '../digital/azurerm_digital_twins_instance.dart';
import '../resource/azurerm_resource_group.dart' show AzurermResourceGroup;

/// Sensitive field paths for `azurerm_digital_twins_instance`.
const Set<String> _azurermDigitalTwinsInstanceSensitive = <String>{};

/// Factory wrapper for `azurerm_digital_twins_instance`.
///
/// Use this data source to access information about an existing Digital Twins
/// instance.
final class DataAzurermDigitalTwinsInstance extends Data {
  static const String tfType = 'azurerm_digital_twins_instance';

  DataAzurermDigitalTwinsInstance(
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
  Set<String> get sensitiveFields => _azurermDigitalTwinsInstanceSensitive;

  /// A reference to the `azurerm_digital_twins_instance` this data source reads, for
  /// arguments typed `RefTo<AzurermDigitalTwinsInstance>`.
  RefTo<AzurermDigitalTwinsInstance> get ref =>
      RefTo.read(this); // ignore: invalid_use_of_internal_member

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `host_name` attribute.
  TfRef<String> get hostName => TfRef.attribute<String>(this, 'host_name');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');

  /// Reference to `resource_group_name` attribute.
  TfRef<String> get resourceGroupName =>
      TfRef.attribute<String>(this, 'resource_group_name');
}
