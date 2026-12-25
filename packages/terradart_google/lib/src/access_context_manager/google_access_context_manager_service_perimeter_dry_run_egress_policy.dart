// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../access_context_manager/google_access_context_manager_access_level.dart'
    show GoogleAccessContextManagerAccessLevel;
import '../access_context_manager/google_access_context_manager_service_perimeter.dart'
    show GoogleAccessContextManagerServicePerimeter;

/// Sensitive field paths for `google_access_context_manager_service_perimeter_dry_run_egress_policy`.
const Set<String>
_googleAccessContextManagerServicePerimeterDryRunEgressPolicySensitive =
    <String>{};

/// Typed helper for the `egress_from` block of
/// `google_access_context_manager_service_perimeter_dry_run_egress_policy` (derived from provider schema).
@immutable
final class AccessContextManagerServicePerimeterDryRunEgressPolicyEgressFrom {
  const AccessContextManagerServicePerimeterDryRunEgressPolicyEgressFrom({
    this.identities,
    this.identityType,
    this.sourceRestriction,
    this.sources,
  });

  final TfArg<List<String>>? identities;

  final AccessContextManagerServicePerimeterDryRunEgressPolicyIdentityType?
  identityType;

  final AccessContextManagerServicePerimeterDryRunEgressPolicySourceRestriction?
  sourceRestriction;

  final List<AccessContextManagerServicePerimeterDryRunEgressPolicySources>?
  sources;

  @internal
  Map<String, Object?> encode() => {
    'identities': ?identities?.toTfJson(),
    'identity_type': ?identityType?.toTfJson(),
    'source_restriction': ?sourceRestriction?.toTfJson(),
    if (sources != null) 'sources': [for (final e in sources!) e.encode()],
  };
}

/// `identity_type` — derived from the provider schema description.
extension type const AccessContextManagerServicePerimeterDryRunEgressPolicyIdentityType._(
  TfArg<String> _
)
    implements TfArg<String> {
  AccessContextManagerServicePerimeterDryRunEgressPolicyIdentityType.variable(
    String name,
  ) : this._(TfArg.variable(name));
  AccessContextManagerServicePerimeterDryRunEgressPolicyIdentityType.expression(
    String template,
  ) : this._(TfArg.expression(template));
  const AccessContextManagerServicePerimeterDryRunEgressPolicyIdentityType.arg(
    TfArg<String> arg,
  ) : this._(arg);

  static const anyIdentity =
      AccessContextManagerServicePerimeterDryRunEgressPolicyIdentityType._(
        TfArgLiteral('ANY_IDENTITY'),
      );
  static const anyUserAccount =
      AccessContextManagerServicePerimeterDryRunEgressPolicyIdentityType._(
        TfArgLiteral('ANY_USER_ACCOUNT'),
      );
  static const anyServiceAccount =
      AccessContextManagerServicePerimeterDryRunEgressPolicyIdentityType._(
        TfArgLiteral('ANY_SERVICE_ACCOUNT'),
      );

  static const List<
    AccessContextManagerServicePerimeterDryRunEgressPolicyIdentityType
  >
  values = [anyIdentity, anyUserAccount, anyServiceAccount];
}

/// `source_restriction` — derived from the provider schema description.
extension type const AccessContextManagerServicePerimeterDryRunEgressPolicySourceRestriction._(
  TfArg<String> _
)
    implements TfArg<String> {
  AccessContextManagerServicePerimeterDryRunEgressPolicySourceRestriction.variable(
    String name,
  ) : this._(TfArg.variable(name));
  AccessContextManagerServicePerimeterDryRunEgressPolicySourceRestriction.expression(
    String template,
  ) : this._(TfArg.expression(template));
  const AccessContextManagerServicePerimeterDryRunEgressPolicySourceRestriction.arg(
    TfArg<String> arg,
  ) : this._(arg);

  static const sourceRestrictionEnabled =
      AccessContextManagerServicePerimeterDryRunEgressPolicySourceRestriction._(
        TfArgLiteral('SOURCE_RESTRICTION_ENABLED'),
      );
  static const sourceRestrictionDisabled =
      AccessContextManagerServicePerimeterDryRunEgressPolicySourceRestriction._(
        TfArgLiteral('SOURCE_RESTRICTION_DISABLED'),
      );

  static const List<
    AccessContextManagerServicePerimeterDryRunEgressPolicySourceRestriction
  >
  values = [sourceRestrictionEnabled, sourceRestrictionDisabled];
}

