// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../datazone/aws_datazone_domain.dart' show AwsDatazoneDomain;
import '../datazone/aws_datazone_project.dart' show AwsDatazoneProject;

/// Sensitive field paths for `aws_datazone_policy_grant`.
const Set<String> _awsDatazonePolicyGrantSensitive = <String>{};

/// Datazone Policy Grant Entity enum for `entity_type`.
extension type const DatazonePolicyGrantEntityType._(TfArg<String> _)
    implements TfArg<String> {
  DatazonePolicyGrantEntityType.variable(String name)
    : this._(TfArg.variable(name));
  DatazonePolicyGrantEntityType.expression(String template)
    : this._(TfArg.expression(template));
  const DatazonePolicyGrantEntityType.arg(TfArg<String> arg) : this._(arg);

  static const domainUnit = DatazonePolicyGrantEntityType._(
    TfArgLiteral('DOMAIN_UNIT'),
  );
  static const environmentBlueprintConfiguration =
      DatazonePolicyGrantEntityType._(
        TfArgLiteral('ENVIRONMENT_BLUEPRINT_CONFIGURATION'),
      );
  static const environmentProfile = DatazonePolicyGrantEntityType._(
    TfArgLiteral('ENVIRONMENT_PROFILE'),
  );
  static const assetType = DatazonePolicyGrantEntityType._(
    TfArgLiteral('ASSET_TYPE'),
  );

  static const List<DatazonePolicyGrantEntityType> values = [
    domainUnit,
    environmentBlueprintConfiguration,
    environmentProfile,
    assetType,
  ];
}

/// Datazone Policy Grant Policy enum for `policy_type`.
extension type const DatazonePolicyGrantPolicyType._(TfArg<String> _)
    implements TfArg<String> {
  DatazonePolicyGrantPolicyType.variable(String name)
    : this._(TfArg.variable(name));
  DatazonePolicyGrantPolicyType.expression(String template)
    : this._(TfArg.expression(template));
  const DatazonePolicyGrantPolicyType.arg(TfArg<String> arg) : this._(arg);

  static const createDomainUnit = DatazonePolicyGrantPolicyType._(
    TfArgLiteral('CREATE_DOMAIN_UNIT'),
  );
  static const overrideDomainUnitOwners = DatazonePolicyGrantPolicyType._(
    TfArgLiteral('OVERRIDE_DOMAIN_UNIT_OWNERS'),
  );
  static const addToProjectMemberPool = DatazonePolicyGrantPolicyType._(
    TfArgLiteral('ADD_TO_PROJECT_MEMBER_POOL'),
  );
  static const overrideProjectOwners = DatazonePolicyGrantPolicyType._(
    TfArgLiteral('OVERRIDE_PROJECT_OWNERS'),
  );
  static const createGlossary = DatazonePolicyGrantPolicyType._(
    TfArgLiteral('CREATE_GLOSSARY'),
  );
  static const createFormType = DatazonePolicyGrantPolicyType._(
    TfArgLiteral('CREATE_FORM_TYPE'),
  );
  static const createAssetType = DatazonePolicyGrantPolicyType._(
    TfArgLiteral('CREATE_ASSET_TYPE'),
  );
  static const createProject = DatazonePolicyGrantPolicyType._(
    TfArgLiteral('CREATE_PROJECT'),
  );
  static const createEnvironmentProfile = DatazonePolicyGrantPolicyType._(
    TfArgLiteral('CREATE_ENVIRONMENT_PROFILE'),
  );
  static const delegateCreateEnvironmentProfile =
      DatazonePolicyGrantPolicyType._(
        TfArgLiteral('DELEGATE_CREATE_ENVIRONMENT_PROFILE'),
      );
  static const createEnvironment = DatazonePolicyGrantPolicyType._(
    TfArgLiteral('CREATE_ENVIRONMENT'),
  );
  static const createEnvironmentFromBlueprint = DatazonePolicyGrantPolicyType._(
    TfArgLiteral('CREATE_ENVIRONMENT_FROM_BLUEPRINT'),
  );
  static const createProjectFromProjectProfile =
      DatazonePolicyGrantPolicyType._(
        TfArgLiteral('CREATE_PROJECT_FROM_PROJECT_PROFILE'),
      );
  static const useAssetType = DatazonePolicyGrantPolicyType._(
    TfArgLiteral('USE_ASSET_TYPE'),
  );

  static const List<DatazonePolicyGrantPolicyType> values = [
    createDomainUnit,
    overrideDomainUnitOwners,
    addToProjectMemberPool,
    overrideProjectOwners,
    createGlossary,
    createFormType,
    createAssetType,
    createProject,
    createEnvironmentProfile,
    delegateCreateEnvironmentProfile,
    createEnvironment,
    createEnvironmentFromBlueprint,
    createProjectFromProjectProfile,
    useAssetType,
  ];
}

