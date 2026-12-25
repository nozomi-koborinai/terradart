// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../container/google_container_cluster.dart' show GoogleContainerCluster;
import '../gke_backup/google_gke_backup_backup_plan.dart'
    show GoogleGkeBackupBackupPlan;

/// Sensitive field paths for `google_gke_backup_restore_plan`.
const Set<String> _googleGkeBackupRestorePlanSensitive = <String>{};

/// Typed helper for the `restore_config` block of
/// `google_gke_backup_restore_plan` (derived from provider schema).
@immutable
final class GkeBackupRestorePlanRestoreConfig {
  const GkeBackupRestorePlanRestoreConfig({
    required this.namespaces,
    this.clusterResourceConflictPolicy,
    this.namespacedResourceRestoreMode,
    this.volumeDataRestorePolicy,
    this.clusterResourceRestoreScope,
    this.restoreOrder,
    this.transformationRules,
    this.volumeDataRestorePolicyBindings,
  });

  final GkeBackupRestorePlanNamespaces namespaces;

  final GkeBackupRestorePlanClusterResourceConflictPolicy?
  clusterResourceConflictPolicy;

  final GkeBackupRestorePlanNamespacedResourceRestoreMode?
  namespacedResourceRestoreMode;

  final GkeBackupRestorePlanVolumeDataRestorePolicy? volumeDataRestorePolicy;

  final GkeBackupRestorePlanClusterResourceRestoreScope?
  clusterResourceRestoreScope;

  final GkeBackupRestorePlanRestoreOrder? restoreOrder;

  final List<GkeBackupRestorePlanTransformationRules>? transformationRules;

  final List<GkeBackupRestorePlanVolumeDataRestorePolicyBindings>?
  volumeDataRestorePolicyBindings;

  @internal
  Map<String, Object?> encode() => {
    ...namespaces.encode(),
    'cluster_resource_conflict_policy': ?clusterResourceConflictPolicy
        ?.toTfJson(),
    'namespaced_resource_restore_mode': ?namespacedResourceRestoreMode
        ?.toTfJson(),
    'volume_data_restore_policy': ?volumeDataRestorePolicy?.toTfJson(),
    'cluster_resource_restore_scope': ?clusterResourceRestoreScope?.encode(),
    'restore_order': ?restoreOrder?.encode(),
    if (transformationRules != null)
      'transformation_rules': [
        for (final e in transformationRules!) e.encode(),
      ],
    if (volumeDataRestorePolicyBindings != null)
      'volume_data_restore_policy_bindings': [
        for (final e in volumeDataRestorePolicyBindings!) e.encode(),
      ],
  };
}

/// Exactly one of `all_namespaces`, `excluded_namespaces`, `selected_namespaces`, `selected_applications`, `no_namespaces` on the `restore_config` block of `google_gke_backup_restore_plan`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.allNamespaces(...)`.
sealed class GkeBackupRestorePlanNamespaces {
  const GkeBackupRestorePlanNamespaces();

  /// Sets `all_namespaces`.
  const factory GkeBackupRestorePlanNamespaces.allNamespaces(
    TfArg<bool> allNamespaces,
  ) = GkeBackupRestorePlanAllNamespaces;

  /// Sets `excluded_namespaces`.
  const factory GkeBackupRestorePlanNamespaces.excludedNamespaces(
    GkeBackupRestorePlanExcludedNamespaces excludedNamespaces,
  ) = GkeBackupRestorePlanExcludedNamespacesChoice;

  /// Sets `selected_namespaces`.
  const factory GkeBackupRestorePlanNamespaces.selectedNamespaces(
    GkeBackupRestorePlanSelectedNamespaces selectedNamespaces,
  ) = GkeBackupRestorePlanSelectedNamespacesChoice;

  /// Sets `selected_applications`.
  const factory GkeBackupRestorePlanNamespaces.selectedApplications(
    GkeBackupRestorePlanSelectedApplications selectedApplications,
  ) = GkeBackupRestorePlanNamespacesSelectedApplications;

