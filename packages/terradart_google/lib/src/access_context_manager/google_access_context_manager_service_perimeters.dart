// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../access_context_manager/google_access_context_manager_access_level.dart'
    show GoogleAccessContextManagerAccessLevel;

/// Sensitive field paths for `google_access_context_manager_service_perimeters`.
const Set<String> _googleAccessContextManagerServicePerimetersSensitive =
    <String>{};

/// Typed helper for the `service_perimeters` block of
/// `google_access_context_manager_service_perimeters` (derived from provider schema).
@immutable
final class AccessContextManagerServicePerimeters {
  const AccessContextManagerServicePerimeters({
    this.description,
    required this.name,
    this.perimeterType,
    required this.title,
    this.useExplicitDryRunSpec,
    this.spec,
    this.status,
  });

  final TfArg<String>? description;

  final TfArg<String> name;

  final AccessContextManagerServicePerimetersPerimeterType? perimeterType;

  final TfArg<String> title;

  final TfArg<bool>? useExplicitDryRunSpec;

  final AccessContextManagerServicePerimetersSpec? spec;

  final AccessContextManagerServicePerimetersStatus? status;

  @internal
  Map<String, Object?> encode() => {
    'description': ?description?.toTfJson(),
    'name': name.toTfJson(),
    'perimeter_type': ?perimeterType?.toTfJson(),
    'title': title.toTfJson(),
    'use_explicit_dry_run_spec': ?useExplicitDryRunSpec?.toTfJson(),
    'spec': ?spec?.encode(),
    'status': ?status?.encode(),
  };
}

/// `perimeter_type` — derived from the provider schema description.
extension type const AccessContextManagerServicePerimetersPerimeterType._(
  TfArg<String> _
)
    implements TfArg<String> {
  AccessContextManagerServicePerimetersPerimeterType.variable(String name)
    : this._(TfArg.variable(name));
  AccessContextManagerServicePerimetersPerimeterType.expression(String template)
    : this._(TfArg.expression(template));
  const AccessContextManagerServicePerimetersPerimeterType.arg(
    TfArg<String> arg,
  ) : this._(arg);

  static const perimeterTypeRegular =
      AccessContextManagerServicePerimetersPerimeterType._(
        TfArgLiteral('PERIMETER_TYPE_REGULAR'),
      );
  static const perimeterTypeBridge =
      AccessContextManagerServicePerimetersPerimeterType._(
        TfArgLiteral('PERIMETER_TYPE_BRIDGE'),
      );

  static const List<AccessContextManagerServicePerimetersPerimeterType> values =
      [perimeterTypeRegular, perimeterTypeBridge];
}

/// Typed helper for the `service_perimeters.spec` block of
/// `google_access_context_manager_service_perimeters` (derived from provider schema).
@immutable
final class AccessContextManagerServicePerimetersSpec {
  const AccessContextManagerServicePerimetersSpec({
    this.accessLevels,
    this.resources,
    this.restrictedServices,
    this.egressPolicies,
    this.ingressPolicies,
    this.vpcAccessibleServices,
  });

  final List<RefTo<GoogleAccessContextManagerAccessLevel>>? accessLevels;

  final TfArg<List<String>>? resources;

  final TfArg<List<String>>? restrictedServices;

  final List<AccessContextManagerServicePerimetersEgressPolicies>?
  egressPolicies;

  final List<AccessContextManagerServicePerimetersIngressPolicies>?
  ingressPolicies;

  final AccessContextManagerServicePerimetersVpcAccessibleServices?
  vpcAccessibleServices;

  @internal
  Map<String, Object?> encode() => {
    'access_levels': ?accessLevels?.encodeAs('name').toTfJson(),
    'resources': ?resources?.toTfJson(),
    'restricted_services': ?restrictedServices?.toTfJson(),
    if (egressPolicies != null)
      'egress_policies': [for (final e in egressPolicies!) e.encode()],
    if (ingressPolicies != null)
      'ingress_policies': [for (final e in ingressPolicies!) e.encode()],
    'vpc_accessible_services': ?vpcAccessibleServices?.encode(),
  };
}

