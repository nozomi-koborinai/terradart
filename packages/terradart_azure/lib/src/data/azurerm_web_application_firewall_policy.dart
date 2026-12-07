// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
// ignore_for_file: prefer_relative_imports
import 'package:terradart_core/terradart_core.dart';
import '../network/azurerm_web_application_firewall_policy.dart';
import '../resource/azurerm_resource_group.dart' show AzurermResourceGroup;

/// Sensitive field paths for `azurerm_web_application_firewall_policy`.
const Set<String> _azurermWebApplicationFirewallPolicySensitive = <String>{};

/// Factory wrapper for `azurerm_web_application_firewall_policy`.
///
/// Use this data source to access information about an existing Web Application
/// Firewall Policy.
final class DataAzurermWebApplicationFirewallPolicy extends Data {
  static const String tfType = 'azurerm_web_application_firewall_policy';

  DataAzurermWebApplicationFirewallPolicy(
    super.localName, {
    required TfArg<String> name,
    required RefTo<AzurermResourceGroup> resourceGroupName,
    TfArg<Map<String, String>>? tags,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'name': name,
           'resource_group_name': resourceGroupName.encodeAs('name'),
           'tags': ?tags,
         },
       );

  @override
  Set<String> get sensitiveFields =>
      _azurermWebApplicationFirewallPolicySensitive;

  /// A reference to the `azurerm_web_application_firewall_policy` this data source reads, for
  /// arguments typed `RefTo<AzurermWebApplicationFirewallPolicy>`.
  RefTo<AzurermWebApplicationFirewallPolicy> get ref =>
      RefTo.read(this); // ignore: invalid_use_of_internal_member

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `resource_group_name` attribute.
  TfRef<String> get resourceGroupName =>
      TfRef.attribute<String>(this, 'resource_group_name');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');
}