  /// Sets `no_namespaces`.
  const factory GkeBackupRestorePlanNamespaces.noNamespaces(
    TfArg<bool> noNamespaces,
  ) = GkeBackupRestorePlanNoNamespaces;

  /// The Terraform argument this choice sets.
  @internal
  String get blockKey;

  @internal
  Map<String, Object?> encode();
}

/// The [GkeBackupRestorePlanNamespaces.allNamespaces] choice: sets `all_namespaces`.
final class GkeBackupRestorePlanAllNamespaces
    extends GkeBackupRestorePlanNamespaces {
  const GkeBackupRestorePlanAllNamespaces(this.allNamespaces);

  final TfArg<bool> allNamespaces;

  @internal
  @override
  String get blockKey => 'all_namespaces';

  @internal
  @override
  Map<String, Object?> encode() => {'all_namespaces': allNamespaces.toTfJson()};
}

/// The [GkeBackupRestorePlanNamespaces.excludedNamespaces] choice: sets `excluded_namespaces`.
final class GkeBackupRestorePlanExcludedNamespacesChoice
    extends GkeBackupRestorePlanNamespaces {
  const GkeBackupRestorePlanExcludedNamespacesChoice(this.excludedNamespaces);

  final GkeBackupRestorePlanExcludedNamespaces excludedNamespaces;

  @internal
  @override
  String get blockKey => 'excluded_namespaces';

  @internal
  @override
  Map<String, Object?> encode() => {
    'excluded_namespaces': excludedNamespaces.encode(),
  };
}

/// The [GkeBackupRestorePlanNamespaces.selectedNamespaces] choice: sets `selected_namespaces`.
final class GkeBackupRestorePlanSelectedNamespacesChoice
    extends GkeBackupRestorePlanNamespaces {
  const GkeBackupRestorePlanSelectedNamespacesChoice(this.selectedNamespaces);

  final GkeBackupRestorePlanSelectedNamespaces selectedNamespaces;

  @internal
  @override
  String get blockKey => 'selected_namespaces';

  @internal
  @override
  Map<String, Object?> encode() => {
    'selected_namespaces': selectedNamespaces.encode(),
  };
}

/// The [GkeBackupRestorePlanNamespaces.selectedApplications] choice: sets `selected_applications`.
final class GkeBackupRestorePlanNamespacesSelectedApplications
    extends GkeBackupRestorePlanNamespaces {
  const GkeBackupRestorePlanNamespacesSelectedApplications(
    this.selectedApplications,
  );

  final GkeBackupRestorePlanSelectedApplications selectedApplications;

  @internal
  @override
  String get blockKey => 'selected_applications';

  @internal
  @override
  Map<String, Object?> encode() => {
    'selected_applications': selectedApplications.encode(),
  };
}

/// The [GkeBackupRestorePlanNamespaces.noNamespaces] choice: sets `no_namespaces`.
final class GkeBackupRestorePlanNoNamespaces
    extends GkeBackupRestorePlanNamespaces {
  const GkeBackupRestorePlanNoNamespaces(this.noNamespaces);

  final TfArg<bool> noNamespaces;

  @internal
  @override
  String get blockKey => 'no_namespaces';

  @internal
  @override
  Map<String, Object?> encode() => {'no_namespaces': noNamespaces.toTfJson()};
}

/// `cluster_resource_conflict_policy` — derived from the provider schema description.
extension type const GkeBackupRestorePlanClusterResourceConflictPolicy._(
  TfArg<String> _
)
    implements TfArg<String> {
  GkeBackupRestorePlanClusterResourceConflictPolicy.variable(String name)
    : this._(TfArg.variable(name));
  GkeBackupRestorePlanClusterResourceConflictPolicy.expression(String template)
    : this._(TfArg.expression(template));
  const GkeBackupRestorePlanClusterResourceConflictPolicy.arg(TfArg<String> arg)
    : this._(arg);

  static const useExistingVersion =
      GkeBackupRestorePlanClusterResourceConflictPolicy._(
        TfArgLiteral('USE_EXISTING_VERSION'),
      );
  static const useBackupVersion =
      GkeBackupRestorePlanClusterResourceConflictPolicy._(
        TfArgLiteral('USE_BACKUP_VERSION'),
      );

  static const List<GkeBackupRestorePlanClusterResourceConflictPolicy> values =
      [useExistingVersion, useBackupVersion];
}