/// Typed helper for the `service_perimeters.spec.egress_policies` block of
/// `google_access_context_manager_service_perimeters` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class AccessContextManagerServicePerimetersEgressPolicies {
  const AccessContextManagerServicePerimetersEgressPolicies({
    this.title,
    this.egressFrom,
    this.egressTo,
  });

  final TfArg<String>? title;

  final AccessContextManagerServicePerimetersEgressFrom? egressFrom;

  final AccessContextManagerServicePerimetersEgressTo? egressTo;

  @internal
  Map<String, Object?> encode() => {
    'title': ?title?.toTfJson(),
    'egress_from': ?egressFrom?.encode(),
    'egress_to': ?egressTo?.encode(),
  };
}

/// Typed helper for the `service_perimeters.spec.egress_policies.egress_from` block of
/// `google_access_context_manager_service_perimeters` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class AccessContextManagerServicePerimetersEgressFrom {
  const AccessContextManagerServicePerimetersEgressFrom({
    this.identities,
    this.identityType,
    this.sourceRestriction,
    this.sources,
  });

  final TfArg<List<String>>? identities;

  final AccessContextManagerServicePerimetersIdentityType? identityType;

  final AccessContextManagerServicePerimetersSourceRestriction?
  sourceRestriction;

  final List<AccessContextManagerServicePerimetersSources>? sources;

  @internal
  Map<String, Object?> encode() => {
    'identities': ?identities?.toTfJson(),
    'identity_type': ?identityType?.toTfJson(),
    'source_restriction': ?sourceRestriction?.toTfJson(),
    if (sources != null) 'sources': [for (final e in sources!) e.encode()],
  };
}

/// `identity_type` — derived from the provider schema description.
extension type const AccessContextManagerServicePerimetersIdentityType._(
  TfArg<String> _
)
    implements TfArg<String> {
  AccessContextManagerServicePerimetersIdentityType.variable(String name)
    : this._(TfArg.variable(name));
  AccessContextManagerServicePerimetersIdentityType.expression(String template)
    : this._(TfArg.expression(template));
  const AccessContextManagerServicePerimetersIdentityType.arg(TfArg<String> arg)
    : this._(arg);

  static const identityTypeUnspecified =
      AccessContextManagerServicePerimetersIdentityType._(
        TfArgLiteral('IDENTITY_TYPE_UNSPECIFIED'),
      );
  static const anyIdentity =
      AccessContextManagerServicePerimetersIdentityType._(
        TfArgLiteral('ANY_IDENTITY'),
      );
  static const anyUserAccount =
      AccessContextManagerServicePerimetersIdentityType._(
        TfArgLiteral('ANY_USER_ACCOUNT'),
      );
  static const anyServiceAccount =
      AccessContextManagerServicePerimetersIdentityType._(
        TfArgLiteral('ANY_SERVICE_ACCOUNT'),
      );

  static const List<AccessContextManagerServicePerimetersIdentityType> values =
      [identityTypeUnspecified, anyIdentity, anyUserAccount, anyServiceAccount];
}

/// `source_restriction` — derived from the provider schema description.
extension type const AccessContextManagerServicePerimetersSourceRestriction._(
  TfArg<String> _
)
    implements TfArg<String> {
  AccessContextManagerServicePerimetersSourceRestriction.variable(String name)
    : this._(TfArg.variable(name));
  AccessContextManagerServicePerimetersSourceRestriction.expression(
    String template,
  ) : this._(TfArg.expression(template));
  const AccessContextManagerServicePerimetersSourceRestriction.arg(
    TfArg<String> arg,
  ) : this._(arg);

  static const sourceRestrictionUnspecified =
      AccessContextManagerServicePerimetersSourceRestriction._(
        TfArgLiteral('SOURCE_RESTRICTION_UNSPECIFIED'),
      );
  static const sourceRestrictionEnabled =
      AccessContextManagerServicePerimetersSourceRestriction._(
        TfArgLiteral('SOURCE_RESTRICTION_ENABLED'),
      );
  static const sourceRestrictionDisabled =
      AccessContextManagerServicePerimetersSourceRestriction._(
        TfArgLiteral('SOURCE_RESTRICTION_DISABLED'),
      );

  static const List<AccessContextManagerServicePerimetersSourceRestriction>
  values = [
    sourceRestrictionUnspecified,
    sourceRestrictionEnabled,
    sourceRestrictionDisabled,
  ];
}

