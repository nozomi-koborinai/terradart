// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../resource/azurerm_resource_group.dart' show AzurermResourceGroup;
import '../subnet/azurerm_subnet.dart' show AzurermSubnet;

/// Sensitive field paths for `azurerm_private_link_service`.
const Set<String> _azurermPrivateLinkServiceSensitive = <String>{};

/// Exactly one of `destination_ip_address`, `load_balancer_frontend_ip_configuration_ids` on `azurerm_private_link_service`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.destinationIpAddress(...)`.
sealed class PrivateLinkServiceDestination {
  const PrivateLinkServiceDestination();

  /// Sets `destination_ip_address`.
  const factory PrivateLinkServiceDestination.destinationIpAddress(
    TfArg<String> destinationIpAddress,
  ) = PrivateLinkServiceDestinationIpAddress;

  /// Sets `load_balancer_frontend_ip_configuration_ids`.
  const factory PrivateLinkServiceDestination.loadBalancerFrontendIpConfigurationIds(
    TfArg<List<String>> loadBalancerFrontendIpConfigurationIds,
  ) = PrivateLinkServiceDestinationLoadBalancerFrontendIpConfigurationIds;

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

/// The [PrivateLinkServiceDestination.destinationIpAddress] choice: sets `destination_ip_address`.
final class PrivateLinkServiceDestinationIpAddress
    extends PrivateLinkServiceDestination {
  const PrivateLinkServiceDestinationIpAddress(this.destinationIpAddress);

  final TfArg<String> destinationIpAddress;

  @internal
  @override
  String get blockKey => 'destination_ip_address';

  @internal
  @override
  Map<String, Object?> encode() => {
    'destination_ip_address': destinationIpAddress.toTfJson(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'destination_ip_address': destinationIpAddress,
  };
}

/// The [PrivateLinkServiceDestination.loadBalancerFrontendIpConfigurationIds] choice: sets `load_balancer_frontend_ip_configuration_ids`.
final class PrivateLinkServiceDestinationLoadBalancerFrontendIpConfigurationIds
    extends PrivateLinkServiceDestination {
  const PrivateLinkServiceDestinationLoadBalancerFrontendIpConfigurationIds(
    this.loadBalancerFrontendIpConfigurationIds,
  );

  final TfArg<List<String>> loadBalancerFrontendIpConfigurationIds;

  @internal
  @override
  String get blockKey => 'load_balancer_frontend_ip_configuration_ids';

  @internal
  @override
  Map<String, Object?> encode() => {
    'load_balancer_frontend_ip_configuration_ids':
        loadBalancerFrontendIpConfigurationIds.toTfJson(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'load_balancer_frontend_ip_configuration_ids':
        loadBalancerFrontendIpConfigurationIds,
  };
}

/// Typed helper for the `nat_ip_configuration` block of
/// `azurerm_private_link_service` (derived from provider schema).
@immutable
final class PrivateLinkServiceNatIpConfiguration {
  const PrivateLinkServiceNatIpConfiguration({
    required this.name,
    required this.primary,
    this.privateIpAddress,
    this.privateIpAddressVersion,
    required this.subnetId,
  });

  final TfArg<String> name;

  final TfArg<bool> primary;

  final TfArg<String>? privateIpAddress;

  final PrivateLinkServicePrivateIpAddressVersion? privateIpAddressVersion;

  final RefTo<AzurermSubnet> subnetId;

  @internal
  Map<String, Object?> encode() => {
    'name': name.toTfJson(),
    'primary': primary.toTfJson(),
    'private_ip_address': ?privateIpAddress?.toTfJson(),
    'private_ip_address_version': ?privateIpAddressVersion?.toTfJson(),
    'subnet_id': subnetId.encodeAs('id').toTfJson(),
  };
}

/// `private_ip_address_version` — derived from the provider schema description.
extension type const PrivateLinkServicePrivateIpAddressVersion._(
  TfArg<String> _
)
    implements TfArg<String> {
  PrivateLinkServicePrivateIpAddressVersion.variable(String name)
    : this._(TfArg.variable(name));
  PrivateLinkServicePrivateIpAddressVersion.expression(String template)
    : this._(TfArg.expression(template));
  const PrivateLinkServicePrivateIpAddressVersion.arg(TfArg<String> arg)
    : this._(arg);

  static const ipv4 = PrivateLinkServicePrivateIpAddressVersion._(
    TfArgLiteral('IPv4'),
  );

  static const List<PrivateLinkServicePrivateIpAddressVersion> values = [ipv4];
}

/// Factory wrapper for `azurerm_private_link_service`.
///
/// Manages a Private Link Service.
final class AzurermPrivateLinkService extends Resource {
  AzurermPrivateLinkService(
    super.localName, {
    TfArg<List<String>>? autoApprovalSubscriptionIds,
    required PrivateLinkServiceDestination destination,
    TfArg<List<String>>? fqdns,
    required TfArg<String> location,
    required TfArg<String> name,
    TfArg<bool>? proxyProtocolEnabled,
    required RefTo<AzurermResourceGroup> resourceGroupName,
    TfArg<Map<String, String>>? tags,
    TfArg<List<String>>? visibilitySubscriptionIds,
    required List<PrivateLinkServiceNatIpConfiguration> natIpConfiguration,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'auto_approval_subscription_ids': ?autoApprovalSubscriptionIds,
           ...destination.argMap,
           'fqdns': ?fqdns,
           'location': location,
           'name': name,
           'proxy_protocol_enabled': ?proxyProtocolEnabled,
           'resource_group_name': resourceGroupName.encodeAs('name'),
           'tags': ?tags,
           'visibility_subscription_ids': ?visibilitySubscriptionIds,
           'nat_ip_configuration': TfArg.literal([
             for (final e in natIpConfiguration) e.encode(),
           ]),
         },
       );

  static const String tfType = 'azurerm_private_link_service';

  @override
  Set<String> get sensitiveFields => _azurermPrivateLinkServiceSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermPrivateLinkService>`.
  RefTo<AzurermPrivateLinkService> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `alias` attribute.
  TfRef<String> get alias => TfRef.attribute<String>(this, 'alias');

  /// Reference to `auto_approval_subscription_ids` attribute.
  TfRef<List<String>> get autoApprovalSubscriptionIds =>
      TfRef.attribute<List<String>>(this, 'auto_approval_subscription_ids');

  /// Reference to `destination_ip_address` attribute.
  TfRef<String> get destinationIpAddress =>
      TfRef.attribute<String>(this, 'destination_ip_address');

  /// Reference to `fqdns` attribute.
  TfRef<List<String>> get fqdns => TfRef.attribute<List<String>>(this, 'fqdns');

  /// Reference to `load_balancer_frontend_ip_configuration_ids` attribute.
  TfRef<List<String>> get loadBalancerFrontendIpConfigurationIds =>
      TfRef.attribute<List<String>>(
        this,
        'load_balancer_frontend_ip_configuration_ids',
      );

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `proxy_protocol_enabled` attribute.
  TfRef<bool> get proxyProtocolEnabled =>
      TfRef.attribute<bool>(this, 'proxy_protocol_enabled');

  /// Reference to `resource_group_name` attribute.
  TfRef<String> get resourceGroupName =>
      TfRef.attribute<String>(this, 'resource_group_name');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');

  /// Reference to `visibility_subscription_ids` attribute.
  TfRef<List<String>> get visibilitySubscriptionIds =>
      TfRef.attribute<List<String>>(this, 'visibility_subscription_ids');
}
