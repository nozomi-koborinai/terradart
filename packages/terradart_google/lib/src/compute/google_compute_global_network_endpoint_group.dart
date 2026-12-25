// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

/// Sensitive field paths for `google_compute_global_network_endpoint_group`.
const Set<String> _googleComputeGlobalNetworkEndpointGroupSensitive =
    <String>{};

// ===========================================================================
// Top-level enums
// ===========================================================================

/// `network_endpoint_type` for
/// `google_compute_global_network_endpoint_group`.
///
/// - [internetFqdnPort]: endpoint identified by DNS name + port. Use for
///   off-Google origins addressed by hostname (e.g. partner API,
///   third-party CDN). The hostname is resolved per-request by Google's
///   resolver.
/// - [internetIpPort]: endpoint identified by literal IP + port. Use when
///   the origin's public IP is stable and you do not want DNS in the
///   request path.
extension type const GlobalNetworkEndpointGroupType._(TfArg<String> _)
    implements TfArg<String> {
  GlobalNetworkEndpointGroupType.variable(String name)
    : this._(TfArg.variable(name));
  GlobalNetworkEndpointGroupType.expression(String template)
    : this._(TfArg.expression(template));
  const GlobalNetworkEndpointGroupType.arg(TfArg<String> arg) : this._(arg);

  static const internetFqdnPort = GlobalNetworkEndpointGroupType._(
    TfArgLiteral('INTERNET_FQDN_PORT'),
  );
  static const internetIpPort = GlobalNetworkEndpointGroupType._(
    TfArgLiteral('INTERNET_IP_PORT'),
  );

  static const List<GlobalNetworkEndpointGroupType> values = [
    internetFqdnPort,
    internetIpPort,
  ];
}

/// Factory wrapper for `google_compute_global_network_endpoint_group`.
///
/// A global network endpoint group contains endpoints that reside outside of
/// Google Cloud. Currently a global network endpoint group can only support a
/// single endpoint.
///
/// Recreating a global network endpoint group that's in use by another resource
/// will give a `resourceInUseByAnotherResource` error. Use
/// `lifecycle.create_before_destroy` to avoid this type of error.
///
/// Endpoints are resolved by FQDN + port
/// ([GlobalNetworkEndpointGroupType.internetFqdnPort]) or referenced by raw
/// IP + port ([GlobalNetworkEndpointGroupType.internetIpPort]). Private
/// Service Connect NEGs are modelled by
/// `google_compute_region_network_endpoint_group`, not this resource.
///
/// A global NEG is a leaf in the external Application LB chain:
///
/// ```text
/// google_compute_global_forwarding_rule
///   → google_compute_target_https_proxy
///     → google_compute_url_map
///       → google_compute_backend_service
///         → google_compute_global_network_endpoint_group   (this resource)
/// ```
///
/// Required identity:
/// - [localName]: Terraform local name.
/// - `name`: GCP NEG resource name. 1-63 chars, RFC1035.
/// - `networkEndpointType`: one of [GlobalNetworkEndpointGroupType].
///
/// Strongly recommended: set `defaultPort` to the backend port your origin
/// listens on (typically `443` for HTTPS, `80` for HTTP). Leave `null` only
/// when every endpoint sets its own port.
///
/// Example (FQDN + port external origin):
/// ```dart
/// final originNeg = GoogleComputeGlobalNetworkEndpointGroup(
///   'origin',
///   name: TfArg.literal('partner-origin-neg'),
///   networkEndpointType:
///       GlobalNetworkEndpointGroupType.internetFqdnPort,
///   defaultPort: TfArg.literal(443),
/// );
/// ```
final class GoogleComputeGlobalNetworkEndpointGroup extends Resource {
  GoogleComputeGlobalNetworkEndpointGroup(
    super.localName, {
    required TfArg<String> name,
    required GlobalNetworkEndpointGroupType networkEndpointType,
    TfArg<num>? defaultPort,
    TfArg<String>? description,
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
           'network_endpoint_type': networkEndpointType,
           'default_port': ?defaultPort,
           'description': ?description,
           'deletion_policy': ?deletionPolicy,
           'project': ?project,
         },
       );

  static const String tfType = 'google_compute_global_network_endpoint_group';

  @override
  Set<String> get sensitiveFields =>
      _googleComputeGlobalNetworkEndpointGroupSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleComputeGlobalNetworkEndpointGroup>`.
  RefTo<GoogleComputeGlobalNetworkEndpointGroup> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `self_link` attribute.
  TfRef<String> get selfLink => TfRef.attribute<String>(this, 'self_link');

  /// Reference to `default_port` attribute.
  TfRef<num> get defaultPort => TfRef.attribute<num>(this, 'default_port');

  /// Reference to `deletion_policy` attribute.
  TfRef<String> get deletionPolicy =>
      TfRef.attribute<String>(this, 'deletion_policy');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `network_endpoint_type` attribute.
  TfRef<String> get networkEndpointType =>
      TfRef.attribute<String>(this, 'network_endpoint_type');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');
}