/// Typed helper for the `service_perimeters.spec.egress_policies.egress_from.sources` block of
/// `google_access_context_manager_service_perimeters` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class AccessContextManagerServicePerimetersSources {
  const AccessContextManagerServicePerimetersSources({
    this.accessLevel,
    this.resource,
    this.pscEndpoint,
  });

  final RefTo<GoogleAccessContextManagerAccessLevel>? accessLevel;

  final TfArg<String>? resource;

  final AccessContextManagerServicePerimetersPscEndpoint? pscEndpoint;

  @internal
  Map<String, Object?> encode() => {
    'access_level': ?accessLevel?.encodeAs('name').toTfJson(),
    'resource': ?resource?.toTfJson(),
    'psc_endpoint': ?pscEndpoint?.encode(),
  };
}

/// Typed helper for the `service_perimeters.spec.egress_policies.egress_from.sources.psc_endpoint` block of
/// `google_access_context_manager_service_perimeters` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class AccessContextManagerServicePerimetersPscEndpoint {
  const AccessContextManagerServicePerimetersPscEndpoint({this.forwardingRule});

  final TfArg<String>? forwardingRule;

  @internal
  Map<String, Object?> encode() => {
    'forwarding_rule': ?forwardingRule?.toTfJson(),
  };
}

/// Typed helper for the `service_perimeters.spec.egress_policies.egress_to` block of
/// `google_access_context_manager_service_perimeters` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class AccessContextManagerServicePerimetersEgressTo {
  const AccessContextManagerServicePerimetersEgressTo({
    this.externalResources,
    this.resources,
    this.roles,
    this.operations,
  });

  final TfArg<List<String>>? externalResources;

  final TfArg<List<String>>? resources;

  final TfArg<List<String>>? roles;

  final List<AccessContextManagerServicePerimetersOperations>? operations;

  @internal
  Map<String, Object?> encode() => {
    'external_resources': ?externalResources?.toTfJson(),
    'resources': ?resources?.toTfJson(),
    'roles': ?roles?.toTfJson(),
    if (operations != null)
      'operations': [for (final e in operations!) e.encode()],
  };
}

/// Typed helper for the `service_perimeters.spec.egress_policies.egress_to.operations` block of
/// `google_access_context_manager_service_perimeters` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class AccessContextManagerServicePerimetersOperations {
  const AccessContextManagerServicePerimetersOperations({
    this.serviceName,
    this.methodSelectors,
  });

  final TfArg<String>? serviceName;

  final List<AccessContextManagerServicePerimetersMethodSelectors>?
  methodSelectors;

  @internal
  Map<String, Object?> encode() => {
    'service_name': ?serviceName?.toTfJson(),
    if (methodSelectors != null)
      'method_selectors': [for (final e in methodSelectors!) e.encode()],
  };
}

/// Typed helper for the `service_perimeters.spec.egress_policies.egress_to.operations.method_selectors` block of
/// `google_access_context_manager_service_perimeters` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class AccessContextManagerServicePerimetersMethodSelectors {
  const AccessContextManagerServicePerimetersMethodSelectors({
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

/// Typed helper for the `service_perimeters.spec.ingress_policies` block of
/// `google_access_context_manager_service_perimeters` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class AccessContextManagerServicePerimetersIngressPolicies {
  const AccessContextManagerServicePerimetersIngressPolicies({
    this.title,
    this.ingressFrom,
    this.ingressTo,
  });

  final TfArg<String>? title;

  final AccessContextManagerServicePerimetersIngressFrom? ingressFrom;

  final AccessContextManagerServicePerimetersIngressTo? ingressTo;

  @internal
  Map<String, Object?> encode() => {
    'title': ?title?.toTfJson(),
    'ingress_from': ?ingressFrom?.encode(),
    'ingress_to': ?ingressTo?.encode(),
  };
}

/// Typed helper for the `service_perimeters.spec.ingress_policies.ingress_from` block of
/// `google_access_context_manager_service_perimeters` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class AccessContextManagerServicePerimetersIngressFrom {
  const AccessContextManagerServicePerimetersIngressFrom({
    this.identities,
    this.identityType,
    this.sources,
  });

  final TfArg<List<String>>? identities;

  final AccessContextManagerServicePerimetersIdentityType? identityType;

  final List<AccessContextManagerServicePerimetersSources>? sources;

  @internal
  Map<String, Object?> encode() => {
    'identities': ?identities?.toTfJson(),
    'identity_type': ?identityType?.toTfJson(),
    if (sources != null) 'sources': [for (final e in sources!) e.encode()],
  };
}

