// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../network/google_network_security_mirroring_endpoint_group.dart'
    show GoogleNetworkSecurityMirroringEndpointGroup;

/// Sensitive field paths for `google_network_security_mirroring_endpoint`.
const Set<String> _googleNetworkSecurityMirroringEndpointSensitive = <String>{};

/// Factory wrapper for `google_network_security_mirroring_endpoint`.
///
/// An endpoint is a managed mirroring collector that provides enhanced packet
/// enrichment capabilities and support for multiple replica destinations.
/// Endpoints are always part of a global endpoint group which represents a
/// global "mirroring broker" service.
///
/// Network Security **mirroring endpoint** — zonal Out-of-band (OOB)
/// mirroring endpoint bound to an endpoint group.
///
/// **Cost / apply:** gcp-cost: Network Security `E749-01A2-AE1F` Out-of-band
/// Integration Deployment Uptime SKU `E55D-280B-82DD` **$0.025/h** (Data
/// Processing `88A5-6AEF-68F2` **$0.008/GiBy**). billing-behavior: OOB
/// mirroring endpoints / associations sit on the never_apply OOB deployment
/// path. **Never** wire into apply-smoke.
final class GoogleNetworkSecurityMirroringEndpoint extends Resource {
  GoogleNetworkSecurityMirroringEndpoint(
    super.localName, {
    required TfArg<String> location,
    required TfArg<String> mirroringEndpointId,
    required RefTo<GoogleNetworkSecurityMirroringEndpointGroup>
    mirroringEndpointGroup,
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
           'mirroring_endpoint_id': mirroringEndpointId,
           'mirroring_endpoint_group': mirroringEndpointGroup.encodeAs('id'),
           'description': ?description,
           'labels': ?labels,
           'project': ?project,
           'deletion_policy': ?deletionPolicy,
         },
       );

  static const String tfType = 'google_network_security_mirroring_endpoint';

  @override
  Set<String> get sensitiveFields =>
      _googleNetworkSecurityMirroringEndpointSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleNetworkSecurityMirroringEndpoint>`.
  RefTo<GoogleNetworkSecurityMirroringEndpoint> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `create_time` attribute.
  TfRef<String> get createTime => TfRef.attribute<String>(this, 'create_time');

  /// Reference to `effective_labels` attribute.
  TfRef<Map<String, String>> get effectiveLabels =>
      TfRef.attribute<Map<String, String>>(this, 'effective_labels');

  /// Reference to `reconciling` attribute.
  TfRef<bool> get reconciling => TfRef.attribute<bool>(this, 'reconciling');

  /// Reference to `state` attribute.
  TfRef<String> get state => TfRef.attribute<String>(this, 'state');

  /// Reference to `terraform_labels` attribute.
  TfRef<Map<String, String>> get terraformLabels =>
      TfRef.attribute<Map<String, String>>(this, 'terraform_labels');

  /// Reference to `update_time` attribute.
  TfRef<String> get updateTime => TfRef.attribute<String>(this, 'update_time');

  /// Reference to `deletion_policy` attribute.
  TfRef<String> get deletionPolicy =>
      TfRef.attribute<String>(this, 'deletion_policy');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `labels` attribute.
  TfRef<Map<String, String>> get labels =>
      TfRef.attribute<Map<String, String>>(this, 'labels');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `mirroring_endpoint_group` attribute.
  TfRef<String> get mirroringEndpointGroup =>
      TfRef.attribute<String>(this, 'mirroring_endpoint_group');

  /// Reference to `mirroring_endpoint_id` attribute.
  TfRef<String> get mirroringEndpointId =>
      TfRef.attribute<String>(this, 'mirroring_endpoint_id');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');
}