/// Typed helper for the `egress_from.sources` block of
/// `google_access_context_manager_service_perimeter_dry_run_egress_policy` (derived from provider schema).
@immutable
final class AccessContextManagerServicePerimeterDryRunEgressPolicySources {
  const AccessContextManagerServicePerimeterDryRunEgressPolicySources({
    this.accessLevel,
    this.resource,
    this.pscEndpoint,
  });

  final RefTo<GoogleAccessContextManagerAccessLevel>? accessLevel;

  final TfArg<String>? resource;

  final AccessContextManagerServicePerimeterDryRunEgressPolicyPscEndpoint?
  pscEndpoint;

  @internal
  Map<String, Object?> encode() => {
    'access_level': ?accessLevel?.encodeAs('name').toTfJson(),
    'resource': ?resource?.toTfJson(),
    'psc_endpoint': ?pscEndpoint?.encode(),
  };
}

/// Typed helper for the `egress_from.sources.psc_endpoint` block of
/// `google_access_context_manager_service_perimeter_dry_run_egress_policy` (derived from provider schema).
@immutable
final class AccessContextManagerServicePerimeterDryRunEgressPolicyPscEndpoint {
  const AccessContextManagerServicePerimeterDryRunEgressPolicyPscEndpoint({
    this.forwardingRule,
  });

  final TfArg<String>? forwardingRule;

  @internal
  Map<String, Object?> encode() => {
    'forwarding_rule': ?forwardingRule?.toTfJson(),
  };
}

/// Typed helper for the `egress_to` block of
/// `google_access_context_manager_service_perimeter_dry_run_egress_policy` (derived from provider schema).
@immutable
final class AccessContextManagerServicePerimeterDryRunEgressPolicyEgressTo {
  const AccessContextManagerServicePerimeterDryRunEgressPolicyEgressTo({
    this.externalResources,
    this.resources,
    this.roles,
    this.operations,
  });

  final TfArg<List<String>>? externalResources;

  final TfArg<List<String>>? resources;

  final TfArg<List<String>>? roles;

  final List<AccessContextManagerServicePerimeterDryRunEgressPolicyOperations>?
  operations;

  @internal
  Map<String, Object?> encode() => {
    'external_resources': ?externalResources?.toTfJson(),
    'resources': ?resources?.toTfJson(),
    'roles': ?roles?.toTfJson(),
    if (operations != null)
      'operations': [for (final e in operations!) e.encode()],
  };
}

/// Typed helper for the `egress_to.operations` block of
/// `google_access_context_manager_service_perimeter_dry_run_egress_policy` (derived from provider schema).
@immutable
final class AccessContextManagerServicePerimeterDryRunEgressPolicyOperations {
  const AccessContextManagerServicePerimeterDryRunEgressPolicyOperations({
    this.serviceName,
    this.methodSelectors,
  });

  final TfArg<String>? serviceName;

  final List<
    AccessContextManagerServicePerimeterDryRunEgressPolicyMethodSelectors
  >?
  methodSelectors;

  @internal
  Map<String, Object?> encode() => {
    'service_name': ?serviceName?.toTfJson(),
    if (methodSelectors != null)
      'method_selectors': [for (final e in methodSelectors!) e.encode()],
  };
}