/// Exactly one of `add_to_project_member_pool`, `create_asset_type`, `create_domain_unit`, `create_environment`, `create_environment_from_blueprint`, `create_environment_profile`, `create_form_type`, `create_glossary`, `create_project`, `create_project_from_project_profile`, `delegate_create_environment_profile`, `override_domain_unit_owners`, `override_project_owners`, `use_asset_type` on the `detail` block of `aws_datazone_policy_grant`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.addToProjectMemberPool(...)`.
sealed class DatazonePolicyGrantDetail {
  const DatazonePolicyGrantDetail();

  /// Sets `add_to_project_member_pool`.
  const factory DatazonePolicyGrantDetail.addToProjectMemberPool(
    List<DatazonePolicyGrantAddToProjectMemberPool> addToProjectMemberPool,
  ) = DatazonePolicyGrantDetailAddToProjectMemberPool;

  /// Sets `create_asset_type`.
  const factory DatazonePolicyGrantDetail.createAssetType(
    List<DatazonePolicyGrantCreateAssetType> createAssetType,
  ) = DatazonePolicyGrantDetailCreateAssetType;

  /// Sets `create_domain_unit`.
  const factory DatazonePolicyGrantDetail.createDomainUnit(
    List<DatazonePolicyGrantCreateDomainUnit> createDomainUnit,
  ) = DatazonePolicyGrantDetailCreateDomainUnit;

  /// Sets `create_environment`.
  const factory DatazonePolicyGrantDetail.createEnvironment(
    List<DatazonePolicyGrantCreateEnvironment> createEnvironment,
  ) = DatazonePolicyGrantDetailCreateEnvironment;

  /// Sets `create_environment_from_blueprint`.
  const factory DatazonePolicyGrantDetail.createEnvironmentFromBlueprint(
    List<DatazonePolicyGrantCreateEnvironmentFromBlueprint>
    createEnvironmentFromBlueprint,
  ) = DatazonePolicyGrantDetailCreateEnvironmentFromBlueprint;

  /// Sets `create_environment_profile`.
  const factory DatazonePolicyGrantDetail.createEnvironmentProfile(
    List<DatazonePolicyGrantCreateEnvironmentProfile> createEnvironmentProfile,
  ) = DatazonePolicyGrantDetailCreateEnvironmentProfile;

  /// Sets `create_form_type`.
  const factory DatazonePolicyGrantDetail.createFormType(
    List<DatazonePolicyGrantCreateFormType> createFormType,
  ) = DatazonePolicyGrantDetailCreateFormType;

  /// Sets `create_glossary`.
  const factory DatazonePolicyGrantDetail.createGlossary(
    List<DatazonePolicyGrantCreateGlossary> createGlossary,
  ) = DatazonePolicyGrantDetailCreateGlossary;

  /// Sets `create_project`.
  const factory DatazonePolicyGrantDetail.createProject(
    List<DatazonePolicyGrantCreateProject> createProject,
  ) = DatazonePolicyGrantDetailCreateProject;

  /// Sets `create_project_from_project_profile`.
  const factory DatazonePolicyGrantDetail.createProjectFromProjectProfile(
    List<DatazonePolicyGrantCreateProjectFromProjectProfile>
    createProjectFromProjectProfile,
  ) = DatazonePolicyGrantDetailCreateProjectFromProjectProfile;

  /// Sets `delegate_create_environment_profile`.
  const factory DatazonePolicyGrantDetail.delegateCreateEnvironmentProfile(
    List<DatazonePolicyGrantDelegateCreateEnvironmentProfile>
    delegateCreateEnvironmentProfile,
  ) = DatazonePolicyGrantDetailDelegateCreateEnvironmentProfile;

  /// Sets `override_domain_unit_owners`.
  const factory DatazonePolicyGrantDetail.overrideDomainUnitOwners(
    List<DatazonePolicyGrantOverrideDomainUnitOwners> overrideDomainUnitOwners,
  ) = DatazonePolicyGrantDetailOverrideDomainUnitOwners;

  /// Sets `override_project_owners`.
  const factory DatazonePolicyGrantDetail.overrideProjectOwners(
    List<DatazonePolicyGrantOverrideProjectOwners> overrideProjectOwners,
  ) = DatazonePolicyGrantDetailOverrideProjectOwners;

  /// Sets `use_asset_type`.
  const factory DatazonePolicyGrantDetail.useAssetType(
    List<DatazonePolicyGrantUseAssetType> useAssetType,
  ) = DatazonePolicyGrantDetailUseAssetType;

