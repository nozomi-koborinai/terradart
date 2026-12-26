// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../ec2/aws_vpc_endpoint.dart' show AwsVpcEndpoint;
import '../ec2/aws_vpc_endpoint_service.dart' show AwsVpcEndpointService;
import '../sns/aws_sns_topic.dart' show AwsSnsTopic;

/// Sensitive field paths for `aws_vpc_endpoint_connection_notification`.
const Set<String> _awsVpcEndpointConnectionNotificationSensitive = <String>{};

/// Exactly one of `vpc_endpoint_id`, `vpc_endpoint_service_id` on `aws_vpc_endpoint_connection_notification`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.vpcEndpointId(...)`.
sealed class VpcEndpointConnectionNotificationVpcEndpoint {
  const VpcEndpointConnectionNotificationVpcEndpoint();

  /// Sets `vpc_endpoint_id`.
  const factory VpcEndpointConnectionNotificationVpcEndpoint.vpcEndpointId(
    RefTo<AwsVpcEndpoint> vpcEndpointId,
  ) = VpcEndpointConnectionNotificationVpcEndpointId;

  /// Sets `vpc_endpoint_service_id`.
  const factory VpcEndpointConnectionNotificationVpcEndpoint.vpcEndpointServiceId(
    RefTo<AwsVpcEndpointService> vpcEndpointServiceId,
  ) = VpcEndpointConnectionNotificationVpcEndpointServiceId;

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

/// The [VpcEndpointConnectionNotificationVpcEndpoint.vpcEndpointId] choice: sets `vpc_endpoint_id`.
final class VpcEndpointConnectionNotificationVpcEndpointId
    extends VpcEndpointConnectionNotificationVpcEndpoint {
  const VpcEndpointConnectionNotificationVpcEndpointId(this.vpcEndpointId);

  final RefTo<AwsVpcEndpoint> vpcEndpointId;

  @internal
  @override
  String get blockKey => 'vpc_endpoint_id';

  @internal
  @override
  Map<String, Object?> encode() => {
    'vpc_endpoint_id': vpcEndpointId.encodeAs('id').toTfJson(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'vpc_endpoint_id': vpcEndpointId.encodeAs('id'),
  };
}

/// The [VpcEndpointConnectionNotificationVpcEndpoint.vpcEndpointServiceId] choice: sets `vpc_endpoint_service_id`.
final class VpcEndpointConnectionNotificationVpcEndpointServiceId
    extends VpcEndpointConnectionNotificationVpcEndpoint {
  const VpcEndpointConnectionNotificationVpcEndpointServiceId(
    this.vpcEndpointServiceId,
  );

  final RefTo<AwsVpcEndpointService> vpcEndpointServiceId;

  @internal
  @override
  String get blockKey => 'vpc_endpoint_service_id';

  @internal
  @override
  Map<String, Object?> encode() => {
    'vpc_endpoint_service_id': vpcEndpointServiceId.encodeAs('id').toTfJson(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'vpc_endpoint_service_id': vpcEndpointServiceId.encodeAs('id'),
  };
}

/// Factory wrapper for `aws_vpc_endpoint_connection_notification`.
final class AwsVpcEndpointConnectionNotification extends Resource {
  AwsVpcEndpointConnectionNotification(
    super.localName, {
    required TfArg<List<String>> connectionEvents,
    required RefTo<AwsSnsTopic> connectionNotificationArn,
    TfArg<String>? region,
    required VpcEndpointConnectionNotificationVpcEndpoint vpcEndpoint,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'connection_events': connectionEvents,
           'connection_notification_arn': connectionNotificationArn.encodeAs(
             'arn',
           ),
           'region': ?region,
           ...vpcEndpoint.argMap,
         },
       );

  static const String tfType = 'aws_vpc_endpoint_connection_notification';

  @override
  Set<String> get sensitiveFields =>
      _awsVpcEndpointConnectionNotificationSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsVpcEndpointConnectionNotification>`.
  RefTo<AwsVpcEndpointConnectionNotification> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `notification_type` attribute.
  TfRef<String> get notificationType =>
      TfRef.attribute<String>(this, 'notification_type');

  /// Reference to `state` attribute.
  TfRef<String> get state => TfRef.attribute<String>(this, 'state');

  /// Reference to `connection_events` attribute.
  TfRef<List<String>> get connectionEvents =>
      TfRef.attribute<List<String>>(this, 'connection_events');

  /// Reference to `connection_notification_arn` attribute.
  TfRef<String> get connectionNotificationArn =>
      TfRef.attribute<String>(this, 'connection_notification_arn');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `vpc_endpoint_id` attribute.
  TfRef<String> get vpcEndpointId =>
      TfRef.attribute<String>(this, 'vpc_endpoint_id');

  /// Reference to `vpc_endpoint_service_id` attribute.
  TfRef<String> get vpcEndpointServiceId =>
      TfRef.attribute<String>(this, 'vpc_endpoint_service_id');
}
