// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../compute/google_compute_instance.dart' show GoogleComputeInstance;
import '../compute/google_compute_region_network_endpoint_group.dart'
    show GoogleComputeRegionNetworkEndpointGroup;

/// Sensitive field paths for `google_compute_region_network_endpoint`.
const Set<String> _googleComputeRegionNetworkEndpointSensitive = <String>{};

/// Factory wrapper for `google_compute_region_network_endpoint`.
///
/// A Region network endpoint represents a IP address/FQDN and port combination
/// that is part of a specific network endpoint group (NEG).
///
/// ~> **NOTE**: Network endpoints cannot be created outside of a network
/// endpoint group.
final class GoogleComputeRegionNetworkEndpoint extends Resource {
  GoogleComputeRegionNetworkEndpoint(
    super.localName, {
    TfArg<num>? clientDestinationPort,
    TfArg<String>? fqdn,
    RefTo<GoogleComputeInstance>? instance,
    TfArg<String>? ipAddress,
    required TfArg<num> port,
    TfArg<String>? deletionPolicy,
    TfArg<String>? project,
    TfArg<String>? region,
    required RefTo<GoogleComputeRegionNetworkEndpointGroup>
    regionNetworkEndpointGroup,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'client_destination_port': ?clientDestinationPort,
           'fqdn': ?fqdn,
           'instance': ?instance?.encodeAs('name'),
           'ip_address': ?ipAddress,
           'port': port,
           'deletion_policy': ?deletionPolicy,
           'project': ?project,
           'region': ?region,
           'region_network_endpoint_group': regionNetworkEndpointGroup.encodeAs(
             'name',
           ),
         },
       );

  static const String tfType = 'google_compute_region_network_endpoint';

  @override
  Set<String> get sensitiveFields =>
      _googleComputeRegionNetworkEndpointSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleComputeRegionNetworkEndpoint>`.
  RefTo<GoogleComputeRegionNetworkEndpoint> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `network_endpoint_id` attribute.
  TfRef<num> get networkEndpointId =>
      TfRef.attribute<num>(this, 'network_endpoint_id');

  /// Reference to `client_destination_port` attribute.
  TfRef<num> get clientDestinationPort =>
      TfRef.attribute<num>(this, 'client_destination_port');

  /// Reference to `deletion_policy` attribute.
  TfRef<String> get deletionPolicy =>
      TfRef.attribute<String>(this, 'deletion_policy');

  /// Reference to `fqdn` attribute.
  TfRef<String> get fqdn => TfRef.attribute<String>(this, 'fqdn');

  /// Reference to `instance` attribute.
  TfRef<String> get instance => TfRef.attribute<String>(this, 'instance');

  /// Reference to `ip_address` attribute.
  TfRef<String> get ipAddress => TfRef.attribute<String>(this, 'ip_address');

  /// Reference to `port` attribute.
  TfRef<num> get port => TfRef.attribute<num>(this, 'port');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `region_network_endpoint_group` attribute.
  TfRef<String> get regionNetworkEndpointGroup =>
      TfRef.attribute<String>(this, 'region_network_endpoint_group');
}