/// Typed helper for the `service_perimeters.spec.ingress_policies.ingress_to` block of
/// `google_access_context_manager_service_perimeters` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class AccessContextManagerServicePerimetersIngressTo {
  const AccessContextManagerServicePerimetersIngressTo({
    this.resources,
    this.roles,
    this.operations,
  });

  final TfArg<List<String>>? resources;

  final TfArg<List<String>>? roles;

  final List<AccessContextManagerServicePerimetersOperations>? operations;

  @internal
  Map<String, Object?> encode() => {
    'resources': ?resources?.toTfJson(),
    'roles': ?roles?.toTfJson(),
    if (operations != null)
      'operations': [for (final e in operations!) e.encode()],
  };
}

/// Typed helper for the `service_perimeters.spec.vpc_accessible_services` block of
/// `google_access_context_manager_service_perimeters` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class AccessContextManagerServicePerimetersVpcAccessibleServices {
  const AccessContextManagerServicePerimetersVpcAccessibleServices({
    this.allowedServices,
    this.enableRestriction,
    this.servicePatternsEnforcementScopes,
    this.allowedServicePatterns,
  });

  final TfArg<List<String>>? allowedServices;

  final TfArg<bool>? enableRestriction;

  final List<
    AccessContextManagerServicePerimetersServicePatternsEnforcementScopes
  >?
  servicePatternsEnforcementScopes;

  final List<AccessContextManagerServicePerimetersAllowedServicePatterns>?
  allowedServicePatterns;

  @internal
  Map<String, Object?> encode() => {
    'allowed_services': ?allowedServices?.toTfJson(),
    'enable_restriction': ?enableRestriction?.toTfJson(),
    'service_patterns_enforcement_scopes': ?servicePatternsEnforcementScopes
        ?.toTfJson(),
    if (allowedServicePatterns != null)
      'allowed_service_patterns': [
        for (final e in allowedServicePatterns!) e.encode(),
      ],
  };
}

/// `service_patterns_enforcement_scopes` — derived from the provider schema description.
extension type const AccessContextManagerServicePerimetersServicePatternsEnforcementScopes._(
  TfArg<String> _
)
    implements TfArg<String> {
  AccessContextManagerServicePerimetersServicePatternsEnforcementScopes.variable(
    String name,
  ) : this._(TfArg.variable(name));
  AccessContextManagerServicePerimetersServicePatternsEnforcementScopes.expression(
    String template,
  ) : this._(TfArg.expression(template));
  const AccessContextManagerServicePerimetersServicePatternsEnforcementScopes.arg(
    TfArg<String> arg,
  ) : this._(arg);
  AccessContextManagerServicePerimetersServicePatternsEnforcementScopes.allOf(
    TfArg<List<String>> whole,
  ) : this._(TfArgAll(whole));

  static const googleApisViaPrivatePath =
      AccessContextManagerServicePerimetersServicePatternsEnforcementScopes._(
        TfArgLiteral('GOOGLE_APIS_VIA_PRIVATE_PATH'),
      );

  static const List<
    AccessContextManagerServicePerimetersServicePatternsEnforcementScopes
  >
  values = [googleApisViaPrivatePath];
}

/// Typed helper for the `service_perimeters.spec.vpc_accessible_services.allowed_service_patterns` block of
/// `google_access_context_manager_service_perimeters` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class AccessContextManagerServicePerimetersAllowedServicePatterns {
  const AccessContextManagerServicePerimetersAllowedServicePatterns({
    this.pattern,
    this.service,
    this.modifiers,
  });

  final TfArg<String>? pattern;

  final TfArg<String>? service;

  final List<AccessContextManagerServicePerimetersModifiers>? modifiers;

  @internal
  Map<String, Object?> encode() => {
    'pattern': ?pattern?.toTfJson(),
    'service': ?service?.toTfJson(),
    if (modifiers != null)
      'modifiers': [for (final e in modifiers!) e.encode()],
  };
}

