// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../network/google_network_connectivity_internal_range.dart'
    show GoogleNetworkConnectivityInternalRange;
import '../network/google_network_services_multicast_domain.dart'
    show GoogleNetworkServicesMulticastDomain;

/// Sensitive field paths for `google_network_services_multicast_group_range`.
const Set<String> _googleNetworkServicesMulticastGroupRangeSensitive =
    <String>{};

/// Network Services Multicast Group Range Distribution enum for `distribution_scope`.
extension type const NetworkServicesMulticastGroupRangeDistributionScope._(
  TfArg<String> _
)
    implements TfArg<String> {
  NetworkServicesMulticastGroupRangeDistributionScope.variable(String name)
    : this._(TfArg.variable(name));
  NetworkServicesMulticastGroupRangeDistributionScope.expression(
    String template,
  ) : this._(TfArg.expression(template));
  const NetworkServicesMulticastGroupRangeDistributionScope.arg(
    TfArg<String> arg,
  ) : this._(arg);

  static const intraZone =
      NetworkServicesMulticastGroupRangeDistributionScope._(
        TfArgLiteral('INTRA_ZONE'),
      );
  static const intraRegion =
      NetworkServicesMulticastGroupRangeDistributionScope._(
        TfArgLiteral('INTRA_REGION'),
      );

  static const List<NetworkServicesMulticastGroupRangeDistributionScope>
  values = [intraZone, intraRegion];
}

/// Typed helper for the `log_config` block of
/// `google_network_services_multicast_group_range` (derived from provider schema).
@immutable
final class NetworkServicesMulticastGroupRangeLogConfig {
  const NetworkServicesMulticastGroupRangeLogConfig({this.enabled});

  final TfArg<bool>? enabled;

  @internal
  Map<String, Object?> encode() => {'enabled': ?enabled?.toTfJson()};
}

/// Factory wrapper for `google_network_services_multicast_group_range`.
///
/// Create a multicast group range in the current project.
///
/// Network Services **multicast group range** — multicast group IP CIDR on a domain.
///
/// **Cost / apply:** gcp-cost: no Cloud Billing Catalog SKU (Networking
/// `E505-1604-58F8` list_skus keyword multicast / "Cloud Multicast" → 0; no
/// dedicated Multicast service). Docs
/// (https://cloud.google.com/vpc/docs/multicast): multicast infrastructure
/// is billed to admin projects with **domain activations** — billing starts
/// when a domain activation is created; plus multicast data processing on
/// consumer projects (and NCC Advanced Data Networking for producer→infra
/// traffic). Allowlisted GA product. billing-behavior: existence / usage
/// billed from activation. **Never** wire into apply-smoke.
final class GoogleNetworkServicesMulticastGroupRange extends Resource {
  GoogleNetworkServicesMulticastGroupRange(
    super.localName, {
    required TfArg<String> location,
    required TfArg<String> multicastGroupRangeId,
    required RefTo<GoogleNetworkServicesMulticastDomain> multicastDomain,
    required RefTo<GoogleNetworkConnectivityInternalRange>
    reservedInternalRange,
    NetworkServicesMulticastGroupRangeDistributionScope? distributionScope,
    TfArg<bool>? requireExplicitAccept,
    TfArg<List<String>>? consumerAcceptList,
    NetworkServicesMulticastGroupRangeLogConfig? logConfig,
    TfArg<String>? description,
    TfArg<Map<String, String>>? labels,
    TfArg<String>? project,
    TfArg<String>? deletionPolicy,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'location': location,
           'multicast_group_range_id': multicastGroupRangeId,
           'multicast_domain': multicastDomain.encodeAs('id'),
           'reserved_internal_range': reservedInternalRange.encodeAs('id'),
           'distribution_scope': ?distributionScope,
           'require_explicit_accept': ?requireExplicitAccept,
           'consumer_accept_list': ?consumerAcceptList,
           if (logConfig != null)
             'log_config': TfArg.literal(logConfig.encode()),
           'description': ?description,
           'labels': ?labels,
           'project': ?project,
           'deletion_policy': ?deletionPolicy,
         },
       );

  static const String tfType = 'google_network_services_multicast_group_range';

  @override
  Set<String> get sensitiveFields =>
      _googleNetworkServicesMulticastGroupRangeSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleNetworkServicesMulticastGroupRange>`.
  RefTo<GoogleNetworkServicesMulticastGroupRange> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `create_time` attribute.
  TfRef<String> get createTime => TfRef.attribute<String>(this, 'create_time');

  /// Reference to `effective_labels` attribute.
  TfRef<Map<String, String>> get effectiveLabels =>
      TfRef.attribute<Map<String, String>>(this, 'effective_labels');

  /// Reference to `ip_cidr_range` attribute.
  TfRef<String> get ipCidrRange =>
      TfRef.attribute<String>(this, 'ip_cidr_range');

  /// Reference to `state` attribute.
  TfRef<List<Map<String, Object?>>> get state =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'state');

  /// Reference to `terraform_labels` attribute.
  TfRef<Map<String, String>> get terraformLabels =>
      TfRef.attribute<Map<String, String>>(this, 'terraform_labels');

  /// Reference to `unique_id` attribute.
  TfRef<String> get uniqueId => TfRef.attribute<String>(this, 'unique_id');

  /// Reference to `update_time` attribute.
  TfRef<String> get updateTime => TfRef.attribute<String>(this, 'update_time');

  /// Reference to `consumer_accept_list` attribute.
  TfRef<List<String>> get consumerAcceptList =>
      TfRef.attribute<List<String>>(this, 'consumer_accept_list');

  /// Reference to `deletion_policy` attribute.
  TfRef<String> get deletionPolicy =>
      TfRef.attribute<String>(this, 'deletion_policy');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `distribution_scope` attribute.
  TfRef<String> get distributionScope =>
      TfRef.attribute<String>(this, 'distribution_scope');

  /// Reference to `labels` attribute.
  TfRef<Map<String, String>> get labels =>
      TfRef.attribute<Map<String, String>>(this, 'labels');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `multicast_domain` attribute.
  TfRef<String> get multicastDomain =>
      TfRef.attribute<String>(this, 'multicast_domain');

  /// Reference to `multicast_group_range_id` attribute.
  TfRef<String> get multicastGroupRangeId =>
      TfRef.attribute<String>(this, 'multicast_group_range_id');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');

  /// Reference to `require_explicit_accept` attribute.
  TfRef<bool> get requireExplicitAccept =>
      TfRef.attribute<bool>(this, 'require_explicit_accept');

  /// Reference to `reserved_internal_range` attribute.
  TfRef<String> get reservedInternalRange =>
      TfRef.attribute<String>(this, 'reserved_internal_range');
}