  /// The Terraform argument this choice sets.
  @internal
  String get blockKey;

  @internal
  Map<String, Object?> encode();
}

/// The [DatazonePolicyGrantDetail.addToProjectMemberPool] choice: sets `add_to_project_member_pool`.
final class DatazonePolicyGrantDetailAddToProjectMemberPool
    extends DatazonePolicyGrantDetail {
  const DatazonePolicyGrantDetailAddToProjectMemberPool(
    this.addToProjectMemberPool,
  );

  final List<DatazonePolicyGrantAddToProjectMemberPool> addToProjectMemberPool;

  @internal
  @override
  String get blockKey => 'add_to_project_member_pool';

  @internal
  @override
  Map<String, Object?> encode() => {
    'add_to_project_member_pool': [
      for (final e in addToProjectMemberPool) e.encode(),
    ],
  };
}

/// The [DatazonePolicyGrantDetail.createAssetType] choice: sets `create_asset_type`.
final class DatazonePolicyGrantDetailCreateAssetType
    extends DatazonePolicyGrantDetail {
  const DatazonePolicyGrantDetailCreateAssetType(this.createAssetType);

  final List<DatazonePolicyGrantCreateAssetType> createAssetType;

  @internal
  @override
  String get blockKey => 'create_asset_type';

  @internal
  @override
  Map<String, Object?> encode() => {
    'create_asset_type': [for (final e in createAssetType) e.encode()],
  };
}

/// The [DatazonePolicyGrantDetail.createDomainUnit] choice: sets `create_domain_unit`.
final class DatazonePolicyGrantDetailCreateDomainUnit
    extends DatazonePolicyGrantDetail {
  const DatazonePolicyGrantDetailCreateDomainUnit(this.createDomainUnit);

  final List<DatazonePolicyGrantCreateDomainUnit> createDomainUnit;

  @internal
  @override
  String get blockKey => 'create_domain_unit';

  @internal
  @override
  Map<String, Object?> encode() => {
    'create_domain_unit': [for (final e in createDomainUnit) e.encode()],
  };
}

/// The [DatazonePolicyGrantDetail.createEnvironment] choice: sets `create_environment`.
final class DatazonePolicyGrantDetailCreateEnvironment
    extends DatazonePolicyGrantDetail {
  const DatazonePolicyGrantDetailCreateEnvironment(this.createEnvironment);

  final List<DatazonePolicyGrantCreateEnvironment> createEnvironment;

  @internal
  @override
  String get blockKey => 'create_environment';

  @internal
  @override
  Map<String, Object?> encode() => {
    'create_environment': [for (final e in createEnvironment) e.encode()],
  };
}

/// The [DatazonePolicyGrantDetail.createEnvironmentFromBlueprint] choice: sets `create_environment_from_blueprint`.
final class DatazonePolicyGrantDetailCreateEnvironmentFromBlueprint
    extends DatazonePolicyGrantDetail {
  const DatazonePolicyGrantDetailCreateEnvironmentFromBlueprint(
    this.createEnvironmentFromBlueprint,
  );

  final List<DatazonePolicyGrantCreateEnvironmentFromBlueprint>
  createEnvironmentFromBlueprint;

  @internal
  @override
  String get blockKey => 'create_environment_from_blueprint';

  @internal
  @override
  Map<String, Object?> encode() => {
    'create_environment_from_blueprint': [
      for (final e in createEnvironmentFromBlueprint) e.encode(),
    ],
  };
}

/// The [DatazonePolicyGrantDetail.createEnvironmentProfile] choice: sets `create_environment_profile`.
final class DatazonePolicyGrantDetailCreateEnvironmentProfile
    extends DatazonePolicyGrantDetail {
  const DatazonePolicyGrantDetailCreateEnvironmentProfile(
    this.createEnvironmentProfile,
  );

  final List<DatazonePolicyGrantCreateEnvironmentProfile>
  createEnvironmentProfile;

  @internal
  @override
  String get blockKey => 'create_environment_profile';

  @internal
  @override
  Map<String, Object?> encode() => {
    'create_environment_profile': [
      for (final e in createEnvironmentProfile) e.encode(),
    ],
  };
}

/// The [DatazonePolicyGrantDetail.createFormType] choice: sets `create_form_type`.
final class DatazonePolicyGrantDetailCreateFormType
    extends DatazonePolicyGrantDetail {
  const DatazonePolicyGrantDetailCreateFormType(this.createFormType);

  final List<DatazonePolicyGrantCreateFormType> createFormType;

  @internal
  @override
  String get blockKey => 'create_form_type';

  @internal
  @override
  Map<String, Object?> encode() => {
    'create_form_type': [for (final e in createFormType) e.encode()],
  };
}

