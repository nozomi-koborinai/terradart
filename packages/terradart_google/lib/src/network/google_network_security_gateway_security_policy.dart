// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../network/google_network_security_tls_inspection_policy.dart'
    show GoogleNetworkSecurityTlsInspectionPolicy;

/// Sensitive field paths for `google_network_security_gateway_security_policy`.
const Set<String> _googleNetworkSecurityGatewaySecurityPolicySensitive =
    <String>{};

/// Factory wrapper for `google_network_security_gateway_security_policy`.
///
/// The GatewaySecurityPolicy resource contains a collection of
/// GatewaySecurityPolicyRules and associated metadata.
///
/// Network Security **gateway security policy** — metadata container for
/// Secure Web Proxy (SWP) gateway rules.
///
/// Creating a policy alone does not provision a gateway, attach rules that
/// inspect traffic, or bill Secure Web Proxy data-plane SKUs.
///
/// Enable `networksecurity.googleapis.com` via [GoogleProjectService]
/// before apply. Location is typically regional (e.g. `us-central1`).
///
/// Example:
/// ```dart
/// GoogleNetworkSecurityGatewaySecurityPolicy(
///   'swp',
///   name: TfArg.literal('terradart-gateway-policy'),
///   location: TfArg.literal('us-central1'),
///   description: TfArg.literal('Terradart smoke gateway security policy'),
/// );
/// ```
final class GoogleNetworkSecurityGatewaySecurityPolicy extends Resource {
  GoogleNetworkSecurityGatewaySecurityPolicy(
    super.localName, {
    required TfArg<String> name,
    TfArg<String>? location,
    TfArg<String>? description,
    RefTo<GoogleNetworkSecurityTlsInspectionPolicy>? tlsInspectionPolicy,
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
           'description': ?description,
           'tls_inspection_policy': ?tlsInspectionPolicy?.encodeAs('id'),
           'deletion_policy': ?deletionPolicy,
           'project': ?project,
         },
       );

  static const String tfType =
      'google_network_security_gateway_security_policy';

  @override
  Set<String> get sensitiveFields =>
      _googleNetworkSecurityGatewaySecurityPolicySensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleNetworkSecurityGatewaySecurityPolicy>`.
  RefTo<GoogleNetworkSecurityGatewaySecurityPolicy> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `create_time` attribute.
  TfRef<String> get createTime => TfRef.attribute<String>(this, 'create_time');

  /// Reference to `self_link` attribute.
  TfRef<String> get selfLink => TfRef.attribute<String>(this, 'self_link');

  /// Reference to `update_time` attribute.
  TfRef<String> get updateTime => TfRef.attribute<String>(this, 'update_time');

  /// Reference to `deletion_policy` attribute.
  TfRef<String> get deletionPolicy =>
      TfRef.attribute<String>(this, 'deletion_policy');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');

  /// Reference to `tls_inspection_policy` attribute.
  TfRef<String> get tlsInspectionPolicy =>
      TfRef.attribute<String>(this, 'tls_inspection_policy');
}
