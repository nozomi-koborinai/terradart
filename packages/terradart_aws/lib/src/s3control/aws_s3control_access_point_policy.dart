// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../s3/aws_s3_access_point.dart' show AwsS3AccessPoint;

/// Sensitive field paths for `aws_s3control_access_point_policy`.
const Set<String> _awsS3controlAccessPointPolicySensitive = <String>{};

/// Factory wrapper for `aws_s3control_access_point_policy`.
final class AwsS3controlAccessPointPolicy extends Resource {
  AwsS3controlAccessPointPolicy(
    super.localName, {
    required RefTo<AwsS3AccessPoint> accessPointArn,
    required TfArg<String> policy,
    TfArg<String>? region,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'access_point_arn': accessPointArn.encodeAs('arn'),
           'policy': policy,
           'region': ?region,
         },
       );

  static const String tfType = 'aws_s3control_access_point_policy';

  @override
  Set<String> get sensitiveFields => _awsS3controlAccessPointPolicySensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsS3controlAccessPointPolicy>`.
  RefTo<AwsS3controlAccessPointPolicy> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `has_public_access_policy` attribute.
  TfRef<bool> get hasPublicAccessPolicy =>
      TfRef.attribute<bool>(this, 'has_public_access_policy');

  /// Reference to `access_point_arn` attribute.
  TfRef<String> get accessPointArn =>
      TfRef.attribute<String>(this, 'access_point_arn');

  /// Reference to `policy` attribute.
  TfRef<String> get policy => TfRef.attribute<String>(this, 'policy');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
