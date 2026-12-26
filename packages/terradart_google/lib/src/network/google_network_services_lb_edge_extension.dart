// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../compute/google_compute_global_forwarding_rule.dart'
    show GoogleComputeGlobalForwardingRule;
import '../network/google_network_services_wasm_plugin.dart'
    show GoogleNetworkServicesWasmPlugin;

/// Sensitive field paths for `google_network_services_lb_edge_extension`.
const Set<String> _googleNetworkServicesLbEdgeExtensionSensitive = <String>{};

/// Network Services Lb Edge Extension Load Balancing enum for `load_balancing_scheme`.
extension type const NetworkServicesLbEdgeExtensionLoadBalancingScheme._(
  TfArg<String> _
)
    implements TfArg<String> {
  NetworkServicesLbEdgeExtensionLoadBalancingScheme.variable(String name)
    : this._(TfArg.variable(name));
  NetworkServicesLbEdgeExtensionLoadBalancingScheme.expression(String template)
    : this._(TfArg.expression(template));
  const NetworkServicesLbEdgeExtensionLoadBalancingScheme.arg(TfArg<String> arg)
    : this._(arg);

  static const externalManaged =
      NetworkServicesLbEdgeExtensionLoadBalancingScheme._(
        TfArgLiteral('EXTERNAL_MANAGED'),
      );

  static const List<NetworkServicesLbEdgeExtensionLoadBalancingScheme> values =
      [externalManaged];
}

/// Typed helper for the `extension_chains` block of
/// `google_network_services_lb_edge_extension` (derived from provider schema).
@immutable
final class NetworkServicesLbEdgeExtensionChains {
  const NetworkServicesLbEdgeExtensionChains({
    required this.name,
    required this.extensions,
    required this.matchCondition,
  });

  final TfArg<String> name;

  final List<NetworkServicesLbEdgeExtensionExtensions> extensions;

  final NetworkServicesLbEdgeExtensionMatchCondition matchCondition;

  @internal
  Map<String, Object?> encode() => {
    'name': name.toTfJson(),
    'extensions': [for (final e in extensions) e.encode()],
    'match_condition': matchCondition.encode(),
  };
}

/// Typed helper for the `extension_chains.extensions` block of
/// `google_network_services_lb_edge_extension` (derived from provider schema).
@immutable
final class NetworkServicesLbEdgeExtensionExtensions {
  const NetworkServicesLbEdgeExtensionExtensions({
    this.failOpen,
    this.forwardAttributes,
    this.forwardHeaders,
    required this.name,
    required this.service,
    this.supportedEvents,
  });

  final TfArg<bool>? failOpen;

  final TfArg<List<String>>? forwardAttributes;

  final TfArg<List<String>>? forwardHeaders;

  final TfArg<String> name;

  final RefTo<GoogleNetworkServicesWasmPlugin> service;

  final List<NetworkServicesLbEdgeExtensionSupportedEvents>? supportedEvents;

  @internal
  Map<String, Object?> encode() => {
    'fail_open': ?failOpen?.toTfJson(),
    'forward_attributes': ?forwardAttributes?.toTfJson(),
    'forward_headers': ?forwardHeaders?.toTfJson(),
    'name': name.toTfJson(),
    'service': service.encodeAs('id').toTfJson(),
    'supported_events': ?supportedEvents?.toTfJson(),
  };
}

/// `supported_events` — derived from the provider schema description.
extension type const NetworkServicesLbEdgeExtensionSupportedEvents._(
  TfArg<String> _
)
    implements TfArg<String> {
  NetworkServicesLbEdgeExtensionSupportedEvents.variable(String name)
    : this._(TfArg.variable(name));
  NetworkServicesLbEdgeExtensionSupportedEvents.expression(String template)
    : this._(TfArg.expression(template));
  const NetworkServicesLbEdgeExtensionSupportedEvents.arg(TfArg<String> arg)
    : this._(arg);
  NetworkServicesLbEdgeExtensionSupportedEvents.allOf(TfArg<List<String>> whole)
    : this._(TfArgAll(whole));

  static const requestHeaders = NetworkServicesLbEdgeExtensionSupportedEvents._(
    TfArgLiteral('REQUEST_HEADERS'),
  );
  static const requestBody = NetworkServicesLbEdgeExtensionSupportedEvents._(
    TfArgLiteral('REQUEST_BODY'),
  );
  static const responseHeaders =
      NetworkServicesLbEdgeExtensionSupportedEvents._(
        TfArgLiteral('RESPONSE_HEADERS'),
      );
  static const responseBody = NetworkServicesLbEdgeExtensionSupportedEvents._(
    TfArgLiteral('RESPONSE_BODY'),
  );
  static const requestTrailers =
      NetworkServicesLbEdgeExtensionSupportedEvents._(
        TfArgLiteral('REQUEST_TRAILERS'),
      );
  static const responseTrailers =
      NetworkServicesLbEdgeExtensionSupportedEvents._(
        TfArgLiteral('RESPONSE_TRAILERS'),
      );

  static const List<NetworkServicesLbEdgeExtensionSupportedEvents> values = [
    requestHeaders,
    requestBody,
    responseHeaders,
    responseBody,
    requestTrailers,
    responseTrailers,
  ];
}

