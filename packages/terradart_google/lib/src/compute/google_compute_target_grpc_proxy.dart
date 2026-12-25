// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../compute/google_compute_url_map.dart' show GoogleComputeUrlMap;

/// Sensitive field paths for `google_compute_target_grpc_proxy`.
const Set<String> _googleComputeTargetGrpcProxySensitive = <String>{};

/// Factory wrapper for `google_compute_target_grpc_proxy`.
///
/// Represents a Target gRPC Proxy resource. A target gRPC proxy is a component
/// of load balancers intended for load balancing gRPC traffic. Global
/// forwarding rules reference a target gRPC proxy. The Target gRPC Proxy
/// references a URL map which specifies how traffic routes to gRPC backend
/// services.
///
/// Global gRPC target proxy. [urlMap] must point at a
/// [GoogleComputeUrlMap] whose default backend uses protocol `GRPC`.
/// Set [validateForProxyless] when gRPC clients skip the sidecar proxy.
final class GoogleComputeTargetGrpcProxy extends Resource {
  GoogleComputeTargetGrpcProxy(
    super.localName, {
    required TfArg<String> name,
    RefTo<GoogleComputeUrlMap>? urlMap,
    TfArg<String>? description,
    TfArg<bool>? validateForProxyless,
    TfArg<String>? deletionPolicy,
    TfArg<String>? project,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'name': name,
           'url_map': ?urlMap?.encodeAs('id'),
           'description': ?description,
           'validate_for_proxyless': ?validateForProxyless,
           'deletion_policy': ?deletionPolicy,
           'project': ?project,
         },
       );

  static const String tfType = 'google_compute_target_grpc_proxy';

  @override
  Set<String> get sensitiveFields => _googleComputeTargetGrpcProxySensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleComputeTargetGrpcProxy>`.
  RefTo<GoogleComputeTargetGrpcProxy> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `creation_timestamp` attribute.
  TfRef<String> get creationTimestamp =>
      TfRef.attribute<String>(this, 'creation_timestamp');

  /// Reference to `fingerprint` attribute.
  TfRef<String> get fingerprint => TfRef.attribute<String>(this, 'fingerprint');

  /// Reference to `self_link_with_id` attribute.
  TfRef<String> get selfLinkWithId =>
      TfRef.attribute<String>(this, 'self_link_with_id');

  /// Reference to `deletion_policy` attribute.
  TfRef<String> get deletionPolicy =>
      TfRef.attribute<String>(this, 'deletion_policy');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');

  /// Reference to `url_map` attribute.
  TfRef<String> get urlMap => TfRef.attribute<String>(this, 'url_map');

  /// Reference to `validate_for_proxyless` attribute.
  TfRef<bool> get validateForProxyless =>
      TfRef.attribute<bool>(this, 'validate_for_proxyless');

  /// Reference to `self_link` attribute.
  TfRef<String> get selfLink => TfRef.attribute<String>(this, 'self_link');
}
