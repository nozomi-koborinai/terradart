// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../identity/google_cloud_identity_group.dart'
    show GoogleCloudIdentityGroup;

/// Sensitive field paths for `google_cloud_identity_group_transitive_memberships`.
const Set<String> _googleCloudIdentityGroupTransitiveMembershipsSensitive =
    <String>{};

/// Factory wrapper for `google_cloud_identity_group_transitive_memberships`.
///
/// Read-only data source on the apply-excluded leftover path
/// (synth + `terraform validate` only). Do not apply.
final class DataGoogleCloudIdentityGroupTransitiveMemberships extends Data {
  DataGoogleCloudIdentityGroupTransitiveMemberships(
    super.localName, {
    required RefTo<GoogleCloudIdentityGroup> group,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(terraformType: tfType, argMap: {'group': group.encodeAs('id')});

  static const String tfType =
      'google_cloud_identity_group_transitive_memberships';

  @override
  Set<String> get sensitiveFields =>
      _googleCloudIdentityGroupTransitiveMembershipsSensitive;

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `memberships` attribute.
  TfRef<List<Map<String, Object?>>> get memberships =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'memberships');

  /// Reference to `group` attribute.
  TfRef<String> get group => TfRef.attribute<String>(this, 'group');
}