/// `namespaced_resource_restore_mode` — derived from the provider schema description.
extension type const GkeBackupRestorePlanNamespacedResourceRestoreMode._(
  TfArg<String> _
)
    implements TfArg<String> {
  GkeBackupRestorePlanNamespacedResourceRestoreMode.variable(String name)
    : this._(TfArg.variable(name));
  GkeBackupRestorePlanNamespacedResourceRestoreMode.expression(String template)
    : this._(TfArg.expression(template));
  const GkeBackupRestorePlanNamespacedResourceRestoreMode.arg(TfArg<String> arg)
    : this._(arg);

  static const deleteAndRestore =
      GkeBackupRestorePlanNamespacedResourceRestoreMode._(
        TfArgLiteral('DELETE_AND_RESTORE'),
      );
  static const failOnConflict =
      GkeBackupRestorePlanNamespacedResourceRestoreMode._(
        TfArgLiteral('FAIL_ON_CONFLICT'),
      );
  static const mergeSkipOnConflict =
      GkeBackupRestorePlanNamespacedResourceRestoreMode._(
        TfArgLiteral('MERGE_SKIP_ON_CONFLICT'),
      );
  static const mergeReplaceVolumeOnConflict =
      GkeBackupRestorePlanNamespacedResourceRestoreMode._(
        TfArgLiteral('MERGE_REPLACE_VOLUME_ON_CONFLICT'),
      );
  static const mergeReplaceOnConflict =
      GkeBackupRestorePlanNamespacedResourceRestoreMode._(
        TfArgLiteral('MERGE_REPLACE_ON_CONFLICT'),
      );

  static const List<GkeBackupRestorePlanNamespacedResourceRestoreMode> values =
      [
        deleteAndRestore,
        failOnConflict,
        mergeSkipOnConflict,
        mergeReplaceVolumeOnConflict,
        mergeReplaceOnConflict,
      ];
}

/// `volume_data_restore_policy` — derived from the provider schema description.
extension type const GkeBackupRestorePlanVolumeDataRestorePolicy._(
  TfArg<String> _
)
    implements TfArg<String> {
  GkeBackupRestorePlanVolumeDataRestorePolicy.variable(String name)
    : this._(TfArg.variable(name));
  GkeBackupRestorePlanVolumeDataRestorePolicy.expression(String template)
    : this._(TfArg.expression(template));
  const GkeBackupRestorePlanVolumeDataRestorePolicy.arg(TfArg<String> arg)
    : this._(arg);

  static const restoreVolumeDataFromBackup =
      GkeBackupRestorePlanVolumeDataRestorePolicy._(
        TfArgLiteral('RESTORE_VOLUME_DATA_FROM_BACKUP'),
      );
  static const reuseVolumeHandleFromBackup =
      GkeBackupRestorePlanVolumeDataRestorePolicy._(
        TfArgLiteral('REUSE_VOLUME_HANDLE_FROM_BACKUP'),
      );
  static const noVolumeDataRestoration =
      GkeBackupRestorePlanVolumeDataRestorePolicy._(
        TfArgLiteral('NO_VOLUME_DATA_RESTORATION'),
      );

  static const List<GkeBackupRestorePlanVolumeDataRestorePolicy> values = [
    restoreVolumeDataFromBackup,
    reuseVolumeHandleFromBackup,
    noVolumeDataRestoration,
  ];
}

