// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../iothub/azurerm_iothub.dart' show AzurermIothub;

/// Sensitive field paths for `azurerm_iot_security_device_group`.
const Set<String> _azurermIotSecurityDeviceGroupSensitive = <String>{};

/// Typed helper for the `allow_rule` block of
/// `azurerm_iot_security_device_group` (derived from provider schema).
@immutable
final class IotSecurityDeviceGroupAllowRule {
  const IotSecurityDeviceGroupAllowRule({
    this.connectionFromIpsNotAllowed,
    this.connectionToIpsNotAllowed,
    this.localUsersNotAllowed,
    this.processesNotAllowed,
  });

  final TfArg<List<String>>? connectionFromIpsNotAllowed;

  final TfArg<List<String>>? connectionToIpsNotAllowed;

  final TfArg<List<String>>? localUsersNotAllowed;

  final TfArg<List<String>>? processesNotAllowed;

  @internal
  Map<String, Object?> encode() => {
    'connection_from_ips_not_allowed': ?connectionFromIpsNotAllowed?.toTfJson(),
    'connection_to_ips_not_allowed': ?connectionToIpsNotAllowed?.toTfJson(),
    'local_users_not_allowed': ?localUsersNotAllowed?.toTfJson(),
    'processes_not_allowed': ?processesNotAllowed?.toTfJson(),
  };
}

/// Typed helper for the `range_rule` block of
/// `azurerm_iot_security_device_group` (derived from provider schema).
@immutable
final class IotSecurityDeviceGroupRangeRule {
  const IotSecurityDeviceGroupRangeRule({
    required this.duration,
    required this.max,
    required this.min,
    required this.type,
  });

  final TfArg<String> duration;

  final TfArg<num> max;

  final TfArg<num> min;

  final IotSecurityDeviceGroupType type;

  @internal
  Map<String, Object?> encode() => {
    'duration': duration.toTfJson(),
    'max': max.toTfJson(),
    'min': min.toTfJson(),
    'type': type.toTfJson(),
  };
}

/// `type` — derived from the provider schema description.
extension type const IotSecurityDeviceGroupType._(TfArg<String> _)
    implements TfArg<String> {
  IotSecurityDeviceGroupType.variable(String name)
    : this._(TfArg.variable(name));
  IotSecurityDeviceGroupType.expression(String template)
    : this._(TfArg.expression(template));
  const IotSecurityDeviceGroupType.arg(TfArg<String> arg) : this._(arg);

  static const activeConnectionsNotInAllowedRange =
      IotSecurityDeviceGroupType._(
        TfArgLiteral('ActiveConnectionsNotInAllowedRange'),
      );
  static const amqpC2dmessagesNotInAllowedRange = IotSecurityDeviceGroupType._(
    TfArgLiteral('AmqpC2DMessagesNotInAllowedRange'),
  );
  static const mqttC2dmessagesNotInAllowedRange = IotSecurityDeviceGroupType._(
    TfArgLiteral('MqttC2DMessagesNotInAllowedRange'),
  );
  static const httpC2dmessagesNotInAllowedRange = IotSecurityDeviceGroupType._(
    TfArgLiteral('HttpC2DMessagesNotInAllowedRange'),
  );
  static const amqpC2drejectedMessagesNotInAllowedRange =
      IotSecurityDeviceGroupType._(
        TfArgLiteral('AmqpC2DRejectedMessagesNotInAllowedRange'),
      );
  static const mqttC2drejectedMessagesNotInAllowedRange =
      IotSecurityDeviceGroupType._(
        TfArgLiteral('MqttC2DRejectedMessagesNotInAllowedRange'),
      );
  static const httpC2drejectedMessagesNotInAllowedRange =
      IotSecurityDeviceGroupType._(
        TfArgLiteral('HttpC2DRejectedMessagesNotInAllowedRange'),
      );
  static const amqpD2cmessagesNotInAllowedRange = IotSecurityDeviceGroupType._(
    TfArgLiteral('AmqpD2CMessagesNotInAllowedRange'),
  );
  static const mqttD2cmessagesNotInAllowedRange = IotSecurityDeviceGroupType._(
    TfArgLiteral('MqttD2CMessagesNotInAllowedRange'),
  );
  static const httpD2cmessagesNotInAllowedRange = IotSecurityDeviceGroupType._(
    TfArgLiteral('HttpD2CMessagesNotInAllowedRange'),
  );
  static const directMethodInvokesNotInAllowedRange =
      IotSecurityDeviceGroupType._(
        TfArgLiteral('DirectMethodInvokesNotInAllowedRange'),
      );
  static const failedLocalLoginsNotInAllowedRange =
      IotSecurityDeviceGroupType._(
        TfArgLiteral('FailedLocalLoginsNotInAllowedRange'),
      );
  static const fileUploadsNotInAllowedRange = IotSecurityDeviceGroupType._(
    TfArgLiteral('FileUploadsNotInAllowedRange'),
  );
  static const queuePurgesNotInAllowedRange = IotSecurityDeviceGroupType._(
    TfArgLiteral('QueuePurgesNotInAllowedRange'),
  );
  static const twinUpdatesNotInAllowedRange = IotSecurityDeviceGroupType._(
    TfArgLiteral('TwinUpdatesNotInAllowedRange'),
  );
  static const unauthorizedOperationsNotInAllowedRange =
      IotSecurityDeviceGroupType._(
        TfArgLiteral('UnauthorizedOperationsNotInAllowedRange'),
      );

  static const List<IotSecurityDeviceGroupType> values = [
    activeConnectionsNotInAllowedRange,
    amqpC2dmessagesNotInAllowedRange,
    mqttC2dmessagesNotInAllowedRange,
    httpC2dmessagesNotInAllowedRange,
    amqpC2drejectedMessagesNotInAllowedRange,
    mqttC2drejectedMessagesNotInAllowedRange,
    httpC2drejectedMessagesNotInAllowedRange,
    amqpD2cmessagesNotInAllowedRange,
    mqttD2cmessagesNotInAllowedRange,
    httpD2cmessagesNotInAllowedRange,
    directMethodInvokesNotInAllowedRange,
    failedLocalLoginsNotInAllowedRange,
    fileUploadsNotInAllowedRange,
    queuePurgesNotInAllowedRange,
    twinUpdatesNotInAllowedRange,
    unauthorizedOperationsNotInAllowedRange,
  ];
}

/// Factory wrapper for `azurerm_iot_security_device_group`.
///
/// Manages an Iot Security Device Group.
final class AzurermIotSecurityDeviceGroup extends Resource {
  AzurermIotSecurityDeviceGroup(
    super.localName, {
    required RefTo<AzurermIothub> iothubId,
    required TfArg<String> name,
    IotSecurityDeviceGroupAllowRule? allowRule,
    List<IotSecurityDeviceGroupRangeRule>? rangeRule,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'iothub_id': iothubId.encodeAs('id'),
           'name': name,
           if (allowRule != null)
             'allow_rule': TfArg.literal(allowRule.encode()),
           if (rangeRule != null)
             'range_rule': TfArg.literal([
               for (final e in rangeRule) e.encode(),
             ]),
         },
       );

  static const String tfType = 'azurerm_iot_security_device_group';

  @override
  Set<String> get sensitiveFields => _azurermIotSecurityDeviceGroupSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermIotSecurityDeviceGroup>`.
  RefTo<AzurermIotSecurityDeviceGroup> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `iothub_id` attribute.
  TfRef<String> get iothubId => TfRef.attribute<String>(this, 'iothub_id');
}
