// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../kinesisanalyticsv2/aws_kinesisanalyticsv2_application.dart'
    show AwsKinesisanalyticsv2Application;

/// Sensitive field paths for `aws_kinesisanalyticsv2_application_snapshot`.
const Set<String> _awsKinesisanalyticsv2ApplicationSnapshotSensitive =
    <String>{};

/// Factory wrapper for `aws_kinesisanalyticsv2_application_snapshot`.
final class AwsKinesisanalyticsv2ApplicationSnapshot extends Resource {
  AwsKinesisanalyticsv2ApplicationSnapshot(
    super.localName, {
    required RefTo<AwsKinesisanalyticsv2Application> applicationName,
    TfArg<String>? region,
    required TfArg<String> snapshotName,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'application_name': applicationName.encodeAs('name'),
           'region': ?region,
           'snapshot_name': snapshotName,
         },
       );

  static const String tfType = 'aws_kinesisanalyticsv2_application_snapshot';

  @override
  Set<String> get sensitiveFields =>
      _awsKinesisanalyticsv2ApplicationSnapshotSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsKinesisanalyticsv2ApplicationSnapshot>`.
  RefTo<AwsKinesisanalyticsv2ApplicationSnapshot> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `application_version_id` attribute.
  TfRef<num> get applicationVersionId =>
      TfRef.attribute<num>(this, 'application_version_id');

  /// Reference to `snapshot_creation_timestamp` attribute.
  TfRef<String> get snapshotCreationTimestamp =>
      TfRef.attribute<String>(this, 'snapshot_creation_timestamp');

  /// Reference to `application_name` attribute.
  TfRef<String> get applicationName =>
      TfRef.attribute<String>(this, 'application_name');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `snapshot_name` attribute.
  TfRef<String> get snapshotName =>
      TfRef.attribute<String>(this, 'snapshot_name');
}
