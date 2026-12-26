// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../apphub/google_apphub_application.dart' show GoogleApphubApplication;
import '../saas/google_saas_runtime_tenant.dart' show GoogleSaasRuntimeTenant;
import '../saas/google_saas_runtime_unit_kind.dart'
    show GoogleSaasRuntimeUnitKind;

/// Sensitive field paths for `google_saas_runtime_unit`.
const Set<String> _googleSaasRuntimeUnitSensitive = <String>{};

/// Saas Runtime Unit Management enum for `management_mode`.
extension type const SaasRuntimeUnitManagementMode._(TfArg<String> _)
    implements TfArg<String> {
  SaasRuntimeUnitManagementMode.variable(String name)
    : this._(TfArg.variable(name));
  SaasRuntimeUnitManagementMode.expression(String template)
    : this._(TfArg.expression(template));
  const SaasRuntimeUnitManagementMode.arg(TfArg<String> arg) : this._(arg);

  static const managementModeUser = SaasRuntimeUnitManagementMode._(
    TfArgLiteral('MANAGEMENT_MODE_USER'),
  );
  static const managementModeSystem = SaasRuntimeUnitManagementMode._(
    TfArgLiteral('MANAGEMENT_MODE_SYSTEM'),
  );

  static const List<SaasRuntimeUnitManagementMode> values = [
    managementModeUser,
    managementModeSystem,
  ];
}

/// Typed helper for the `maintenance` block of
/// `google_saas_runtime_unit` (derived from provider schema).
@immutable
final class SaasRuntimeUnitMaintenance {
  const SaasRuntimeUnitMaintenance({this.pinnedUntilTime});

  final TfArg<String>? pinnedUntilTime;

  @internal
  Map<String, Object?> encode() => {
    'pinned_until_time': ?pinnedUntilTime?.toTfJson(),
  };
}

/// Factory wrapper for `google_saas_runtime_unit`.
///
/// A Unit is the fundamental structural building block of a SaaS offering. Each
/// Unit is an instance of a UnitKind. It is a versioned, manageable component
/// of a service that has its own lifecycle, representing elements like
/// infrastructure, workloads, or an entire application stack that a service
/// producer intends to manage as a single entity.
final class GoogleSaasRuntimeUnit extends Resource {
  GoogleSaasRuntimeUnit(
    super.localName, {
    TfArg<Map<String, String>>? annotations,
    RefTo<GoogleApphubApplication>? application,
    TfArg<String>? deletionPolicy,
    TfArg<Map<String, String>>? labels,
    required TfArg<String> location,
    SaasRuntimeUnitManagementMode? managementMode,
    TfArg<String>? project,
    RefTo<GoogleSaasRuntimeTenant>? tenant,
    required TfArg<String> unitId,
    RefTo<GoogleSaasRuntimeUnitKind>? unitKind,
    SaasRuntimeUnitMaintenance? maintenance,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'annotations': ?annotations,
           'application': ?application?.encodeAs('id'),
           'deletion_policy': ?deletionPolicy,
           'labels': ?labels,
           'location': location,
           'management_mode': ?managementMode,
           'project': ?project,
           'tenant': ?tenant?.encodeAs('id'),
           'unit_id': unitId,
           'unit_kind': ?unitKind?.encodeAs('id'),
           if (maintenance != null)
             'maintenance': TfArg.literal(maintenance.encode()),
         },
       );

  static const String tfType = 'google_saas_runtime_unit';

  @override
  Set<String> get sensitiveFields => _googleSaasRuntimeUnitSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleSaasRuntimeUnit>`.
  RefTo<GoogleSaasRuntimeUnit> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `conditions` attribute.
  TfRef<List<Map<String, Object?>>> get conditions =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'conditions');

  /// Reference to `create_time` attribute.
  TfRef<String> get createTime => TfRef.attribute<String>(this, 'create_time');

  /// Reference to `dependencies` attribute.
  TfRef<List<Map<String, Object?>>> get dependencies =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'dependencies');

  /// Reference to `dependents` attribute.
  TfRef<List<Map<String, Object?>>> get dependents =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'dependents');

  /// Reference to `effective_annotations` attribute.
  TfRef<Map<String, String>> get effectiveAnnotations =>
      TfRef.attribute<Map<String, String>>(this, 'effective_annotations');

  /// Reference to `effective_labels` attribute.
  TfRef<Map<String, String>> get effectiveLabels =>
      TfRef.attribute<Map<String, String>>(this, 'effective_labels');

  /// Reference to `input_variables` attribute.
  TfRef<List<Map<String, Object?>>> get inputVariables =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'input_variables');

  /// Reference to `ongoing_operations` attribute.
  TfRef<List<String>> get ongoingOperations =>
      TfRef.attribute<List<String>>(this, 'ongoing_operations');

  /// Reference to `output_variables` attribute.
  TfRef<List<Map<String, Object?>>> get outputVariables =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'output_variables');

  /// Reference to `pending_operations` attribute.
  TfRef<List<String>> get pendingOperations =>
      TfRef.attribute<List<String>>(this, 'pending_operations');

  /// Reference to `release` attribute.
  TfRef<String> get release => TfRef.attribute<String>(this, 'release');

  /// Reference to `scheduled_operations` attribute.
  TfRef<List<String>> get scheduledOperations =>
      TfRef.attribute<List<String>>(this, 'scheduled_operations');

  /// Reference to `state` attribute.
  TfRef<String> get state => TfRef.attribute<String>(this, 'state');

  /// Reference to `system_cleanup_at` attribute.
  TfRef<String> get systemCleanupAt =>
      TfRef.attribute<String>(this, 'system_cleanup_at');

  /// Reference to `system_managed_state` attribute.
  TfRef<String> get systemManagedState =>
      TfRef.attribute<String>(this, 'system_managed_state');

  /// Reference to `terraform_labels` attribute.
  TfRef<Map<String, String>> get terraformLabels =>
      TfRef.attribute<Map<String, String>>(this, 'terraform_labels');

  /// Reference to `uid` attribute.
  TfRef<String> get uid => TfRef.attribute<String>(this, 'uid');

  /// Reference to `update_time` attribute.
  TfRef<String> get updateTime => TfRef.attribute<String>(this, 'update_time');

  /// Reference to `annotations` attribute.
  TfRef<Map<String, String>> get annotations =>
      TfRef.attribute<Map<String, String>>(this, 'annotations');

  /// Reference to `application` attribute.
  TfRef<String> get application => TfRef.attribute<String>(this, 'application');

  /// Reference to `deletion_policy` attribute.
  TfRef<String> get deletionPolicy =>
      TfRef.attribute<String>(this, 'deletion_policy');

  /// Reference to `labels` attribute.
  TfRef<Map<String, String>> get labels =>
      TfRef.attribute<Map<String, String>>(this, 'labels');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `management_mode` attribute.
  TfRef<String> get managementMode =>
      TfRef.attribute<String>(this, 'management_mode');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');

  /// Reference to `tenant` attribute.
  TfRef<String> get tenant => TfRef.attribute<String>(this, 'tenant');

  /// Reference to `unit_id` attribute.
  TfRef<String> get unitId => TfRef.attribute<String>(this, 'unit_id');

  /// Reference to `unit_kind` attribute.
  TfRef<String> get unitKind => TfRef.attribute<String>(this, 'unit_kind');
}
