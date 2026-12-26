// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../ec2/aws_ebs_snapshot.dart' show AwsEbsSnapshot;

/// Sensitive field paths for `aws_ebs_fast_snapshot_restore`.
const Set<String> _awsEbsFastSnapshotRestoreSensitive = <String>{};

/// Factory wrapper for `aws_ebs_fast_snapshot_restore`.
final class AwsEbsFastSnapshotRestore extends Resource {
  AwsEbsFastSnapshotRestore(
    super.localName, {
    required TfArg<String> availabilityZone,
    TfArg<String>? region,
    required RefTo<AwsEbsSnapshot> snapshotId,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'availability_zone': availabilityZone,
           'region': ?region,
           'snapshot_id': snapshotId.encodeAs('id'),
         },
       );

  static const String tfType = 'aws_ebs_fast_snapshot_restore';

  @override
  Set<String> get sensitiveFields => _awsEbsFastSnapshotRestoreSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsEbsFastSnapshotRestore>`.
  RefTo<AwsEbsFastSnapshotRestore> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `state` attribute.
  TfRef<String> get state => TfRef.attribute<String>(this, 'state');

  /// Reference to `availability_zone` attribute.
  TfRef<String> get availabilityZone =>
      TfRef.attribute<String>(this, 'availability_zone');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `snapshot_id` attribute.
  TfRef<String> get snapshotId => TfRef.attribute<String>(this, 'snapshot_id');
}
