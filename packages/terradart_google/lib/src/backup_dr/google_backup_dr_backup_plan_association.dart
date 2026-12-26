// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../backup_dr/google_backup_dr_backup_plan.dart'
    show GoogleBackupDrBackupPlan;

/// Sensitive field paths for `google_backup_dr_backup_plan_association`.
const Set<String> _googleBackupDrBackupPlanAssociationSensitive = <String>{};

/// Factory wrapper for `google_backup_dr_backup_plan_association`.
///
/// A Backup and DR BackupPlanAssociation.
///
/// Backup and DR Service **backup plan association** — binds a resource
/// to a [GoogleBackupDrBackupPlan].
///
/// **Cost:** associating a workload starts BackupDR **management** fees
/// (e.g. GCE VM management SKU `0456-5BF2-438E` **$0.02/GiBy·mo**) plus
/// vault storage when backups land. Deferred with the never_apply
/// Backup DR Wave (no apply-smoke quickstart).
///
/// Enable `backupdr.googleapis.com` via [GoogleProjectService] before apply.
final class GoogleBackupDrBackupPlanAssociation extends Resource {
  GoogleBackupDrBackupPlanAssociation(
    super.localName, {
    required TfArg<String> backupPlanAssociationId,
    required TfArg<String> location,
    required RefTo<GoogleBackupDrBackupPlan> backupPlan,
    required TfArg<String> resource,
    required TfArg<String> resourceType,
    TfArg<String>? deletionPolicy,
    TfArg<String>? project,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'backup_plan_association_id': backupPlanAssociationId,
           'location': location,
           'backup_plan': backupPlan.encodeAs('name'),
           'resource': resource,
           'resource_type': resourceType,
           'deletion_policy': ?deletionPolicy,
           'project': ?project,
         },
       );

  static const String tfType = 'google_backup_dr_backup_plan_association';

  @override
  Set<String> get sensitiveFields =>
      _googleBackupDrBackupPlanAssociationSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleBackupDrBackupPlanAssociation>`.
  RefTo<GoogleBackupDrBackupPlanAssociation> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `create_time` attribute.
  TfRef<String> get createTime => TfRef.attribute<String>(this, 'create_time');

  /// Reference to `data_source` attribute.
  TfRef<String> get dataSource => TfRef.attribute<String>(this, 'data_source');

  /// Reference to `rules_config_info` attribute.
  TfRef<List<Map<String, Object?>>> get rulesConfigInfo =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'rules_config_info');

  /// Reference to `update_time` attribute.
  TfRef<String> get updateTime => TfRef.attribute<String>(this, 'update_time');

  /// Reference to `backup_plan` attribute.
  TfRef<String> get backupPlan => TfRef.attribute<String>(this, 'backup_plan');

  /// Reference to `backup_plan_association_id` attribute.
  TfRef<String> get backupPlanAssociationId =>
      TfRef.attribute<String>(this, 'backup_plan_association_id');

  /// Reference to `deletion_policy` attribute.
  TfRef<String> get deletionPolicy =>
      TfRef.attribute<String>(this, 'deletion_policy');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');

  /// Reference to `resource` attribute.
  TfRef<String> get resource => TfRef.attribute<String>(this, 'resource');

  /// Reference to `resource_type` attribute.
  TfRef<String> get resourceType =>
      TfRef.attribute<String>(this, 'resource_type');
}
