// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../compute/google_compute_region_backend_service.dart'
    show GoogleComputeRegionBackendService;

/// Sensitive field paths for `google_compute_region_target_tcp_proxy`.
const Set<String> _googleComputeRegionTargetTcpProxySensitive = <String>{};

/// Compute Region Target Tcp Proxy Load Balancing enum for `load_balancing_scheme`.
extension type const ComputeRegionTargetTcpProxyLoadBalancingScheme._(
  TfArg<String> _
)
    implements TfArg<String> {
  ComputeRegionTargetTcpProxyLoadBalancingScheme.variable(String name)
    : this._(TfArg.variable(name));
  ComputeRegionTargetTcpProxyLoadBalancingScheme.expression(String template)
    : this._(TfArg.expression(template));
  const ComputeRegionTargetTcpProxyLoadBalancingScheme.arg(TfArg<String> arg)
    : this._(arg);

  static const externalManaged =
      ComputeRegionTargetTcpProxyLoadBalancingScheme._(
        TfArgLiteral('EXTERNAL_MANAGED'),
      );
  static const internalManaged =
      ComputeRegionTargetTcpProxyLoadBalancingScheme._(
        TfArgLiteral('INTERNAL_MANAGED'),
      );

  static const List<ComputeRegionTargetTcpProxyLoadBalancingScheme> values = [
    externalManaged,
    internalManaged,
  ];
}

extension type const RegionTargetTcpProxyProxyHeader._(TfArg<String> _)
    implements TfArg<String> {
  RegionTargetTcpProxyProxyHeader.variable(String name)
    : this._(TfArg.variable(name));
  RegionTargetTcpProxyProxyHeader.expression(String template)
    : this._(TfArg.expression(template));
  const RegionTargetTcpProxyProxyHeader.arg(TfArg<String> arg) : this._(arg);

  static const none = RegionTargetTcpProxyProxyHeader._(TfArgLiteral('NONE'));
  static const proxyV1 = RegionTargetTcpProxyProxyHeader._(
    TfArgLiteral('PROXY_V1'),
  );

  static const List<RegionTargetTcpProxyProxyHeader> values = [none, proxyV1];
}

/// Factory wrapper for `google_compute_region_target_tcp_proxy`.
///
/// Represents a RegionTargetTcpProxy resource, which is used by one or more
/// forwarding rules to route incoming TCP requests to a regional TCP proxy load
/// balancer.
final class GoogleComputeRegionTargetTcpProxy extends Resource {
  GoogleComputeRegionTargetTcpProxy(
    super.localName, {
    RefTo<GoogleComputeRegionBackendService>? backendService,
    TfArg<String>? description,
    required TfArg<String> name,
    ComputeRegionTargetTcpProxyLoadBalancingScheme? loadBalancingScheme,
    TfArg<String>? deletionPolicy,
    TfArg<String>? project,
    TfArg<bool>? proxyBind,
    RegionTargetTcpProxyProxyHeader? proxyHeader,
    TfArg<String>? region,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'backend_service': ?backendService?.encodeAs('self_link'),
           'description': ?description,
           'name': name,
           'load_balancing_scheme': ?loadBalancingScheme,
           'deletion_policy': ?deletionPolicy,
           'project': ?project,
           'proxy_bind': ?proxyBind,
           'proxy_header': ?proxyHeader,
           'region': ?region,
         },
       );

  static const String tfType = 'google_compute_region_target_tcp_proxy';

  @override
  Set<String> get sensitiveFields =>
      _googleComputeRegionTargetTcpProxySensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleComputeRegionTargetTcpProxy>`.
  RefTo<GoogleComputeRegionTargetTcpProxy> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `creation_timestamp` attribute.
  TfRef<String> get creationTimestamp =>
      TfRef.attribute<String>(this, 'creation_timestamp');

  /// Reference to `proxy_id` attribute.
  TfRef<num> get proxyId => TfRef.attribute<num>(this, 'proxy_id');

  /// Reference to `self_link` attribute.
  TfRef<String> get selfLink => TfRef.attribute<String>(this, 'self_link');

  /// Reference to `backend_service` attribute.
  TfRef<String> get backendService =>
      TfRef.attribute<String>(this, 'backend_service');

  /// Reference to `deletion_policy` attribute.
  TfRef<String> get deletionPolicy =>
      TfRef.attribute<String>(this, 'deletion_policy');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `load_balancing_scheme` attribute.
  TfRef<String> get loadBalancingScheme =>
      TfRef.attribute<String>(this, 'load_balancing_scheme');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');

  /// Reference to `proxy_bind` attribute.
  TfRef<bool> get proxyBind => TfRef.attribute<bool>(this, 'proxy_bind');

  /// Reference to `proxy_header` attribute.
  TfRef<String> get proxyHeader =>
      TfRef.attribute<String>(this, 'proxy_header');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
