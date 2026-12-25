// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../compute/google_compute_network.dart' show GoogleComputeNetwork;

/// Sensitive field paths for `google_network_security_dns_threat_detector`.
const Set<String> _googleNetworkSecurityDnsThreatDetectorSensitive = <String>{};

/// `threat_detector_provider` for [GoogleNetworkSecurityDnsThreatDetector].
///
/// Upstream documents `INFOBLOX` as the only supported value.
extension type const NetworkSecurityDnsThreatDetectorProvider._(TfArg<String> _)
    implements TfArg<String> {
  NetworkSecurityDnsThreatDetectorProvider.variable(String name)
    : this._(TfArg.variable(name));
  NetworkSecurityDnsThreatDetectorProvider.expression(String template)
    : this._(TfArg.expression(template));
  const NetworkSecurityDnsThreatDetectorProvider.arg(TfArg<String> arg)
    : this._(arg);

  static const infoblox = NetworkSecurityDnsThreatDetectorProvider._(
    TfArgLiteral('INFOBLOX'),
  );

  static const List<NetworkSecurityDnsThreatDetectorProvider> values = [
    infoblox,
  ];
}

/// Factory wrapper for `google_network_security_dns_threat_detector`.
///
/// DNS Armor is a fully-managed service that provides DNS-layer security for
/// your Google Cloud workloads.
///
/// Network Security **DNS threat detector** (DNS Armor / Infoblox) — enables
/// DNS-layer advanced threat detection for VPC workloads in a project.
///
/// Creating a detector enables DNS Armor for the project. Billing is
/// usage-based (workloads / internet-bound DNS queries) via Network Security
/// SKU `F6D7-37A1-D4A0`, not a flat existence charge for the config alone.
/// [threatDetectorProvider] must be `INFOBLOX` (only supported value).
/// Location must be `global`.
///
/// Enable `networksecurity.googleapis.com` via [GoogleProjectService]
/// before apply. At most one DNS threat detector exists per project.
///
/// Example:
/// ```dart
/// GoogleNetworkSecurityDnsThreatDetector(
///   'dns_threat',
///   name: TfArg.literal('terradart-dns-threat'),
///   location: TfArg.literal('global'),
///   threatDetectorProvider: NetworkSecurityDnsThreatDetectorProvider.infoblox,
/// );
/// ```
final class GoogleNetworkSecurityDnsThreatDetector extends Resource {
  GoogleNetworkSecurityDnsThreatDetector(
    super.localName, {
    required TfArg<String> name,
    TfArg<String>? location,
    NetworkSecurityDnsThreatDetectorProvider? threatDetectorProvider,
    TfArg<List<RefTo<GoogleComputeNetwork>>>? excludedNetworks,
    TfArg<Map<String, String>>? labels,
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
           'location': ?location,
           'threat_detector_provider': ?threatDetectorProvider,
           'excluded_networks': ?excludedNetworks?.encodeAs('id'),
           'labels': ?labels,
           'deletion_policy': ?deletionPolicy,
           'project': ?project,
         },
       );

  static const String tfType = 'google_network_security_dns_threat_detector';

  @override
  Set<String> get sensitiveFields =>
      _googleNetworkSecurityDnsThreatDetectorSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleNetworkSecurityDnsThreatDetector>`.
  RefTo<GoogleNetworkSecurityDnsThreatDetector> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `create_time` attribute.
  TfRef<String> get createTime => TfRef.attribute<String>(this, 'create_time');

  /// Reference to `effective_labels` attribute.
  TfRef<Map<String, String>> get effectiveLabels =>
      TfRef.attribute<Map<String, String>>(this, 'effective_labels');

  /// Reference to `terraform_labels` attribute.
  TfRef<Map<String, String>> get terraformLabels =>
      TfRef.attribute<Map<String, String>>(this, 'terraform_labels');

  /// Reference to `update_time` attribute.
  TfRef<String> get updateTime => TfRef.attribute<String>(this, 'update_time');

  /// Reference to `deletion_policy` attribute.
  TfRef<String> get deletionPolicy =>
      TfRef.attribute<String>(this, 'deletion_policy');

  /// Reference to `excluded_networks` attribute.
  TfRef<List<String>> get excludedNetworks =>
      TfRef.attribute<List<String>>(this, 'excluded_networks');

  /// Reference to `labels` attribute.
  TfRef<Map<String, String>> get labels =>
      TfRef.attribute<Map<String, String>>(this, 'labels');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');

  /// Reference to `threat_detector_provider` attribute.
  TfRef<String> get threatDetectorProvider =>
      TfRef.attribute<String>(this, 'threat_detector_provider');
}
