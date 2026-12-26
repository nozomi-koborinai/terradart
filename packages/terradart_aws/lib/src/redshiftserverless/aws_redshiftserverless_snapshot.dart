// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../redshiftserverless/aws_redshiftserverless_namespace.dart'
    show AwsRedshiftserverlessNamespace;

/// Sensitive field paths for `aws_redshiftserverless_snapshot`.
const Set<String> _awsRedshiftserverlessSnapshotSensitive = <String>{};

/// Factory wrapper for `aws_redshiftserverless_snapshot`.
final class AwsRedshiftserverlessSnapshot extends Resource {
  AwsRedshiftserverlessSnapshot(
    super.localName, {
    required RefTo<AwsRedshiftserverlessNamespace> namespaceName,
    TfArg<String>? region,
    TfArg<num>? retentionPeriod,
    required TfArg<String> snapshotName,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'namespace_name': namespaceName.encodeAs('namespace_name'),
           'region': ?region,
           'retention_period': ?retentionPeriod,
           'snapshot_name': snapshotName,
         },
       );

  static const String tfType = 'aws_redshiftserverless_snapshot';

  @override
  Set<String> get sensitiveFields => _awsRedshiftserverlessSnapshotSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsRedshiftserverlessSnapshot>`.
  RefTo<AwsRedshiftserverlessSnapshot> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `accounts_with_provisioned_restore_access` attribute.
  TfRef<List<String>> get accountsWithProvisionedRestoreAccess =>
      TfRef.attribute<List<String>>(
        this,
        'accounts_with_provisioned_restore_access',
      );

  /// Reference to `accounts_with_restore_access` attribute.
  TfRef<List<String>> get accountsWithRestoreAccess =>
      TfRef.attribute<List<String>>(this, 'accounts_with_restore_access');

  /// Reference to `admin_username` attribute.
  TfRef<String> get adminUsername =>
      TfRef.attribute<String>(this, 'admin_username');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `kms_key_id` attribute.
  TfRef<String> get kmsKeyId => TfRef.attribute<String>(this, 'kms_key_id');

  /// Reference to `namespace_arn` attribute.
  TfRef<String> get namespaceArn =>
      TfRef.attribute<String>(this, 'namespace_arn');

  /// Reference to `owner_account` attribute.
  TfRef<String> get ownerAccount =>
      TfRef.attribute<String>(this, 'owner_account');

  /// Reference to `namespace_name` attribute.
  TfRef<String> get namespaceName =>
      TfRef.attribute<String>(this, 'namespace_name');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `retention_period` attribute.
  TfRef<num> get retentionPeriod =>
      TfRef.attribute<num>(this, 'retention_period');

  /// Reference to `snapshot_name` attribute.
  TfRef<String> get snapshotName =>
      TfRef.attribute<String>(this, 'snapshot_name');
}
