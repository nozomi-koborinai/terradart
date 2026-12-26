// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../iothub/azurerm_iothub.dart' show AzurermIothub;
import '../resource/azurerm_resource_group.dart' show AzurermResourceGroup;

/// Sensitive field paths for `azurerm_iothub_fallback_route`.
const Set<String> _azurermIothubFallbackRouteSensitive = <String>{};

/// Iothub Fallback Route enum for `source`.
extension type const IothubFallbackRouteSource._(TfArg<String> _)
    implements TfArg<String> {
  IothubFallbackRouteSource.variable(String name)
    : this._(TfArg.variable(name));
  IothubFallbackRouteSource.expression(String template)
    : this._(TfArg.expression(template));
  const IothubFallbackRouteSource.arg(TfArg<String> arg) : this._(arg);

  static const deviceConnectionStateEvents = IothubFallbackRouteSource._(
    TfArgLiteral('DeviceConnectionStateEvents'),
  );
  static const deviceJobLifecycleEvents = IothubFallbackRouteSource._(
    TfArgLiteral('DeviceJobLifecycleEvents'),
  );
  static const deviceLifecycleEvents = IothubFallbackRouteSource._(
    TfArgLiteral('DeviceLifecycleEvents'),
  );
  static const deviceMessages = IothubFallbackRouteSource._(
    TfArgLiteral('DeviceMessages'),
  );
  static const digitalTwinChangeEvents = IothubFallbackRouteSource._(
    TfArgLiteral('DigitalTwinChangeEvents'),
  );
  static const invalid = IothubFallbackRouteSource._(TfArgLiteral('Invalid'));
  static const twinChangeEvents = IothubFallbackRouteSource._(
    TfArgLiteral('TwinChangeEvents'),
  );

  static const List<IothubFallbackRouteSource> values = [
    deviceConnectionStateEvents,
    deviceJobLifecycleEvents,
    deviceLifecycleEvents,
    deviceMessages,
    digitalTwinChangeEvents,
    invalid,
    twinChangeEvents,
  ];
}

/// Factory wrapper for `azurerm_iothub_fallback_route`.
///
/// Manages an IotHub Fallback Route.
final class AzurermIothubFallbackRoute extends Resource {
  AzurermIothubFallbackRoute(
    super.localName, {
    TfArg<String>? condition,
    required TfArg<bool> enabled,
    required TfArg<List<String>> endpointNames,
    required RefTo<AzurermIothub> iothubName,
    required RefTo<AzurermResourceGroup> resourceGroupName,
    IothubFallbackRouteSource? source,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'condition': ?condition,
           'enabled': enabled,
           'endpoint_names': endpointNames,
           'iothub_name': iothubName.encodeAs('name'),
           'resource_group_name': resourceGroupName.encodeAs('name'),
           'source': ?source,
         },
       );

  static const String tfType = 'azurerm_iothub_fallback_route';

  @override
  Set<String> get sensitiveFields => _azurermIothubFallbackRouteSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermIothubFallbackRoute>`.
  RefTo<AzurermIothubFallbackRoute> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `condition` attribute.
  TfRef<String> get condition => TfRef.attribute<String>(this, 'condition');

  /// Reference to `enabled` attribute.
  TfRef<bool> get enabled => TfRef.attribute<bool>(this, 'enabled');

  /// Reference to `endpoint_names` attribute.
  TfRef<List<String>> get endpointNames =>
      TfRef.attribute<List<String>>(this, 'endpoint_names');

  /// Reference to `iothub_name` attribute.
  TfRef<String> get iothubName => TfRef.attribute<String>(this, 'iothub_name');

  /// Reference to `resource_group_name` attribute.
  TfRef<String> get resourceGroupName =>
      TfRef.attribute<String>(this, 'resource_group_name');

  /// Reference to `source` attribute.
  TfRef<String> get source => TfRef.attribute<String>(this, 'source');
}