/// The [DatazonePolicyGrantDetail.createGlossary] choice: sets `create_glossary`.
final class DatazonePolicyGrantDetailCreateGlossary
    extends DatazonePolicyGrantDetail {
  const DatazonePolicyGrantDetailCreateGlossary(this.createGlossary);

  final List<DatazonePolicyGrantCreateGlossary> createGlossary;

  @internal
  @override
  String get blockKey => 'create_glossary';

  @internal
  @override
  Map<String, Object?> encode() => {
    'create_glossary': [for (final e in createGlossary) e.encode()],
  };
}

/// The [DatazonePolicyGrantDetail.createProject] choice: sets `create_project`.
final class DatazonePolicyGrantDetailCreateProject
    extends DatazonePolicyGrantDetail {
  const DatazonePolicyGrantDetailCreateProject(this.createProject);

  final List<DatazonePolicyGrantCreateProject> createProject;

  @internal
  @override
  String get blockKey => 'create_project';

  @internal
  @override
  Map<String, Object?> encode() => {
    'create_project': [for (final e in createProject) e.encode()],
  };
}

/// The [DatazonePolicyGrantDetail.createProjectFromProjectProfile] choice: sets `create_project_from_project_profile`.
final class DatazonePolicyGrantDetailCreateProjectFromProjectProfile
    extends DatazonePolicyGrantDetail {
  const DatazonePolicyGrantDetailCreateProjectFromProjectProfile(
    this.createProjectFromProjectProfile,
  );

  final List<DatazonePolicyGrantCreateProjectFromProjectProfile>
  createProjectFromProjectProfile;

  @internal
  @override
  String get blockKey => 'create_project_from_project_profile';

  @internal
  @override
  Map<String, Object?> encode() => {
    'create_project_from_project_profile': [
      for (final e in createProjectFromProjectProfile) e.encode(),
    ],
  };
}

/// The [DatazonePolicyGrantDetail.delegateCreateEnvironmentProfile] choice: sets `delegate_create_environment_profile`.
final class DatazonePolicyGrantDetailDelegateCreateEnvironmentProfile
    extends DatazonePolicyGrantDetail {
  const DatazonePolicyGrantDetailDelegateCreateEnvironmentProfile(
    this.delegateCreateEnvironmentProfile,
  );

  final List<DatazonePolicyGrantDelegateCreateEnvironmentProfile>
  delegateCreateEnvironmentProfile;

  @internal
  @override
  String get blockKey => 'delegate_create_environment_profile';

  @internal
  @override
  Map<String, Object?> encode() => {
    'delegate_create_environment_profile': [
      for (final e in delegateCreateEnvironmentProfile) e.encode(),
    ],
  };
}

/// The [DatazonePolicyGrantDetail.overrideDomainUnitOwners] choice: sets `override_domain_unit_owners`.
final class DatazonePolicyGrantDetailOverrideDomainUnitOwners
    extends DatazonePolicyGrantDetail {
  const DatazonePolicyGrantDetailOverrideDomainUnitOwners(
    this.overrideDomainUnitOwners,
  );

  final List<DatazonePolicyGrantOverrideDomainUnitOwners>
  overrideDomainUnitOwners;

  @internal
  @override
  String get blockKey => 'override_domain_unit_owners';

  @internal
  @override
  Map<String, Object?> encode() => {
    'override_domain_unit_owners': [
      for (final e in overrideDomainUnitOwners) e.encode(),
    ],
  };
}

/// The [DatazonePolicyGrantDetail.overrideProjectOwners] choice: sets `override_project_owners`.
final class DatazonePolicyGrantDetailOverrideProjectOwners
    extends DatazonePolicyGrantDetail {
  const DatazonePolicyGrantDetailOverrideProjectOwners(
    this.overrideProjectOwners,
  );

  final List<DatazonePolicyGrantOverrideProjectOwners> overrideProjectOwners;

  @internal
  @override
  String get blockKey => 'override_project_owners';

  @internal
  @override
  Map<String, Object?> encode() => {
    'override_project_owners': [
      for (final e in overrideProjectOwners) e.encode(),
    ],
  };
}

/// The [DatazonePolicyGrantDetail.useAssetType] choice: sets `use_asset_type`.
final class DatazonePolicyGrantDetailUseAssetType
    extends DatazonePolicyGrantDetail {
  const DatazonePolicyGrantDetailUseAssetType(this.useAssetType);

  final List<DatazonePolicyGrantUseAssetType> useAssetType;

  @internal
  @override
  String get blockKey => 'use_asset_type';

  @internal
  @override
  Map<String, Object?> encode() => {
    'use_asset_type': [for (final e in useAssetType) e.encode()],
  };
}

