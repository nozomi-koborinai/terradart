// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../compute/google_compute_network.dart' show GoogleComputeNetwork;

/// Sensitive field paths for `google_compute_global_address`.
const Set<String> _googleComputeGlobalAddressSensitive = <String>{};

/// `address_type` for `google_compute_global_address`. Default `external`
/// (public IP). Use `internal` for in-VPC ranges (private-services
/// peering, internal load balancer VIPs).
extension type const GlobalAddressType._(TfArg<String> _)
    implements TfArg<String> {
  GlobalAddressType.variable(String name) : this._(TfArg.variable(name));
  GlobalAddressType.expression(String template)
    : this._(TfArg.expression(template));
  const GlobalAddressType.arg(TfArg<String> arg) : this._(arg);

  static const external = GlobalAddressType._(TfArgLiteral('EXTERNAL'));
  static const internal = GlobalAddressType._(TfArgLiteral('INTERNAL'));

  static const List<GlobalAddressType> values = [external, internal];
}

/// `purpose` for `google_compute_global_address`. Selects the role the
/// reserved range plays.
///
/// - [vpcPeering]: the private-services peering use case — reserves an
///   internal CIDR on the user's VPC that Google's producer services
///   (Cloud SQL private IP, Memorystore, etc) peer into via
///   [GoogleServiceNetworkingConnection].
/// - [privateServiceConnect]: PSC consumer endpoint backing a PSC
///   forwarding rule (Beta in MM, GA in the provider).
extension type const GlobalAddressPurpose._(TfArg<String> _)
    implements TfArg<String> {
  GlobalAddressPurpose.variable(String name) : this._(TfArg.variable(name));
  GlobalAddressPurpose.expression(String template)
    : this._(TfArg.expression(template));
  const GlobalAddressPurpose.arg(TfArg<String> arg) : this._(arg);

  static const vpcPeering = GlobalAddressPurpose._(TfArgLiteral('VPC_PEERING'));
  static const privateServiceConnect = GlobalAddressPurpose._(
    TfArgLiteral('PRIVATE_SERVICE_CONNECT'),
  );

  static const List<GlobalAddressPurpose> values = [
    vpcPeering,
    privateServiceConnect,
  ];
}

/// IP protocol version for the global address. Default `ipv4`.
extension type const GlobalAddressIpVersion._(TfArg<String> _)
    implements TfArg<String> {
  GlobalAddressIpVersion.variable(String name) : this._(TfArg.variable(name));
  GlobalAddressIpVersion.expression(String template)
    : this._(TfArg.expression(template));
  const GlobalAddressIpVersion.arg(TfArg<String> arg) : this._(arg);

  static const ipv4 = GlobalAddressIpVersion._(TfArgLiteral('IPV4'));
  static const ipv6 = GlobalAddressIpVersion._(TfArgLiteral('IPV6'));

  static const List<GlobalAddressIpVersion> values = [ipv4, ipv6];
}

