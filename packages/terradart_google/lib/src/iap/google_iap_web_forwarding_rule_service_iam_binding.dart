// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../compute/google_compute_global_forwarding_rule.dart'
    show GoogleComputeGlobalForwardingRule;
import '../iam/iam_principal.dart' show IamPrincipal;

/// Sensitive field paths for `google_iap_web_forwarding_rule_service_iam_binding`.
const Set<String> _googleIapWebForwardingRuleServiceIamBindingSensitive =
    <String>{};

/// Typed helper for the `condition` block of
/// `google_iap_web_forwarding_rule_service_iam_binding` (derived from provider schema).
@immutable
final class IapWebForwardingRuleServiceIamBindingCondition {
  const IapWebForwardingRuleServiceIamBindingCondition({
    this.description,
    required this.expression,
    required this.title,
  });

  final TfArg<String>? description;

  final TfArg<String> expression;

  final TfArg<String> title;

  @internal
  Map<String, Object?> encode() => {
    'description': ?description?.toTfJson(),
    'expression': expression.toTfJson(),
    'title': title.toTfJson(),
  };
}

/// Factory wrapper for `google_iap_web_forwarding_rule_service_iam_binding`.
///
/// Authoritative IAM binding for a single `role` on an IAP-protected
/// global/regional forwarding rule service.
///
/// Replaces the entire member list for that role, overwriting grants made
/// outside Terraform. Prefer [GoogleIapWebForwardingRuleServiceIamMember] for additive grants.
final class GoogleIapWebForwardingRuleServiceIamBinding extends Resource {
  GoogleIapWebForwardingRuleServiceIamBinding(
    super.localName, {
    required RefTo<GoogleComputeGlobalForwardingRule> forwardingRuleServiceName,
    required TfArg<String> role,
    required List<IamPrincipal> members,
    IapWebForwardingRuleServiceIamBindingCondition? condition,
    TfArg<String>? project,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'forwarding_rule_service_name': forwardingRuleServiceName.encodeAs(
             'name',
           ),
           'role': role,
           'members': members.encode(),
           if (condition != null)
             'condition': TfArg.literal(condition.encode()),
           'project': ?project,
         },
       );

  static const String tfType =
      'google_iap_web_forwarding_rule_service_iam_binding';

  @override
  Set<String> get sensitiveFields =>
      _googleIapWebForwardingRuleServiceIamBindingSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleIapWebForwardingRuleServiceIamBinding>`.
  RefTo<GoogleIapWebForwardingRuleServiceIamBinding> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `etag` attribute.
  TfRef<String> get etag => TfRef.attribute<String>(this, 'etag');

  /// Reference to `forwarding_rule_service_name` attribute.
  TfRef<String> get forwardingRuleServiceName =>
      TfRef.attribute<String>(this, 'forwarding_rule_service_name');

  /// Reference to `members` attribute.
  TfRef<List<String>> get members =>
      TfRef.attribute<List<String>>(this, 'members');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');

  /// Reference to `role` attribute.
  TfRef<String> get role => TfRef.attribute<String>(this, 'role');
}