/// Typed helper for the `detail.add_to_project_member_pool` block of
/// `aws_datazone_policy_grant` (derived from provider schema).
@immutable
final class DatazonePolicyGrantAddToProjectMemberPool {
  const DatazonePolicyGrantAddToProjectMemberPool({
    this.includeChildDomainUnits,
  });

  final TfArg<bool>? includeChildDomainUnits;

  @internal
  Map<String, Object?> encode() => {
    'include_child_domain_units': ?includeChildDomainUnits?.toTfJson(),
  };
}

/// Typed helper for the `detail.create_asset_type` block of
/// `aws_datazone_policy_grant` (derived from provider schema).
@immutable
final class DatazonePolicyGrantCreateAssetType {
  const DatazonePolicyGrantCreateAssetType({this.includeChildDomainUnits});

  final TfArg<bool>? includeChildDomainUnits;

  @internal
  Map<String, Object?> encode() => {
    'include_child_domain_units': ?includeChildDomainUnits?.toTfJson(),
  };
}

/// Typed helper for the `detail.create_domain_unit` block of
/// `aws_datazone_policy_grant` (derived from provider schema).
@immutable
final class DatazonePolicyGrantCreateDomainUnit {
  const DatazonePolicyGrantCreateDomainUnit({this.includeChildDomainUnits});

  final TfArg<bool>? includeChildDomainUnits;

  @internal
  Map<String, Object?> encode() => {
    'include_child_domain_units': ?includeChildDomainUnits?.toTfJson(),
  };
}

/// Typed helper for the `detail.create_environment` block of
/// `aws_datazone_policy_grant` (derived from provider schema).
@immutable
final class DatazonePolicyGrantCreateEnvironment {
  const DatazonePolicyGrantCreateEnvironment();

  @internal
  Map<String, Object?> encode() => {};
}

/// Typed helper for the `detail.create_environment_from_blueprint` block of
/// `aws_datazone_policy_grant` (derived from provider schema).
@immutable
final class DatazonePolicyGrantCreateEnvironmentFromBlueprint {
  const DatazonePolicyGrantCreateEnvironmentFromBlueprint();

  @internal
  Map<String, Object?> encode() => {};
}

/// Typed helper for the `detail.create_environment_profile` block of
/// `aws_datazone_policy_grant` (derived from provider schema).
@immutable
final class DatazonePolicyGrantCreateEnvironmentProfile {
  const DatazonePolicyGrantCreateEnvironmentProfile({this.domainUnitId});

  final TfArg<String>? domainUnitId;

  @internal
  Map<String, Object?> encode() => {
    'domain_unit_id': ?domainUnitId?.toTfJson(),
  };
}

/// Typed helper for the `detail.create_form_type` block of
/// `aws_datazone_policy_grant` (derived from provider schema).
@immutable
final class DatazonePolicyGrantCreateFormType {
  const DatazonePolicyGrantCreateFormType({this.includeChildDomainUnits});

  final TfArg<bool>? includeChildDomainUnits;

  @internal
  Map<String, Object?> encode() => {
    'include_child_domain_units': ?includeChildDomainUnits?.toTfJson(),
  };
}

/// Typed helper for the `detail.create_glossary` block of
/// `aws_datazone_policy_grant` (derived from provider schema).
@immutable
final class DatazonePolicyGrantCreateGlossary {
  const DatazonePolicyGrantCreateGlossary({this.includeChildDomainUnits});

  final TfArg<bool>? includeChildDomainUnits;

  @internal
  Map<String, Object?> encode() => {
    'include_child_domain_units': ?includeChildDomainUnits?.toTfJson(),
  };
}

/// Typed helper for the `detail.create_project` block of
/// `aws_datazone_policy_grant` (derived from provider schema).
@immutable
final class DatazonePolicyGrantCreateProject {
  const DatazonePolicyGrantCreateProject({this.includeChildDomainUnits});

  final TfArg<bool>? includeChildDomainUnits;

  @internal
  Map<String, Object?> encode() => {
    'include_child_domain_units': ?includeChildDomainUnits?.toTfJson(),
  };
}

/// Typed helper for the `detail.create_project_from_project_profile` block of
/// `aws_datazone_policy_grant` (derived from provider schema).
@immutable
final class DatazonePolicyGrantCreateProjectFromProjectProfile {
  const DatazonePolicyGrantCreateProjectFromProjectProfile({
    this.includeChildDomainUnits,
    this.projectProfiles,
  });

  final TfArg<bool>? includeChildDomainUnits;

  final TfArg<List<String>>? projectProfiles;

