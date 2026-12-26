// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../network/google_network_services_multicast_consumer_association.dart'
    show GoogleNetworkServicesMulticastConsumerAssociation;
import '../network/google_network_services_multicast_group_range_activation.dart'
    show GoogleNetworkServicesMulticastGroupRangeActivation;

/// Sensitive field paths for `google_network_services_multicast_group_consumer_activation`.
const Set<String>
_googleNetworkServicesMulticastGroupConsumerActivationSensitive = <String>{};

/// Typed helper for the `log_config` block of
/// `google_network_services_multicast_group_consumer_activation` (derived from provider schema).
@immutable
final class NetworkServicesMulticastGroupConsumerActivationLogConfig {
  const NetworkServicesMulticastGroupConsumerActivationLogConfig({
    this.enabled,
  });

  final TfArg<bool>? enabled;

  @internal
  Map<String, Object?> encode() => {'enabled': ?enabled?.toTfJson()};
}

/// Factory wrapper for `google_network_services_multicast_group_consumer_activation`.
///
/// Create a multicast group consumer activation in the specified location of
/// the current project.
///
/// Network Services **multicast group consumer activation** — enables consumer receive on a group range.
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
final class GoogleNetworkServicesMulticastGroupConsumerActivation
    extends Resource {
  GoogleNetworkServicesMulticastGroupConsumerActivation(
    super.localName, {
    required TfArg<String> location,
    required TfArg<String> multicastGroupConsumerActivationId,
    required RefTo<GoogleNetworkServicesMulticastConsumerAssociation>
    multicastConsumerAssociation,
    required RefTo<GoogleNetworkServicesMulticastGroupRangeActivation>
    multicastGroupRangeActivation,
    NetworkServicesMulticastGroupConsumerActivationLogConfig? logConfig,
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
           'multicast_group_consumer_activation_id':
               multicastGroupConsumerActivationId,
           'multicast_consumer_association': multicastConsumerAssociation
               .encodeAs('id'),
           'multicast_group_range_activation': multicastGroupRangeActivation
               .encodeAs('id'),
           if (logConfig != null)
             'log_config': TfArg.literal(logConfig.encode()),
           'description': ?description,
           'labels': ?labels,
           'project': ?project,
           'deletion_policy': ?deletionPolicy,
         },
       );

  static const String tfType =
      'google_network_services_multicast_group_consumer_activation';

  @override
  Set<String> get sensitiveFields =>
      _googleNetworkServicesMulticastGroupConsumerActivationSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleNetworkServicesMulticastGroupConsumerActivation>`.
  RefTo<GoogleNetworkServicesMulticastGroupConsumerActivation> get ref =>
      RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `create_time` attribute.
  TfRef<String> get createTime => TfRef.attribute<String>(this, 'create_time');

  /// Reference to `effective_labels` attribute.
  TfRef<Map<String, String>> get effectiveLabels =>
      TfRef.attribute<Map<String, String>>(this, 'effective_labels');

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

  /// Reference to `multicast_consumer_association` attribute.
  TfRef<String> get multicastConsumerAssociation =>
      TfRef.attribute<String>(this, 'multicast_consumer_association');

  /// Reference to `multicast_group_consumer_activation_id` attribute.
  TfRef<String> get multicastGroupConsumerActivationId =>
      TfRef.attribute<String>(this, 'multicast_group_consumer_activation_id');

  /// Reference to `multicast_group_range_activation` attribute.
  TfRef<String> get multicastGroupRangeActivation =>
      TfRef.attribute<String>(this, 'multicast_group_range_activation');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');
}