/// Typed helper for the `service_perimeters.spec.vpc_accessible_services.allowed_service_patterns.modifiers` block of
/// `google_access_context_manager_service_perimeters` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class AccessContextManagerServicePerimetersModifiers {
  const AccessContextManagerServicePerimetersModifiers({this.addRequestHeader});

  final AccessContextManagerServicePerimetersAddRequestHeader? addRequestHeader;

  @internal
  Map<String, Object?> encode() => {
    'add_request_header': ?addRequestHeader?.encode(),
  };
}

/// Typed helper for the `service_perimeters.spec.vpc_accessible_services.allowed_service_patterns.modifiers.add_request_header` block of
/// `google_access_context_manager_service_perimeters` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class AccessContextManagerServicePerimetersAddRequestHeader {
  const AccessContextManagerServicePerimetersAddRequestHeader({
    required this.key,
    required this.value,
  });

  final TfArg<String> key;

  final TfArg<String> value;

  @internal
  Map<String, Object?> encode() => {
    'key': key.toTfJson(),
    'value': value.toTfJson(),
  };
}

/// Typed helper for the `service_perimeters.status` block of
/// `google_access_context_manager_service_perimeters` (derived from provider schema).
@immutable
final class AccessContextManagerServicePerimetersStatus {
  const AccessContextManagerServicePerimetersStatus({
    this.accessLevels,
    this.resources,
    this.restrictedServices,
    this.egressPolicies,
    this.ingressPolicies,
    this.vpcAccessibleServices,
  });

  final List<RefTo<GoogleAccessContextManagerAccessLevel>>? accessLevels;

  final TfArg<List<String>>? resources;

  final TfArg<List<String>>? restrictedServices;

  final List<AccessContextManagerServicePerimetersEgressPolicies>?
  egressPolicies;

  final List<AccessContextManagerServicePerimetersIngressPolicies>?
  ingressPolicies;

  final AccessContextManagerServicePerimetersVpcAccessibleServices?
  vpcAccessibleServices;

  @internal
  Map<String, Object?> encode() => {
    'access_levels': ?accessLevels?.encodeAs('name').toTfJson(),
    'resources': ?resources?.toTfJson(),
    'restricted_services': ?restrictedServices?.toTfJson(),
    if (egressPolicies != null)
      'egress_policies': [for (final e in egressPolicies!) e.encode()],
    if (ingressPolicies != null)
      'ingress_policies': [for (final e in ingressPolicies!) e.encode()],
    'vpc_accessible_services': ?vpcAccessibleServices?.encode(),
  };
}

/// Factory wrapper for `google_access_context_manager_service_perimeters`.
///
/// Replace all existing Service Perimeters in an Access Policy with the Service
/// Perimeters provided. This is done atomically. This is a bulk edit of all
/// Service Perimeters and may override existing Service Perimeters created by
/// `google_access_context_manager_service_perimeter`, thus causing a permadiff
/// if used alongside `google_access_context_manager_service_perimeter` on the
/// same parent.
///
/// ACM service perimeters (bulk replace) — leftover factory on the
/// apply-excluded path (synth + `terraform validate` only).
///
/// Needs an organization / folder / external artifact that
/// standalone terradart-validate cannot supply. Do not apply.
final class GoogleAccessContextManagerServicePerimeters extends Resource {
  GoogleAccessContextManagerServicePerimeters(
    super.localName, {
    TfArg<String>? deletionPolicy,
    required TfArg<String> parent,
    List<AccessContextManagerServicePerimeters>? servicePerimeters,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'deletion_policy': ?deletionPolicy,
           'parent': parent,
           if (servicePerimeters != null)
             'service_perimeters': TfArg.literal([
               for (final e in servicePerimeters) e.encode(),
             ]),
         },
       );

  static const String tfType =
      'google_access_context_manager_service_perimeters';

  @override
  Set<String> get sensitiveFields =>
      _googleAccessContextManagerServicePerimetersSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleAccessContextManagerServicePerimeters>`.
  RefTo<GoogleAccessContextManagerServicePerimeters> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `deletion_policy` attribute.
  TfRef<String> get deletionPolicy =>
      TfRef.attribute<String>(this, 'deletion_policy');

  /// Reference to `parent` attribute.
  TfRef<String> get parent => TfRef.attribute<String>(this, 'parent');
}