/// Exactly one of `all_group_kinds`, `excluded_group_kinds`, `selected_group_kinds`, `no_group_kinds` on the `restore_config.cluster_resource_restore_scope` block of `google_gke_backup_restore_plan`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.allGroupKinds(...)`.
sealed class GkeBackupRestorePlanClusterResourceRestoreScope {
  const GkeBackupRestorePlanClusterResourceRestoreScope();

  /// Sets `all_group_kinds`.
  const factory GkeBackupRestorePlanClusterResourceRestoreScope.allGroupKinds(
    TfArg<bool> allGroupKinds,
  ) = GkeBackupRestorePlanClusterResourceRestoreScopeAllGroupKinds;

  /// Sets `excluded_group_kinds`.
  const factory GkeBackupRestorePlanClusterResourceRestoreScope.excludedGroupKinds(
    List<GkeBackupRestorePlanExcludedGroupKinds> excludedGroupKinds,
  ) = GkeBackupRestorePlanClusterResourceRestoreScopeExcludedGroupKinds;

  /// Sets `selected_group_kinds`.
  const factory GkeBackupRestorePlanClusterResourceRestoreScope.selectedGroupKinds(
    List<GkeBackupRestorePlanSelectedGroupKinds> selectedGroupKinds,
  ) = GkeBackupRestorePlanClusterResourceRestoreScopeSelectedGroupKinds;

  /// Sets `no_group_kinds`.
  const factory GkeBackupRestorePlanClusterResourceRestoreScope.noGroupKinds(
    TfArg<bool> noGroupKinds,
  ) = GkeBackupRestorePlanClusterResourceRestoreScopeNoGroupKinds;

  /// The Terraform argument this choice sets.
  @internal
  String get blockKey;

  @internal
  Map<String, Object?> encode();
}

/// The [GkeBackupRestorePlanClusterResourceRestoreScope.allGroupKinds] choice: sets `all_group_kinds`.
final class GkeBackupRestorePlanClusterResourceRestoreScopeAllGroupKinds
    extends GkeBackupRestorePlanClusterResourceRestoreScope {
  const GkeBackupRestorePlanClusterResourceRestoreScopeAllGroupKinds(
    this.allGroupKinds,
  );

  final TfArg<bool> allGroupKinds;

  @internal
  @override
  String get blockKey => 'all_group_kinds';

  @internal
  @override
  Map<String, Object?> encode() => {
    'all_group_kinds': allGroupKinds.toTfJson(),
  };
}

/// The [GkeBackupRestorePlanClusterResourceRestoreScope.excludedGroupKinds] choice: sets `excluded_group_kinds`.
final class GkeBackupRestorePlanClusterResourceRestoreScopeExcludedGroupKinds
    extends GkeBackupRestorePlanClusterResourceRestoreScope {
  const GkeBackupRestorePlanClusterResourceRestoreScopeExcludedGroupKinds(
    this.excludedGroupKinds,
  );

  final List<GkeBackupRestorePlanExcludedGroupKinds> excludedGroupKinds;

  @internal
  @override
  String get blockKey => 'excluded_group_kinds';

  @internal
  @override
  Map<String, Object?> encode() => {
    'excluded_group_kinds': [for (final e in excludedGroupKinds) e.encode()],
  };
}

/// The [GkeBackupRestorePlanClusterResourceRestoreScope.selectedGroupKinds] choice: sets `selected_group_kinds`.
final class GkeBackupRestorePlanClusterResourceRestoreScopeSelectedGroupKinds
    extends GkeBackupRestorePlanClusterResourceRestoreScope {
  const GkeBackupRestorePlanClusterResourceRestoreScopeSelectedGroupKinds(
    this.selectedGroupKinds,
  );

  final List<GkeBackupRestorePlanSelectedGroupKinds> selectedGroupKinds;

  @internal
  @override
  String get blockKey => 'selected_group_kinds';

  @internal
  @override
  Map<String, Object?> encode() => {
    'selected_group_kinds': [for (final e in selectedGroupKinds) e.encode()],
  };
}

