// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../compute/google_compute_network.dart' show GoogleComputeNetwork;
import '../network/google_network_connectivity_spoke.dart'
    show GoogleNetworkConnectivitySpoke;

/// Sensitive field paths for `google_compute_router`.
const Set<String> _googleComputeRouterSensitive = <String>{
  'md5_authentication_keys.key',
};

/// `bgp.advertise_mode` — which BGP prefix advertisement mode the router
/// uses. Default (when unset) is [ComputeRouterBgpAdvertiseMode.defaultMode].
extension type const ComputeRouterBgpAdvertiseMode._(TfArg<String> _)
    implements TfArg<String> {
  ComputeRouterBgpAdvertiseMode.variable(String name)
    : this._(TfArg.variable(name));
  ComputeRouterBgpAdvertiseMode.expression(String template)
    : this._(TfArg.expression(template));
  const ComputeRouterBgpAdvertiseMode.arg(TfArg<String> arg) : this._(arg);

  static const defaultMode = ComputeRouterBgpAdvertiseMode._(
    TfArgLiteral('DEFAULT'),
  );
  static const custom = ComputeRouterBgpAdvertiseMode._(TfArgLiteral('CUSTOM'));

  static const List<ComputeRouterBgpAdvertiseMode> values = [
    defaultMode,
    custom,
  ];
}

/// `bgp.advertised_groups` — a prefix group a custom-mode router advertises.
extension type const ComputeRouterBgpAdvertisedGroup._(TfArg<String> _)
    implements TfArg<String> {
  ComputeRouterBgpAdvertisedGroup.variable(String name)
    : this._(TfArg.variable(name));
  ComputeRouterBgpAdvertisedGroup.expression(String template)
    : this._(TfArg.expression(template));
  const ComputeRouterBgpAdvertisedGroup.arg(TfArg<String> arg) : this._(arg);
  ComputeRouterBgpAdvertisedGroup.allOf(TfArg<List<String>> whole)
    : this._(TfArgAll(whole));

  /// Every subnet of the router's VPC network.
  static const allSubnets = ComputeRouterBgpAdvertisedGroup._(
    TfArgLiteral('ALL_SUBNETS'),
  );

  static const List<ComputeRouterBgpAdvertisedGroup> values = [allSubnets];
}

/// `bgp` block — local BGP session parameters for a Cloud Router.
@immutable
class ComputeRouterBgp {
  const ComputeRouterBgp({
    this.advertiseMode,
    this.advertisedGroups,
    this.asn,
    this.identifierRange,
    this.keepaliveInterval,
  });

  /// Advertisement mode. [ComputeRouterBgpAdvertiseMode.custom] requires
  /// [advertisedGroups].
  final ComputeRouterBgpAdvertiseMode? advertiseMode;

  /// Prefix groups to advertise when [advertiseMode] is
  /// [ComputeRouterBgpAdvertiseMode.custom].
  final List<ComputeRouterBgpAdvertisedGroup>? advertisedGroups;

  /// Local BGP ASN (RFC6996 private range).
  final TfArg<int>? asn;

  /// Link-local IPv4 range for valid BGP identifiers on this router.
  final TfArg<String>? identifierRange;

  /// Seconds between BGP keepalive messages (hold time is 3× this value).
  final TfArg<int>? keepaliveInterval;

  @internal
  Map<String, Object?> encode() => {
    if (advertiseMode != null) 'advertise_mode': advertiseMode!.toTfJson(),
    'advertised_groups': ?advertisedGroups?.toTfJson(),
    if (asn != null) 'asn': asn!.toTfJson(),
    if (identifierRange != null)
      'identifier_range': identifierRange!.toTfJson(),
    if (keepaliveInterval != null)
      'keepalive_interval': keepaliveInterval!.toTfJson(),
  };
}

/// At most one of `network`, `ncc_gateway` on `google_compute_router`: the provider rejects
/// more than one, so each variant sets one of them and a
/// null choice sets none.
///
/// Pick one with a dot shorthand: `.network(...)`.
sealed class ComputeRouterNetwork {
  const ComputeRouterNetwork();

  /// Sets `network`.
  const factory ComputeRouterNetwork.network(
    RefTo<GoogleComputeNetwork> network,
  ) = ComputeRouterNetworkChoice;