  @internal
  Map<String, Object?> encode() => {
    'include_child_domain_units': ?includeChildDomainUnits?.toTfJson(),
    'project_profiles': ?projectProfiles?.toTfJson(),
  };
}

/// Typed helper for the `detail.delegate_create_environment_profile` block of
/// `aws_datazone_policy_grant` (derived from provider schema).
@immutable
final class DatazonePolicyGrantDelegateCreateEnvironmentProfile {
  const DatazonePolicyGrantDelegateCreateEnvironmentProfile();

  @internal
  Map<String, Object?> encode() => {};
}

/// Typed helper for the `detail.override_domain_unit_owners` block of
/// `aws_datazone_policy_grant` (derived from provider schema).
@immutable
final class DatazonePolicyGrantOverrideDomainUnitOwners {
  const DatazonePolicyGrantOverrideDomainUnitOwners({
    this.includeChildDomainUnits,
  });

  final TfArg<bool>? includeChildDomainUnits;

  @internal
  Map<String, Object?> encode() => {
    'include_child_domain_units': ?includeChildDomainUnits?.toTfJson(),
  };
}

/// Typed helper for the `detail.override_project_owners` block of
/// `aws_datazone_policy_grant` (derived from provider schema).
@immutable
final class DatazonePolicyGrantOverrideProjectOwners {
  const DatazonePolicyGrantOverrideProjectOwners({
    this.includeChildDomainUnits,
  });

  final TfArg<bool>? includeChildDomainUnits;

  @internal
  Map<String, Object?> encode() => {
    'include_child_domain_units': ?includeChildDomainUnits?.toTfJson(),
  };
}

/// Typed helper for the `detail.use_asset_type` block of
/// `aws_datazone_policy_grant` (derived from provider schema).
@immutable
final class DatazonePolicyGrantUseAssetType {
  const DatazonePolicyGrantUseAssetType({this.domainUnitId});

  final TfArg<String>? domainUnitId;

  @internal
  Map<String, Object?> encode() => {
    'domain_unit_id': ?domainUnitId?.toTfJson(),
  };
}

/// Exactly one of `domain_unit`, `group`, `project`, `user` on the `principal` block of `aws_datazone_policy_grant`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.domainUnit(...)`.
sealed class DatazonePolicyGrantPrincipal {
  const DatazonePolicyGrantPrincipal();

  /// Sets `domain_unit`.
  const factory DatazonePolicyGrantPrincipal.domainUnit(
    List<DatazonePolicyGrantDomainUnit> domainUnit,
  ) = DatazonePolicyGrantPrincipalDomainUnit;

  /// Sets `group`.
  const factory DatazonePolicyGrantPrincipal.group(
    List<DatazonePolicyGrantGroup> group,
  ) = DatazonePolicyGrantPrincipalGroup;

  /// Sets `project`.
  const factory DatazonePolicyGrantPrincipal.project(
    List<DatazonePolicyGrantProject> project,
  ) = DatazonePolicyGrantPrincipalProject;

  /// Sets `user`.
  const factory DatazonePolicyGrantPrincipal.user(
    List<DatazonePolicyGrantUser> user,
  ) = DatazonePolicyGrantPrincipalUser;

  /// The Terraform argument this choice sets.
  @internal
  String get blockKey;

  @internal
  Map<String, Object?> encode();
}

/// The [DatazonePolicyGrantPrincipal.domainUnit] choice: sets `domain_unit`.
final class DatazonePolicyGrantPrincipalDomainUnit
    extends DatazonePolicyGrantPrincipal {
  const DatazonePolicyGrantPrincipalDomainUnit(this.domainUnit);

  final List<DatazonePolicyGrantDomainUnit> domainUnit;

  @internal
  @override
  String get blockKey => 'domain_unit';

  @internal
  @override
  Map<String, Object?> encode() => {
    'domain_unit': [for (final e in domainUnit) e.encode()],
  };
}

/// The [DatazonePolicyGrantPrincipal.group] choice: sets `group`.
final class DatazonePolicyGrantPrincipalGroup
    extends DatazonePolicyGrantPrincipal {
  const DatazonePolicyGrantPrincipalGroup(this.group);

  final List<DatazonePolicyGrantGroup> group;

  @internal
  @override
  String get blockKey => 'group';

  @internal
  @override
  Map<String, Object?> encode() => {
    'group': [for (final e in group) e.encode()],
  };
}

/// The [DatazonePolicyGrantPrincipal.project] choice: sets `project`.
final class DatazonePolicyGrantPrincipalProject
    extends DatazonePolicyGrantPrincipal {
  const DatazonePolicyGrantPrincipalProject(this.project);

  final List<DatazonePolicyGrantProject> project;

  @internal
  @override
  String get blockKey => 'project';

  @internal
  @override
  Map<String, Object?> encode() => {
    'project': [for (final e in project) e.encode()],
  };
}

