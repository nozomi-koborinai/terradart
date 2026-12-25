// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../apigee/google_apigee_organization.dart'
    show GoogleApigeeOrganization;

/// Sensitive field paths for `google_apigee_control_plane_access`.
const Set<String> _googleApigeeControlPlaneAccessSensitive = <String>{};

/// Factory wrapper for `google_apigee_control_plane_access`.
///
/// Authorize the Runtime components to access directly with Apigee Control
/// Plane.
///
/// Apigee **control plane access** — identities allowed to publish analytics
/// / synchronize the control plane for an organization.
///
/// **Cost / apply:** gcp-cost: no Control-plane-access SKU under Apigee
/// `1C2D-8C78-EC58` (list_skus keyword Control → 0). billing-behavior:
/// requires a never_apply [GoogleApigeeOrganization] (Gateway Node Hours
/// `0136-18C1-DD41` **$1.025/h**). Debt-only on `terradart-validate`.
/// **Never** wire into apply-smoke.
final class GoogleApigeeControlPlaneAccess extends Resource {
  GoogleApigeeControlPlaneAccess(
    super.localName, {
    required RefTo<GoogleApigeeOrganization> name,
    TfArg<List<String>>? synchronizerIdentities,
    TfArg<List<String>>? analyticsPublisherIdentities,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'name': name.encodeAs('name'),
           'synchronizer_identities': ?synchronizerIdentities,
           'analytics_publisher_identities': ?analyticsPublisherIdentities,
         },
       );

  static const String tfType = 'google_apigee_control_plane_access';

  @override
  Set<String> get sensitiveFields => _googleApigeeControlPlaneAccessSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleApigeeControlPlaneAccess>`.
  RefTo<GoogleApigeeControlPlaneAccess> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `analytics_publisher_identities` attribute.
  TfRef<List<String>> get analyticsPublisherIdentities =>
      TfRef.attribute<List<String>>(this, 'analytics_publisher_identities');

  /// Reference to `synchronizer_identities` attribute.
  TfRef<List<String>> get synchronizerIdentities =>
      TfRef.attribute<List<String>>(this, 'synchronizer_identities');
}
