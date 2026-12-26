// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../finspace/aws_finspace_kx_environment.dart'
    show AwsFinspaceKxEnvironment;

/// Sensitive field paths for `aws_finspace_kx_scaling_group`.
const Set<String> _awsFinspaceKxScalingGroupSensitive = <String>{};

/// Factory wrapper for `aws_finspace_kx_scaling_group`.
final class AwsFinspaceKxScalingGroup extends Resource {
  AwsFinspaceKxScalingGroup(
    super.localName, {
    required TfArg<String> availabilityZoneId,
    required RefTo<AwsFinspaceKxEnvironment> environmentId,
    required TfArg<String> hostType,
    required TfArg<String> name,
    TfArg<String>? region,
    TfArg<Map<String, String>>? tags,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'availability_zone_id': availabilityZoneId,
           'environment_id': environmentId.encodeAs('id'),
           'host_type': hostType,
           'name': name,
           'region': ?region,
           'tags': ?tags,
         },
       );

  static const String tfType = 'aws_finspace_kx_scaling_group';

  @override
  Set<String> get sensitiveFields => _awsFinspaceKxScalingGroupSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsFinspaceKxScalingGroup>`.
  RefTo<AwsFinspaceKxScalingGroup> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `clusters` attribute.
  TfRef<List<String>> get clusters =>
      TfRef.attribute<List<String>>(this, 'clusters');

  /// Reference to `created_timestamp` attribute.
  TfRef<String> get createdTimestamp =>
      TfRef.attribute<String>(this, 'created_timestamp');

  /// Reference to `last_modified_timestamp` attribute.
  TfRef<String> get lastModifiedTimestamp =>
      TfRef.attribute<String>(this, 'last_modified_timestamp');

  /// Reference to `status` attribute.
  TfRef<String> get status => TfRef.attribute<String>(this, 'status');

  /// Reference to `status_reason` attribute.
  TfRef<String> get statusReason =>
      TfRef.attribute<String>(this, 'status_reason');

  /// Reference to `availability_zone_id` attribute.
  TfRef<String> get availabilityZoneId =>
      TfRef.attribute<String>(this, 'availability_zone_id');

  /// Reference to `environment_id` attribute.
  TfRef<String> get environmentId =>
      TfRef.attribute<String>(this, 'environment_id');

  /// Reference to `host_type` attribute.
  TfRef<String> get hostType => TfRef.attribute<String>(this, 'host_type');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');
}