/// The [DatazonePolicyGrantPrincipal.user] choice: sets `user`.
final class DatazonePolicyGrantPrincipalUser
    extends DatazonePolicyGrantPrincipal {
  const DatazonePolicyGrantPrincipalUser(this.user);

  final List<DatazonePolicyGrantUser> user;

  @internal
  @override
  String get blockKey => 'user';

  @internal
  @override
  Map<String, Object?> encode() => {
    'user': [for (final e in user) e.encode()],
  };
}

/// Typed helper for the `principal.domain_unit` block of
/// `aws_datazone_policy_grant` (derived from provider schema).
@immutable
final class DatazonePolicyGrantDomainUnit {
  const DatazonePolicyGrantDomainUnit({
    required this.domainUnitDesignation,
    this.domainUnitIdentifier,
    this.allDomainUnitsGrantFilter,
  });

  final DatazonePolicyGrantDomainUnitDesignation domainUnitDesignation;

  final TfArg<String>? domainUnitIdentifier;

  final List<DatazonePolicyGrantAllDomainUnitsGrantFilter>?
  allDomainUnitsGrantFilter;

  @internal
  Map<String, Object?> encode() => {
    'domain_unit_designation': domainUnitDesignation.toTfJson(),
    'domain_unit_identifier': ?domainUnitIdentifier?.toTfJson(),
    if (allDomainUnitsGrantFilter != null)
      'all_domain_units_grant_filter': [
        for (final e in allDomainUnitsGrantFilter!) e.encode(),
      ],
  };
}

/// `domain_unit_designation` — derived from the provider schema description.
extension type const DatazonePolicyGrantDomainUnitDesignation._(TfArg<String> _)
    implements TfArg<String> {
  DatazonePolicyGrantDomainUnitDesignation.variable(String name)
    : this._(TfArg.variable(name));
  DatazonePolicyGrantDomainUnitDesignation.expression(String template)
    : this._(TfArg.expression(template));
  const DatazonePolicyGrantDomainUnitDesignation.arg(TfArg<String> arg)
    : this._(arg);

  static const owner = DatazonePolicyGrantDomainUnitDesignation._(
    TfArgLiteral('OWNER'),
  );

  static const List<DatazonePolicyGrantDomainUnitDesignation> values = [owner];
}

/// Typed helper for the `principal.domain_unit.all_domain_units_grant_filter` block of
/// `aws_datazone_policy_grant` (derived from provider schema).
@immutable
final class DatazonePolicyGrantAllDomainUnitsGrantFilter {
  const DatazonePolicyGrantAllDomainUnitsGrantFilter();

  @internal
  Map<String, Object?> encode() => {};
}

/// Typed helper for the `principal.group` block of
/// `aws_datazone_policy_grant` (derived from provider schema).
@immutable
final class DatazonePolicyGrantGroup {
  const DatazonePolicyGrantGroup({required this.groupIdentifier});

  final TfArg<String> groupIdentifier;

  @internal
  Map<String, Object?> encode() => {
    'group_identifier': groupIdentifier.toTfJson(),
  };
}

/// Typed helper for the `principal.project` block of
/// `aws_datazone_policy_grant` (derived from provider schema).
@immutable
final class DatazonePolicyGrantProject {
  const DatazonePolicyGrantProject({
    required this.projectDesignation,
    this.projectIdentifier,
    this.domainUnitFilter,
  });

  final DatazonePolicyGrantProjectDesignation projectDesignation;

  final RefTo<AwsDatazoneProject>? projectIdentifier;

  final List<DatazonePolicyGrantDomainUnitFilter>? domainUnitFilter;

  @internal
  Map<String, Object?> encode() => {
    'project_designation': projectDesignation.toTfJson(),
    'project_identifier': ?projectIdentifier?.encodeAs('id').toTfJson(),
    if (domainUnitFilter != null)
      'domain_unit_filter': [for (final e in domainUnitFilter!) e.encode()],
  };
}

