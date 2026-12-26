// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';
import 'package:terradart_google/terradart_google.dart'
    show GoogleGkeHubMembership;

/// Sensitive field paths for `google_gke_hub_membership_rbac_role_binding`.
const Set<String> _googleGkeHubMembershipRbacRoleBindingSensitive = <String>{};

/// Typed helper for the `role` block of
/// `google_gke_hub_membership_rbac_role_binding` (derived from provider schema).
@immutable
final class GkeHubMembershipRbacRoleBindingRole {
  const GkeHubMembershipRbacRoleBindingRole({required this.predefinedRole});

  final GkeHubMembershipRbacRoleBindingPredefinedRole predefinedRole;

  @internal
  Map<String, Object?> encode() => {
    'predefined_role': predefinedRole.toTfJson(),
  };
}

/// `predefined_role` — derived from the provider schema description.
extension type const GkeHubMembershipRbacRoleBindingPredefinedRole._(
  TfArg<String> _
)
    implements TfArg<String> {
  GkeHubMembershipRbacRoleBindingPredefinedRole.variable(String name)
    : this._(TfArg.variable(name));
  GkeHubMembershipRbacRoleBindingPredefinedRole.expression(String template)
    : this._(TfArg.expression(template));
  const GkeHubMembershipRbacRoleBindingPredefinedRole.arg(TfArg<String> arg)
    : this._(arg);

  static const unknown = GkeHubMembershipRbacRoleBindingPredefinedRole._(
    TfArgLiteral('UNKNOWN'),
  );
  static const admin = GkeHubMembershipRbacRoleBindingPredefinedRole._(
    TfArgLiteral('ADMIN'),
  );
  static const edit = GkeHubMembershipRbacRoleBindingPredefinedRole._(
    TfArgLiteral('EDIT'),
  );
  static const view = GkeHubMembershipRbacRoleBindingPredefinedRole._(
    TfArgLiteral('VIEW'),
  );
  static const anthosSupport = GkeHubMembershipRbacRoleBindingPredefinedRole._(
    TfArgLiteral('ANTHOS_SUPPORT'),
  );

  static const List<GkeHubMembershipRbacRoleBindingPredefinedRole> values = [
    unknown,
    admin,
    edit,
    view,
    anthosSupport,
  ];
}

/// Factory wrapper for `google_gke_hub_membership_rbac_role_binding`.
///
/// RBACRoleBinding represents a rbacrolebinding across the Fleet.
final class GoogleGkeHubMembershipRbacRoleBinding extends Resource {
  GoogleGkeHubMembershipRbacRoleBinding(
    super.localName, {
    TfArg<String>? deletionPolicy,
    required TfArg<String> location,
    required RefTo<GoogleGkeHubMembership> membershipId,
    required TfArg<String> membershipRbacRoleBindingId,
    TfArg<String>? project,
    required TfArg<String> user,
    required GkeHubMembershipRbacRoleBindingRole role,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'deletion_policy': ?deletionPolicy,
           'location': location,
           'membership_id': membershipId.encodeAs('membership_id'),
           'membership_rbac_role_binding_id': membershipRbacRoleBindingId,
           'project': ?project,
           'user': user,
           'role': TfArg.literal(role.encode()),
         },
       );

  static const String tfType = 'google_gke_hub_membership_rbac_role_binding';

  @override
  Set<String> get sensitiveFields =>
      _googleGkeHubMembershipRbacRoleBindingSensitive;

  @override
  String get defaultProvider => 'google-beta';

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleGkeHubMembershipRbacRoleBinding>`.
  RefTo<GoogleGkeHubMembershipRbacRoleBinding> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `create_time` attribute.
  TfRef<String> get createTime => TfRef.attribute<String>(this, 'create_time');

  /// Reference to `delete_time` attribute.
  TfRef<String> get deleteTime => TfRef.attribute<String>(this, 'delete_time');

  /// Reference to `state` attribute.
  TfRef<List<Map<String, Object?>>> get state =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'state');

  /// Reference to `uid` attribute.
  TfRef<String> get uid => TfRef.attribute<String>(this, 'uid');

  /// Reference to `update_time` attribute.
  TfRef<String> get updateTime => TfRef.attribute<String>(this, 'update_time');

  /// Reference to `deletion_policy` attribute.
  TfRef<String> get deletionPolicy =>
      TfRef.attribute<String>(this, 'deletion_policy');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `membership_id` attribute.
  TfRef<String> get membershipId =>
      TfRef.attribute<String>(this, 'membership_id');

  /// Reference to `membership_rbac_role_binding_id` attribute.
  TfRef<String> get membershipRbacRoleBindingId =>
      TfRef.attribute<String>(this, 'membership_rbac_role_binding_id');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');

  /// Reference to `user` attribute.
  TfRef<String> get user => TfRef.attribute<String>(this, 'user');
}