/// The [GkeBackupRestorePlanClusterResourceRestoreScope.noGroupKinds] choice: sets `no_group_kinds`.
final class GkeBackupRestorePlanClusterResourceRestoreScopeNoGroupKinds
    extends GkeBackupRestorePlanClusterResourceRestoreScope {
  const GkeBackupRestorePlanClusterResourceRestoreScopeNoGroupKinds(
    this.noGroupKinds,
  );

  final TfArg<bool> noGroupKinds;

  @internal
  @override
  String get blockKey => 'no_group_kinds';

  @internal
  @override
  Map<String, Object?> encode() => {'no_group_kinds': noGroupKinds.toTfJson()};
}

/// Typed helper for the `restore_config.cluster_resource_restore_scope.excluded_group_kinds` block of
/// `google_gke_backup_restore_plan` (derived from provider schema).
@immutable
final class GkeBackupRestorePlanExcludedGroupKinds {
  const GkeBackupRestorePlanExcludedGroupKinds({
    this.resourceGroup,
    this.resourceKind,
  });

  final TfArg<String>? resourceGroup;

  final TfArg<String>? resourceKind;

  @internal
  Map<String, Object?> encode() => {
    'resource_group': ?resourceGroup?.toTfJson(),
    'resource_kind': ?resourceKind?.toTfJson(),
  };
}

/// Typed helper for the `restore_config.cluster_resource_restore_scope.selected_group_kinds` block of
/// `google_gke_backup_restore_plan` (derived from provider schema).
@immutable
final class GkeBackupRestorePlanSelectedGroupKinds {
  const GkeBackupRestorePlanSelectedGroupKinds({
    this.resourceGroup,
    this.resourceKind,
  });

  final TfArg<String>? resourceGroup;

  final TfArg<String>? resourceKind;

  @internal
  Map<String, Object?> encode() => {
    'resource_group': ?resourceGroup?.toTfJson(),
    'resource_kind': ?resourceKind?.toTfJson(),
  };
}

/// Typed helper for the `restore_config.excluded_namespaces` block of
/// `google_gke_backup_restore_plan` (derived from provider schema).
@immutable
final class GkeBackupRestorePlanExcludedNamespaces {
  const GkeBackupRestorePlanExcludedNamespaces({required this.namespaces});

  final TfArg<List<String>> namespaces;

  @internal
  Map<String, Object?> encode() => {'namespaces': namespaces.toTfJson()};
}

/// Typed helper for the `restore_config.restore_order` block of
/// `google_gke_backup_restore_plan` (derived from provider schema).
@immutable
final class GkeBackupRestorePlanRestoreOrder {
  const GkeBackupRestorePlanRestoreOrder({required this.groupKindDependencies});

  final List<GkeBackupRestorePlanGroupKindDependencies> groupKindDependencies;

  @internal
  Map<String, Object?> encode() => {
    'group_kind_dependencies': [
      for (final e in groupKindDependencies) e.encode(),
    ],
  };
}

/// Typed helper for the `restore_config.restore_order.group_kind_dependencies` block of
/// `google_gke_backup_restore_plan` (derived from provider schema).
@immutable
final class GkeBackupRestorePlanGroupKindDependencies {
  const GkeBackupRestorePlanGroupKindDependencies({
    required this.requiring,
    required this.satisfying,
  });

  final GkeBackupRestorePlanRequiring requiring;

  final GkeBackupRestorePlanSatisfying satisfying;

  @internal
  Map<String, Object?> encode() => {
    'requiring': requiring.encode(),
    'satisfying': satisfying.encode(),
  };
}

/// Typed helper for the `restore_config.restore_order.group_kind_dependencies.requiring` block of
/// `google_gke_backup_restore_plan` (derived from provider schema).
@immutable
final class GkeBackupRestorePlanRequiring {
  const GkeBackupRestorePlanRequiring({this.resourceGroup, this.resourceKind});

