// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../compute/google_compute_backend_service.dart'
    show GoogleComputeBackendService;

/// Sensitive field paths for `google_compute_target_tcp_proxy`.
const Set<String> _googleComputeTargetTcpProxySensitive = <String>{};

/// Compute Target Tcp Proxy Load Balancing enum for `load_balancing_scheme`.
extension type const ComputeTargetTcpProxyLoadBalancingScheme._(TfArg<String> _)
    implements TfArg<String> {
  ComputeTargetTcpProxyLoadBalancingScheme.variable(String name)
    : this._(TfArg.variable(name));
  ComputeTargetTcpProxyLoadBalancingScheme.expression(String template)
    : this._(TfArg.expression(template));
  const ComputeTargetTcpProxyLoadBalancingScheme.arg(TfArg<String> arg)
    : this._(arg);

  static const external = ComputeTargetTcpProxyLoadBalancingScheme._(
    TfArgLiteral('EXTERNAL'),
  );
  static const externalManaged = ComputeTargetTcpProxyLoadBalancingScheme._(
    TfArgLiteral('EXTERNAL_MANAGED'),
  );
  static const internalManaged = ComputeTargetTcpProxyLoadBalancingScheme._(
    TfArgLiteral('INTERNAL_MANAGED'),
  );

  static const List<ComputeTargetTcpProxyLoadBalancingScheme> values = [
    external,
    externalManaged,
    internalManaged,
  ];
}

extension type const TargetTcpProxyProxyHeader._(TfArg<String> _)
    implements TfArg<String> {
  TargetTcpProxyProxyHeader.variable(String name)
    : this._(TfArg.variable(name));
  TargetTcpProxyProxyHeader.expression(String template)
    : this._(TfArg.expression(template));
  const TargetTcpProxyProxyHeader.arg(TfArg<String> arg) : this._(arg);

  static const none = TargetTcpProxyProxyHeader._(TfArgLiteral('NONE'));
  static const proxyV1 = TargetTcpProxyProxyHeader._(TfArgLiteral('PROXY_V1'));

  static const List<TargetTcpProxyProxyHeader> values = [none, proxyV1];
}

/// Factory wrapper for `google_compute_target_tcp_proxy`.
///
/// Represents a TargetTcpProxy resource, which is used by one or more global
/// forwarding rule to route incoming TCP requests to a Backend service.
final class GoogleComputeTargetTcpProxy extends Resource {
  GoogleComputeTargetTcpProxy(
    super.localName, {
    RefTo<GoogleComputeBackendService>? backendService,
    TfArg<String>? description,
    required TfArg<String> name,
    ComputeTargetTcpProxyLoadBalancingScheme? loadBalancingScheme,
    TfArg<String>? deletionPolicy,
    TfArg<String>? project,
    TfArg<bool>? proxyBind,
    TargetTcpProxyProxyHeader? proxyHeader,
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
         },
       );

  static const String tfType = 'google_compute_target_tcp_proxy';

  @override
  Set<String> get sensitiveFields => _googleComputeTargetTcpProxySensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleComputeTargetTcpProxy>`.
  RefTo<GoogleComputeTargetTcpProxy> get ref => RefTo.of(this);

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
}