/// Typed helper for the `extension_chains.match_condition` block of
/// `google_network_services_lb_edge_extension` (derived from provider schema).
@immutable
final class NetworkServicesLbEdgeExtensionMatchCondition {
  const NetworkServicesLbEdgeExtensionMatchCondition({
    required this.celExpression,
  });

  final TfArg<String> celExpression;

  @internal
  Map<String, Object?> encode() => {'cel_expression': celExpression.toTfJson()};
}

/// Factory wrapper for `google_network_services_lb_edge_extension`.
///
/// LbEdgeExtension is a resource that lets the extension service influence the
/// selection of backend services and Cloud CDN cache keys by modifying request
/// headers.
///
/// Service Extensions **LbEdgeExtension** — edge callout / plugin chain
/// attached to `EXTERNAL_MANAGED` forwarding rules.
///
/// Schema requires `forwarding_rules` (min 1) and `extension_chains`
/// with a callout `service`. Do **not** wire this into apply-smoke:
/// Cloud LB Forwarding Rule Minimum (Iowa `8295-248B-132F`) is
/// **$0.025/h**.
///
/// **Cost:** gcp-cost: Networking `E505-1604-58F8` Service Extensions
/// Load Balancer Callouts `3C5D-59B9-2035` **$0.10/count**; Plugin
/// Invocations `4C0F-EF59-605D` **$0 until 2e6 then $0.10/count**.
/// billing-behavior: the extension object is invocation-metered — no
/// existence/hourly charge until attached LB traffic invokes it.
/// Enable `networkservices.googleapis.com` before apply.
final class GoogleNetworkServicesLbEdgeExtension extends Resource {
  GoogleNetworkServicesLbEdgeExtension(
    super.localName, {
    required TfArg<String> name,
    required TfArg<String> location,
    required NetworkServicesLbEdgeExtensionLoadBalancingScheme
    loadBalancingScheme,
    required List<RefTo<GoogleComputeGlobalForwardingRule>> forwardingRules,
    required List<NetworkServicesLbEdgeExtensionChains> extensionChains,
    TfArg<String>? description,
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
           'location': location,
           'load_balancing_scheme': loadBalancingScheme,
           'forwarding_rules': forwardingRules.encodeAs('self_link'),
           'extension_chains': TfArg.literal([
             for (final e in extensionChains) e.encode(),
           ]),
           'description': ?description,
           'labels': ?labels,
           'deletion_policy': ?deletionPolicy,
           'project': ?project,
         },
       );

  static const String tfType = 'google_network_services_lb_edge_extension';

  @override
  Set<String> get sensitiveFields =>
      _googleNetworkServicesLbEdgeExtensionSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleNetworkServicesLbEdgeExtension>`.
  RefTo<GoogleNetworkServicesLbEdgeExtension> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `effective_labels` attribute.
  TfRef<Map<String, String>> get effectiveLabels =>
      TfRef.attribute<Map<String, String>>(this, 'effective_labels');

  /// Reference to `terraform_labels` attribute.
  TfRef<Map<String, String>> get terraformLabels =>
      TfRef.attribute<Map<String, String>>(this, 'terraform_labels');

  /// Reference to `deletion_policy` attribute.
  TfRef<String> get deletionPolicy =>
      TfRef.attribute<String>(this, 'deletion_policy');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `forwarding_rules` attribute.
  TfRef<List<String>> get forwardingRules =>
      TfRef.attribute<List<String>>(this, 'forwarding_rules');

  /// Reference to `labels` attribute.
  TfRef<Map<String, String>> get labels =>
      TfRef.attribute<Map<String, String>>(this, 'labels');

  /// Reference to `load_balancing_scheme` attribute.
  TfRef<String> get loadBalancingScheme =>
      TfRef.attribute<String>(this, 'load_balancing_scheme');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');
}