  final TfArg<String>? resourceGroup;

  final TfArg<String>? resourceKind;

  @internal
  Map<String, Object?> encode() => {
    'resource_group': ?resourceGroup?.toTfJson(),
    'resource_kind': ?resourceKind?.toTfJson(),
  };
}

/// Typed helper for the `restore_config.restore_order.group_kind_dependencies.satisfying` block of
/// `google_gke_backup_restore_plan` (derived from provider schema).
@immutable
final class GkeBackupRestorePlanSatisfying {
  const GkeBackupRestorePlanSatisfying({this.resourceGroup, this.resourceKind});

  final TfArg<String>? resourceGroup;

  final TfArg<String>? resourceKind;

  @internal
  Map<String, Object?> encode() => {
    'resource_group': ?resourceGroup?.toTfJson(),
    'resource_kind': ?resourceKind?.toTfJson(),
  };
}

/// Typed helper for the `restore_config.selected_applications` block of
/// `google_gke_backup_restore_plan` (derived from provider schema).
@immutable
final class GkeBackupRestorePlanSelectedApplications {
  const GkeBackupRestorePlanSelectedApplications({
    required this.namespacedNames,
  });

  final List<GkeBackupRestorePlanNamespacedNames> namespacedNames;

  @internal
  Map<String, Object?> encode() => {
    'namespaced_names': [for (final e in namespacedNames) e.encode()],
  };
}

/// Typed helper for the `restore_config.selected_applications.namespaced_names` block of
/// `google_gke_backup_restore_plan` (derived from provider schema).
@immutable
final class GkeBackupRestorePlanNamespacedNames {
  const GkeBackupRestorePlanNamespacedNames({
    required this.name,
    required this.namespace,
  });

  final TfArg<String> name;

  final TfArg<String> namespace;

  @internal
  Map<String, Object?> encode() => {
    'name': name.toTfJson(),
    'namespace': namespace.toTfJson(),
  };
}

/// Typed helper for the `restore_config.selected_namespaces` block of
/// `google_gke_backup_restore_plan` (derived from provider schema).
@immutable
final class GkeBackupRestorePlanSelectedNamespaces {
  const GkeBackupRestorePlanSelectedNamespaces({required this.namespaces});

  final TfArg<List<String>> namespaces;

  @internal
  Map<String, Object?> encode() => {'namespaces': namespaces.toTfJson()};
}

/// Typed helper for the `restore_config.transformation_rules` block of
/// `google_gke_backup_restore_plan` (derived from provider schema).
@immutable
final class GkeBackupRestorePlanTransformationRules {
  const GkeBackupRestorePlanTransformationRules({
    this.description,
    required this.fieldActions,
    this.resourceFilter,
  });

  final TfArg<String>? description;

  final List<GkeBackupRestorePlanFieldActions> fieldActions;

  final GkeBackupRestorePlanResourceFilter? resourceFilter;

  @internal
  Map<String, Object?> encode() => {
    'description': ?description?.toTfJson(),
    'field_actions': [for (final e in fieldActions) e.encode()],
    'resource_filter': ?resourceFilter?.encode(),
  };
}

/// Typed helper for the `restore_config.transformation_rules.field_actions` block of
/// `google_gke_backup_restore_plan` (derived from provider schema).
@immutable
final class GkeBackupRestorePlanFieldActions {
  const GkeBackupRestorePlanFieldActions({
    this.fromPath,
    required this.op,
    this.path,
    this.value,
  });

  final TfArg<String>? fromPath;

  final GkeBackupRestorePlanOp op;

  final TfArg<String>? path;

  final TfArg<String>? value;

  @internal
  Map<String, Object?> encode() => {
    'from_path': ?fromPath?.toTfJson(),
    'op': op.toTfJson(),
    'path': ?path?.toTfJson(),
    'value': ?value?.toTfJson(),
  };
}