/// `project_designation` — derived from the provider schema description.
extension type const DatazonePolicyGrantProjectDesignation._(TfArg<String> _)
    implements TfArg<String> {
  DatazonePolicyGrantProjectDesignation.variable(String name)
    : this._(TfArg.variable(name));
  DatazonePolicyGrantProjectDesignation.expression(String template)
    : this._(TfArg.expression(template));
  const DatazonePolicyGrantProjectDesignation.arg(TfArg<String> arg)
    : this._(arg);

  static const owner = DatazonePolicyGrantProjectDesignation._(
    TfArgLiteral('OWNER'),
  );
  static const contributor = DatazonePolicyGrantProjectDesignation._(
    TfArgLiteral('CONTRIBUTOR'),
  );
  static const projectCatalogSteward = DatazonePolicyGrantProjectDesignation._(
    TfArgLiteral('PROJECT_CATALOG_STEWARD'),
  );
  static const userCreatedDesignation = DatazonePolicyGrantProjectDesignation._(
    TfArgLiteral('USER_CREATED_DESIGNATION'),
  );

  static const List<DatazonePolicyGrantProjectDesignation> values = [
    owner,
    contributor,
    projectCatalogSteward,
    userCreatedDesignation,
  ];
}

/// Typed helper for the `principal.project.domain_unit_filter` block of
/// `aws_datazone_policy_grant` (derived from provider schema).
@immutable
final class DatazonePolicyGrantDomainUnitFilter {
  const DatazonePolicyGrantDomainUnitFilter({
    required this.domainUnit,
    this.includeChildDomainUnits,
  });

  final TfArg<String> domainUnit;

  final TfArg<bool>? includeChildDomainUnits;

  @internal
  Map<String, Object?> encode() => {
    'domain_unit': domainUnit.toTfJson(),
    'include_child_domain_units': ?includeChildDomainUnits?.toTfJson(),
  };
}

/// Typed helper for the `principal.user` block of
/// `aws_datazone_policy_grant` (derived from provider schema).
@immutable
final class DatazonePolicyGrantUser {
  const DatazonePolicyGrantUser({
    this.userIdentifier,
    this.allUsersGrantFilter,
  });

  final TfArg<String>? userIdentifier;

  final List<DatazonePolicyGrantAllUsersGrantFilter>? allUsersGrantFilter;

  @internal
  Map<String, Object?> encode() => {
    'user_identifier': ?userIdentifier?.toTfJson(),
    if (allUsersGrantFilter != null)
      'all_users_grant_filter': [
        for (final e in allUsersGrantFilter!) e.encode(),
      ],
  };
}

/// Typed helper for the `principal.user.all_users_grant_filter` block of
/// `aws_datazone_policy_grant` (derived from provider schema).
@immutable
final class DatazonePolicyGrantAllUsersGrantFilter {
  const DatazonePolicyGrantAllUsersGrantFilter();

  @internal
  Map<String, Object?> encode() => {};
}

/// Factory wrapper for `aws_datazone_policy_grant`.
final class AwsDatazonePolicyGrant extends Resource {
  AwsDatazonePolicyGrant(
    super.localName, {
    required RefTo<AwsDatazoneDomain> domainIdentifier,
    required TfArg<String> entityIdentifier,
    required DatazonePolicyGrantEntityType entityType,
    required DatazonePolicyGrantPolicyType policyType,
    TfArg<String>? region,
    List<DatazonePolicyGrantDetail>? detail,
    List<DatazonePolicyGrantPrincipal>? principal,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'domain_identifier': domainIdentifier.encodeAs('id'),
           'entity_identifier': entityIdentifier,
           'entity_type': entityType,
           'policy_type': policyType,
           'region': ?region,
           if (detail != null)
             'detail': TfArg.literal([for (final e in detail) e.encode()]),
           if (principal != null)
             'principal': TfArg.literal([
               for (final e in principal) e.encode(),
             ]),
         },
       );

  static const String tfType = 'aws_datazone_policy_grant';

  @override
  Set<String> get sensitiveFields => _awsDatazonePolicyGrantSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsDatazonePolicyGrant>`.
  RefTo<AwsDatazonePolicyGrant> get ref => RefTo.of(this);

  /// Reference to `created_at` attribute.
  TfRef<String> get createdAt => TfRef.attribute<String>(this, 'created_at');

  /// Reference to `created_by` attribute.
  TfRef<String> get createdBy => TfRef.attribute<String>(this, 'created_by');

  /// Reference to `grant_id` attribute.
  TfRef<String> get grantId => TfRef.attribute<String>(this, 'grant_id');

  /// Reference to `domain_identifier` attribute.
  TfRef<String> get domainIdentifier =>
      TfRef.attribute<String>(this, 'domain_identifier');

  /// Reference to `entity_identifier` attribute.
  TfRef<String> get entityIdentifier =>
      TfRef.attribute<String>(this, 'entity_identifier');

  /// Reference to `entity_type` attribute.
  TfRef<String> get entityType => TfRef.attribute<String>(this, 'entity_type');

  /// Reference to `policy_type` attribute.
  TfRef<String> get policyType => TfRef.attribute<String>(this, 'policy_type');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
