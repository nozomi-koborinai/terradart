// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../network/azurerm_network_security_perimeter.dart'
    show AzurermNetworkSecurityPerimeter;
import '../network/azurerm_network_security_perimeter_profile.dart';

/// Sensitive field paths for `azurerm_network_security_perimeter_profile`.
const Set<String> _azurermNetworkSecurityPerimeterProfileSensitive = <String>{};

/// Factory wrapper for `azurerm_network_security_perimeter_profile`.
final class DataAzurermNetworkSecurityPerimeterProfile extends Data {
  DataAzurermNetworkSecurityPerimeterProfile(
    super.localName, {
    required TfArg<String> name,
    required RefTo<AzurermNetworkSecurityPerimeter> networkSecurityPerimeterId,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'name': name,
           'network_security_perimeter_id': networkSecurityPerimeterId.encodeAs(
             'id',
           ),
         },
       );

  static const String tfType = 'azurerm_network_security_perimeter_profile';

  @override
  Set<String> get sensitiveFields =>
      _azurermNetworkSecurityPerimeterProfileSensitive;

  /// A reference to the `azurerm_network_security_perimeter_profile` this data source reads, for
  /// arguments typed `RefTo<AzurermNetworkSecurityPerimeterProfile>`.
  RefTo<AzurermNetworkSecurityPerimeterProfile> get ref =>
      refAs<AzurermNetworkSecurityPerimeterProfile>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `network_security_perimeter_id` attribute.
  TfRef<String> get networkSecurityPerimeterId =>
      TfRef.attribute<String>(this, 'network_security_perimeter_id');
}