/// `op` — derived from the provider schema description.
extension type const GkeBackupRestorePlanOp._(TfArg<String> _)
    implements TfArg<String> {
  GkeBackupRestorePlanOp.variable(String name) : this._(TfArg.variable(name));
  GkeBackupRestorePlanOp.expression(String template)
    : this._(TfArg.expression(template));
  const GkeBackupRestorePlanOp.arg(TfArg<String> arg) : this._(arg);

  static const remove = GkeBackupRestorePlanOp._(TfArgLiteral('REMOVE'));
  static const move = GkeBackupRestorePlanOp._(TfArgLiteral('MOVE'));
  static const copy = GkeBackupRestorePlanOp._(TfArgLiteral('COPY'));
  static const add = GkeBackupRestorePlanOp._(TfArgLiteral('ADD'));
  static const test = GkeBackupRestorePlanOp._(TfArgLiteral('TEST'));
  static const replace = GkeBackupRestorePlanOp._(TfArgLiteral('REPLACE'));

  static const List<GkeBackupRestorePlanOp> values = [
    remove,
    move,
    copy,
    add,
    test,
    replace,
  ];
}

/// Typed helper for the `restore_config.transformation_rules.resource_filter` block of
/// `google_gke_backup_restore_plan` (derived from provider schema).
@immutable
final class GkeBackupRestorePlanResourceFilter {
  const GkeBackupRestorePlanResourceFilter({
    this.jsonPath,
    this.namespaces,
    this.groupKinds,
  });

  final TfArg<String>? jsonPath;

  final TfArg<List<String>>? namespaces;

  final List<GkeBackupRestorePlanGroupKinds>? groupKinds;

  @internal
  Map<String, Object?> encode() => {
    'json_path': ?jsonPath?.toTfJson(),
    'namespaces': ?namespaces?.toTfJson(),
    if (groupKinds != null)
      'group_kinds': [for (final e in groupKinds!) e.encode()],
  };
}

/// Typed helper for the `restore_config.transformation_rules.resource_filter.group_kinds` block of
/// `google_gke_backup_restore_plan` (derived from provider schema).
@immutable
final class GkeBackupRestorePlanGroupKinds {
  const GkeBackupRestorePlanGroupKinds({this.resourceGroup, this.resourceKind});

  final TfArg<String>? resourceGroup;

  final TfArg<String>? resourceKind;

  @internal
  Map<String, Object?> encode() => {
    'resource_group': ?resourceGroup?.toTfJson(),
    'resource_kind': ?resourceKind?.toTfJson(),
  };
}

/// Typed helper for the `restore_config.volume_data_restore_policy_bindings` block of
/// `google_gke_backup_restore_plan` (derived from provider schema).
@immutable
final class GkeBackupRestorePlanVolumeDataRestorePolicyBindings {
  const GkeBackupRestorePlanVolumeDataRestorePolicyBindings({
    required this.policy,
    required this.volumeType,
  });

  final GkeBackupRestorePlanPolicy policy;

  final GkeBackupRestorePlanVolumeType volumeType;

  @internal
  Map<String, Object?> encode() => {
    'policy': policy.toTfJson(),
    'volume_type': volumeType.toTfJson(),
  };
}

/// `policy` — derived from the provider schema description.
extension type const GkeBackupRestorePlanPolicy._(TfArg<String> _)
    implements TfArg<String> {
  GkeBackupRestorePlanPolicy.variable(String name)
    : this._(TfArg.variable(name));
  GkeBackupRestorePlanPolicy.expression(String template)
    : this._(TfArg.expression(template));
  const GkeBackupRestorePlanPolicy.arg(TfArg<String> arg) : this._(arg);

  static const restoreVolumeDataFromBackup = GkeBackupRestorePlanPolicy._(
    TfArgLiteral('RESTORE_VOLUME_DATA_FROM_BACKUP'),
  );
  static const reuseVolumeHandleFromBackup = GkeBackupRestorePlanPolicy._(
    TfArgLiteral('REUSE_VOLUME_HANDLE_FROM_BACKUP'),
  );
  static const noVolumeDataRestoration = GkeBackupRestorePlanPolicy._(
    TfArgLiteral('NO_VOLUME_DATA_RESTORATION'),
  );

  static const List<GkeBackupRestorePlanPolicy> values = [
    restoreVolumeDataFromBackup,
    reuseVolumeHandleFromBackup,
    noVolumeDataRestoration,
  ];
}