/// Factory wrapper for `google_compute_global_address`.
///
/// Represents a Global Address resource. Global addresses are used for HTTP(S)
/// load balancing.
///
/// Reserves a global (regionless) IP range. Two complementary use cases:
///
/// 1. **HTTP(S) LB VIP**: [addressType] is [GlobalAddressType.external]
///    and [purpose] is unset. Allocates a single anycast IPv4 (or IPv6)
///    routed across Google's edge.
/// 2. **Private-services peering range**: [addressType] is
///    [GlobalAddressType.internal], [purpose] is
///    [GlobalAddressPurpose.vpcPeering], and [network] points at a
///    [GoogleComputeNetwork]. Reserves an internal CIDR that
///    [GoogleServiceNetworkingConnection] peers with Google's service
///    producer VPC (Cloud SQL private IP, Memorystore, etc.).
///
/// Required identity:
/// - [localName]: Terraform local name (the address segment after
///   `google_compute_global_address.`).
/// - `name`: GCP-internal address resource name. Forces replacement when
///   changed.
///
/// Example (Cloud SQL private-IP peering range): see also
/// [GoogleServiceNetworkingConnection].
/// ```dart
/// final vpc = add(GoogleComputeNetwork('vpc', name: .literal('vpc')));
/// final psaRange = GoogleComputeGlobalAddress(
///   'psa_range',
///   name: TfArg.literal('cloudsql-psa-range'),
///   addressType: GlobalAddressType.internal,
///   purpose: GlobalAddressPurpose.vpcPeering,
///   prefixLength: TfArg.literal(16),
///   network: vpc.ref,
/// );
/// ```
///
/// Example (external LB VIP):
/// ```dart
/// final lbVip = GoogleComputeGlobalAddress(
///   'lb_vip',
///   name: TfArg.literal('global-lb-vip'),
///   addressType: GlobalAddressType.external,
///   ipVersion: GlobalAddressIpVersion.ipv4,
/// );
/// ```
final class GoogleComputeGlobalAddress extends Resource {
  GoogleComputeGlobalAddress(
    super.localName, {
    required TfArg<String> name,
    GlobalAddressType? addressType,
    GlobalAddressPurpose? purpose,
    GlobalAddressIpVersion? ipVersion,
    TfArg<String>? address,
    TfArg<num>? prefixLength,
    RefTo<GoogleComputeNetwork>? network,
    TfArg<Map<String, String>>? labels,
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
           'address_type': ?addressType,
           'purpose': ?purpose,
           'ip_version': ?ipVersion,
           'address': ?address,
           'prefix_length': ?prefixLength,
           'network': ?network?.encodeAs('id'),
           'labels': ?labels,
           'description': ?description,
           'deletion_policy': ?deletionPolicy,
           'project': ?project,
         },
       );

  static const String tfType = 'google_compute_global_address';

  @override
  Set<String> get sensitiveFields => _googleComputeGlobalAddressSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleComputeGlobalAddress>`.
  RefTo<GoogleComputeGlobalAddress> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `creation_timestamp` attribute.
  TfRef<String> get creationTimestamp =>
      TfRef.attribute<String>(this, 'creation_timestamp');

  /// Reference to `effective_labels` attribute.
  TfRef<Map<String, String>> get effectiveLabels =>
      TfRef.attribute<Map<String, String>>(this, 'effective_labels');

  /// Reference to `label_fingerprint` attribute.
  TfRef<String> get labelFingerprint =>
      TfRef.attribute<String>(this, 'label_fingerprint');

  /// Reference to `self_link` attribute.
  TfRef<String> get selfLink => TfRef.attribute<String>(this, 'self_link');

  /// Reference to `terraform_labels` attribute.
  TfRef<Map<String, String>> get terraformLabels =>
      TfRef.attribute<Map<String, String>>(this, 'terraform_labels');

  /// Reference to `address` attribute.
  TfRef<String> get address => TfRef.attribute<String>(this, 'address');

  /// Reference to `address_type` attribute.
  TfRef<String> get addressType =>
      TfRef.attribute<String>(this, 'address_type');

  /// Reference to `deletion_policy` attribute.
  TfRef<String> get deletionPolicy =>
      TfRef.attribute<String>(this, 'deletion_policy');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `ip_version` attribute.
  TfRef<String> get ipVersion => TfRef.attribute<String>(this, 'ip_version');

  /// Reference to `labels` attribute.
  TfRef<Map<String, String>> get labels =>
      TfRef.attribute<Map<String, String>>(this, 'labels');

  /// Reference to `network` attribute.
  TfRef<String> get network => TfRef.attribute<String>(this, 'network');

  /// Reference to `prefix_length` attribute.
  TfRef<num> get prefixLength => TfRef.attribute<num>(this, 'prefix_length');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');

  /// Reference to `purpose` attribute.
  TfRef<String> get purpose => TfRef.attribute<String>(this, 'purpose');
}