/// Typed helper for the `egress_to.operations.method_selectors` block of
/// `google_access_context_manager_service_perimeter_dry_run_egress_policy` (derived from provider schema).
@immutable
final class AccessContextManagerServicePerimeterDryRunEgressPolicyMethodSelectors {
  const AccessContextManagerServicePerimeterDryRunEgressPolicyMethodSelectors({
    this.method,
    this.permission,
  });

  final TfArg<String>? method;

  final TfArg<String>? permission;

  @internal
  Map<String, Object?> encode() => {
    'method': ?method?.toTfJson(),
    'permission': ?permission?.toTfJson(),
  };
}

/// Factory wrapper for `google_access_context_manager_service_perimeter_dry_run_egress_policy`.
///
/// Manage a single EgressPolicy in the spec (dry-run) configuration for a
/// service perimeter. EgressPolicies match requests based on egressFrom and
/// egressTo stanzas. For an EgressPolicy to match, both egressFrom and egressTo
/// stanzas must be matched. If an EgressPolicy matches a request, the request
/// is allowed to span the ServicePerimeter boundary. For example, an
/// EgressPolicy can be used to allow VMs on networks within the
/// ServicePerimeter to access a defined set of resources (projects, folders, or
/// organizations) outside the perimeter in certain contexts (e.g. to read data
/// from a Cloud Storage bucket or query against a BigQuery dataset).
///
/// ~> **Note:** If this resource is used alongside a
/// `google_access_context_manager_service_perimeter` resource, the service
/// perimeter resource must have a `lifecycle` block with `ignore_changes =
/// [spec[0].egress_policies]` so they don't fight over which egress rules
/// should be in the policy.
///
/// ACM dry-run perimeter egress policy — leftover factory on the
/// apply-excluded path (synth + `terraform validate` only).
///
/// Needs an organization / folder / external artifact that
/// standalone terradart-validate cannot supply. Do not apply.
final class GoogleAccessContextManagerServicePerimeterDryRunEgressPolicy
    extends Resource {
  GoogleAccessContextManagerServicePerimeterDryRunEgressPolicy(
    super.localName, {
    TfArg<String>? deletionPolicy,
    required RefTo<GoogleAccessContextManagerServicePerimeter> perimeter,
    TfArg<String>? title,
    AccessContextManagerServicePerimeterDryRunEgressPolicyEgressFrom?
    egressFrom,
    AccessContextManagerServicePerimeterDryRunEgressPolicyEgressTo? egressTo,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'deletion_policy': ?deletionPolicy,
           'perimeter': perimeter.encodeAs('name'),
           'title': ?title,
           if (egressFrom != null)
             'egress_from': TfArg.literal(egressFrom.encode()),
           if (egressTo != null) 'egress_to': TfArg.literal(egressTo.encode()),
         },
       );

  static const String tfType =
      'google_access_context_manager_service_perimeter_dry_run_egress_policy';

  @override
  Set<String> get sensitiveFields =>
      _googleAccessContextManagerServicePerimeterDryRunEgressPolicySensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleAccessContextManagerServicePerimeterDryRunEgressPolicy>`.
  RefTo<GoogleAccessContextManagerServicePerimeterDryRunEgressPolicy> get ref =>
      RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `access_policy_id` attribute.
  TfRef<String> get accessPolicyId =>
      TfRef.attribute<String>(this, 'access_policy_id');

  /// Reference to `etag` attribute.
  TfRef<String> get etag => TfRef.attribute<String>(this, 'etag');

  /// Reference to `deletion_policy` attribute.
  TfRef<String> get deletionPolicy =>
      TfRef.attribute<String>(this, 'deletion_policy');

  /// Reference to `perimeter` attribute.
  TfRef<String> get perimeter => TfRef.attribute<String>(this, 'perimeter');

  /// Reference to `title` attribute.
  TfRef<String> get title => TfRef.attribute<String>(this, 'title');
}
