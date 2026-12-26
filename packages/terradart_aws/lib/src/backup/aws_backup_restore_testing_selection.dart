// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../backup/aws_backup_restore_testing_plan.dart'
    show AwsBackupRestoreTestingPlan;
import '../iam/aws_iam_role.dart' show AwsIamRole;

/// Sensitive field paths for `aws_backup_restore_testing_selection`.
const Set<String> _awsBackupRestoreTestingSelectionSensitive = <String>{};

/// Exactly one of `protected_resource_arns`, `protected_resource_conditions` on `aws_backup_restore_testing_selection`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.protectedResourceArns(...)`.
sealed class BackupRestoreTestingSelectionProtectedResource {
  const BackupRestoreTestingSelectionProtectedResource();

  /// Sets `protected_resource_arns`.
  const factory BackupRestoreTestingSelectionProtectedResource.protectedResourceArns(
    TfArg<List<String>> protectedResourceArns,
  ) = BackupRestoreTestingSelectionProtectedResourceArns;

  /// Sets `protected_resource_conditions`.
  const factory BackupRestoreTestingSelectionProtectedResource.protectedResourceConditions(
    List<BackupRestoreTestingSelectionProtectedResourceConditions>
    protectedResourceConditions,
  ) = BackupRestoreTestingSelectionProtectedResourceConditionsChoice;

  /// The Terraform argument this choice sets.
  @internal
  String get blockKey;

  @internal
  Map<String, Object?> encode();

  /// The resource arguments behind [encode], as the caller's
  /// [TfArg]s.
  @internal
  Map<String, TfArg<Object?>> get argMap;
}

/// The [BackupRestoreTestingSelectionProtectedResource.protectedResourceArns] choice: sets `protected_resource_arns`.
final class BackupRestoreTestingSelectionProtectedResourceArns
    extends BackupRestoreTestingSelectionProtectedResource {
  const BackupRestoreTestingSelectionProtectedResourceArns(
    this.protectedResourceArns,
  );

  final TfArg<List<String>> protectedResourceArns;

  @internal
  @override
  String get blockKey => 'protected_resource_arns';

  @internal
  @override
  Map<String, Object?> encode() => {
    'protected_resource_arns': protectedResourceArns.toTfJson(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'protected_resource_arns': protectedResourceArns,
  };
}

/// The [BackupRestoreTestingSelectionProtectedResource.protectedResourceConditions] choice: sets `protected_resource_conditions`.
final class BackupRestoreTestingSelectionProtectedResourceConditionsChoice
    extends BackupRestoreTestingSelectionProtectedResource {
  const BackupRestoreTestingSelectionProtectedResourceConditionsChoice(
    this.protectedResourceConditions,
  );

  final List<BackupRestoreTestingSelectionProtectedResourceConditions>
  protectedResourceConditions;

  @internal
  @override
  String get blockKey => 'protected_resource_conditions';

  @internal
  @override
  Map<String, Object?> encode() => {
    'protected_resource_conditions': [
      for (final e in protectedResourceConditions) e.encode(),
    ],
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'protected_resource_conditions': TfArg.literal([
      for (final e in protectedResourceConditions) e.encode(),
    ]),
  };
}

/// Typed helper for the `protected_resource_conditions` block of
/// `aws_backup_restore_testing_selection` (derived from provider schema).
@immutable
final class BackupRestoreTestingSelectionProtectedResourceConditions {
  const BackupRestoreTestingSelectionProtectedResourceConditions({
    this.stringEquals,
    this.stringNotEquals,
  });

  final List<BackupRestoreTestingSelectionStringEquals>? stringEquals;

  final List<BackupRestoreTestingSelectionStringNotEquals>? stringNotEquals;

  @internal
  Map<String, Object?> encode() => {
    if (stringEquals != null)
      'string_equals': [for (final e in stringEquals!) e.encode()],
    if (stringNotEquals != null)
      'string_not_equals': [for (final e in stringNotEquals!) e.encode()],
  };
}

/// Typed helper for the `protected_resource_conditions.string_equals` block of
/// `aws_backup_restore_testing_selection` (derived from provider schema).
@immutable
final class BackupRestoreTestingSelectionStringEquals {
  const BackupRestoreTestingSelectionStringEquals({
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

/// Typed helper for the `protected_resource_conditions.string_not_equals` block of
/// `aws_backup_restore_testing_selection` (derived from provider schema).
@immutable
final class BackupRestoreTestingSelectionStringNotEquals {
  const BackupRestoreTestingSelectionStringNotEquals({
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

/// Factory wrapper for `aws_backup_restore_testing_selection`.
final class AwsBackupRestoreTestingSelection extends Resource {
  AwsBackupRestoreTestingSelection(
    super.localName, {
    required RefTo<AwsIamRole> iamRoleArn,
    required TfArg<String> name,
    required BackupRestoreTestingSelectionProtectedResource protectedResource,
    required TfArg<String> protectedResourceType,
    TfArg<String>? region,
    TfArg<Map<String, String>>? restoreMetadataOverrides,
    required RefTo<AwsBackupRestoreTestingPlan> restoreTestingPlanName,
    TfArg<num>? validationWindowHours,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'iam_role_arn': iamRoleArn.encodeAs('arn'),
           'name': name,
           ...protectedResource.argMap,
           'protected_resource_type': protectedResourceType,
           'region': ?region,
           'restore_metadata_overrides': ?restoreMetadataOverrides,
           'restore_testing_plan_name': restoreTestingPlanName.encodeAs('name'),
           'validation_window_hours': ?validationWindowHours,
         },
       );

  static const String tfType = 'aws_backup_restore_testing_selection';

  @override
  Set<String> get sensitiveFields => _awsBackupRestoreTestingSelectionSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsBackupRestoreTestingSelection>`.
  RefTo<AwsBackupRestoreTestingSelection> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `iam_role_arn` attribute.
  TfRef<String> get iamRoleArn => TfRef.attribute<String>(this, 'iam_role_arn');

  /// Reference to `protected_resource_arns` attribute.
  TfRef<List<String>> get protectedResourceArns =>
      TfRef.attribute<List<String>>(this, 'protected_resource_arns');

  /// Reference to `protected_resource_type` attribute.
  TfRef<String> get protectedResourceType =>
      TfRef.attribute<String>(this, 'protected_resource_type');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `restore_metadata_overrides` attribute.
  TfRef<Map<String, String>> get restoreMetadataOverrides =>
      TfRef.attribute<Map<String, String>>(this, 'restore_metadata_overrides');

  /// Reference to `restore_testing_plan_name` attribute.
  TfRef<String> get restoreTestingPlanName =>
      TfRef.attribute<String>(this, 'restore_testing_plan_name');

  /// Reference to `validation_window_hours` attribute.
  TfRef<num> get validationWindowHours =>
      TfRef.attribute<num>(this, 'validation_window_hours');
}