/// `volume_type` — derived from the provider schema description.
extension type const GkeBackupRestorePlanVolumeType._(TfArg<String> _)
    implements TfArg<String> {
  GkeBackupRestorePlanVolumeType.variable(String name)
    : this._(TfArg.variable(name));
  GkeBackupRestorePlanVolumeType.expression(String template)
    : this._(TfArg.expression(template));
  const GkeBackupRestorePlanVolumeType.arg(TfArg<String> arg) : this._(arg);

  static const gcePersistentDisk = GkeBackupRestorePlanVolumeType._(
    TfArgLiteral('GCE_PERSISTENT_DISK'),
  );

  static const List<GkeBackupRestorePlanVolumeType> values = [
    gcePersistentDisk,
  ];
}

/// Factory wrapper for `google_gke_backup_restore_plan`.
///
/// Represents a Restore Plan instance.
///
/// Defines a **GKE restore plan** — restores workloads from a
/// [GoogleGkeBackupBackupPlan] into a [GoogleContainerCluster].
///
/// Required identity:
/// - [localName]: Terraform local name.
/// - `name`: restore plan ID (unique per project/location).
/// - `location`: GCP region (e.g. `'asia-northeast1'`).
/// - `backupPlan`: source plan — `backupPlan.name`.
/// - `cluster`: target cluster — `cluster.id`.
final class GoogleGkeBackupRestorePlan extends Resource {
  GoogleGkeBackupRestorePlan(
    super.localName, {
    required TfArg<String> name,
    required TfArg<String> location,
    required RefTo<GoogleGkeBackupBackupPlan> backupPlan,
    required RefTo<GoogleContainerCluster> cluster,
    TfArg<String>? description,
    TfArg<Map<String, String>>? labels,
    required GkeBackupRestorePlanRestoreConfig restoreConfig,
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
           'location': location,
           'backup_plan': backupPlan.encodeAs('id'),
           'cluster': cluster.encodeAs('id'),
           'description': ?description,
           'labels': ?labels,
           'restore_config': TfArg.literal(restoreConfig.encode()),
           'deletion_policy': ?deletionPolicy,
           'project': ?project,
         },
       );

  static const String tfType = 'google_gke_backup_restore_plan';

  @override
  Set<String> get sensitiveFields => _googleGkeBackupRestorePlanSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleGkeBackupRestorePlan>`.
  RefTo<GoogleGkeBackupRestorePlan> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `effective_labels` attribute.
  TfRef<Map<String, String>> get effectiveLabels =>
      TfRef.attribute<Map<String, String>>(this, 'effective_labels');

  /// Reference to `state` attribute.
  TfRef<String> get state => TfRef.attribute<String>(this, 'state');

  /// Reference to `state_reason` attribute.
  TfRef<String> get stateReason =>
      TfRef.attribute<String>(this, 'state_reason');

  /// Reference to `terraform_labels` attribute.
  TfRef<Map<String, String>> get terraformLabels =>
      TfRef.attribute<Map<String, String>>(this, 'terraform_labels');

  /// Reference to `uid` attribute.
  TfRef<String> get uid => TfRef.attribute<String>(this, 'uid');

  /// Reference to `backup_plan` attribute.
  TfRef<String> get backupPlan => TfRef.attribute<String>(this, 'backup_plan');

  /// Reference to `cluster` attribute.
  TfRef<String> get cluster => TfRef.attribute<String>(this, 'cluster');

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

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');

  TfRef<String> get id => TfRef.attribute<String>(this, 'id');
}