  /// Sets `ncc_gateway`.
  const factory ComputeRouterNetwork.nccGateway(
    RefTo<GoogleNetworkConnectivitySpoke> nccGateway,
  ) = ComputeRouterNetworkNccGateway;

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

/// The [ComputeRouterNetwork.network] choice: sets `network`.
final class ComputeRouterNetworkChoice extends ComputeRouterNetwork {
  const ComputeRouterNetworkChoice(this.network);

  final RefTo<GoogleComputeNetwork> network;

  @internal
  @override
  String get blockKey => 'network';

  @internal
  @override
  Map<String, Object?> encode() => {
    'network': network.encodeAs('id').toTfJson(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'network': network.encodeAs('id')};
}

/// The [ComputeRouterNetwork.nccGateway] choice: sets `ncc_gateway`.
final class ComputeRouterNetworkNccGateway extends ComputeRouterNetwork {
  const ComputeRouterNetworkNccGateway(this.nccGateway);

  final RefTo<GoogleNetworkConnectivitySpoke> nccGateway;

  @internal
  @override
  String get blockKey => 'ncc_gateway';

  @internal
  @override
  Map<String, Object?> encode() => {
    'ncc_gateway': nccGateway.encodeAs('id').toTfJson(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'ncc_gateway': nccGateway.encodeAs('id'),
  };
}

/// Typed helper for the `md5_authentication_keys` block of
/// `google_compute_router` (derived from provider schema).
@immutable
final class ComputeRouterMd5AuthenticationKeys {
  const ComputeRouterMd5AuthenticationKeys({
    required this.key,
    required this.name,
  });

  final Sensitive<String> key;

  final TfArg<String> name;

  @internal
  Map<String, Object?> encode() => {
    'key': key.toTfJson(),
    'name': name.toTfJson(),
  };
}

/// Typed helper for the `params` block of
/// `google_compute_router` (derived from provider schema).
@immutable
final class ComputeRouterParams {
  const ComputeRouterParams({this.resourceManagerTags});

  final TfArg<Map<String, String>>? resourceManagerTags;

  @internal
  Map<String, Object?> encode() => {
    'resource_manager_tags': ?resourceManagerTags?.toTfJson(),
  };
}

/// Factory wrapper for `google_compute_router`.
///
/// Represents a Router resource.
final class GoogleComputeRouter extends Resource {
  GoogleComputeRouter(
    super.localName, {
    required TfArg<String> name,
    ComputeRouterNetwork? network,
    TfArg<String>? region,
    TfArg<String>? deletionPolicy,
    TfArg<String>? project,
    TfArg<String>? description,
    TfArg<bool>? encryptedInterconnectRouter,
    ComputeRouterBgp? bgp,
    ComputeRouterMd5AuthenticationKeys? md5AuthenticationKeys,
    ComputeRouterParams? params,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'name': name,
           ...?network?.argMap,
           'region': ?region,
           'deletion_policy': ?deletionPolicy,
           'project': ?project,
           'description': ?description,
           'encrypted_interconnect_router': ?encryptedInterconnectRouter,
           if (bgp != null) 'bgp': TfArg.literal([bgp.encode()]),
           if (md5AuthenticationKeys != null)
             'md5_authentication_keys': TfArg.literal(
               md5AuthenticationKeys.encode(),
             ),
           if (params != null) 'params': TfArg.literal(params.encode()),
         },
       );

  static const String tfType = 'google_compute_router';

  @override
  Set<String> get sensitiveFields => _googleComputeRouterSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleComputeRouter>`.
  RefTo<GoogleComputeRouter> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `creation_timestamp` attribute.
  TfRef<String> get creationTimestamp =>
      TfRef.attribute<String>(this, 'creation_timestamp');

  /// Reference to `router_id` attribute.
  TfRef<num> get routerId => TfRef.attribute<num>(this, 'router_id');

  /// Reference to `self_link` attribute.
  TfRef<String> get selfLink => TfRef.attribute<String>(this, 'self_link');

  /// Reference to `deletion_policy` attribute.
  TfRef<String> get deletionPolicy =>
      TfRef.attribute<String>(this, 'deletion_policy');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `encrypted_interconnect_router` attribute.
  TfRef<bool> get encryptedInterconnectRouter =>
      TfRef.attribute<bool>(this, 'encrypted_interconnect_router');

  /// Reference to `ncc_gateway` attribute.
  TfRef<String> get nccGateway => TfRef.attribute<String>(this, 'ncc_gateway');

  /// Reference to `network` attribute.
  TfRef<String> get network => TfRef.attribute<String>(this, 'network');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  TfRef<String> get id => TfRef.attribute<String>(this, 'id');
}
