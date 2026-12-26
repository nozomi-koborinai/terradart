// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../connect/aws_connect_hours_of_operation.dart'
    show AwsConnectHoursOfOperation;
import '../connect/aws_connect_instance.dart' show AwsConnectInstance;
import '../connect/aws_connect_quick_connect.dart' show AwsConnectQuickConnect;

/// Sensitive field paths for `aws_connect_queue`.
const Set<String> _awsConnectQueueSensitive = <String>{};

/// Connect Queue enum for `status`.
extension type const ConnectQueueStatus._(TfArg<String> _)
    implements TfArg<String> {
  ConnectQueueStatus.variable(String name) : this._(TfArg.variable(name));
  ConnectQueueStatus.expression(String template)
    : this._(TfArg.expression(template));
  const ConnectQueueStatus.arg(TfArg<String> arg) : this._(arg);

  static const enabled = ConnectQueueStatus._(TfArgLiteral('ENABLED'));
  static const disabled = ConnectQueueStatus._(TfArgLiteral('DISABLED'));

  static const List<ConnectQueueStatus> values = [enabled, disabled];
}

/// Typed helper for the `outbound_caller_config` block of
/// `aws_connect_queue` (derived from provider schema).
@immutable
final class ConnectQueueOutboundCallerConfig {
  const ConnectQueueOutboundCallerConfig({
    this.outboundCallerIdName,
    this.outboundCallerIdNumberId,
    this.outboundFlowId,
  });

  final TfArg<String>? outboundCallerIdName;

  final TfArg<String>? outboundCallerIdNumberId;

  final TfArg<String>? outboundFlowId;

  @internal
  Map<String, Object?> encode() => {
    'outbound_caller_id_name': ?outboundCallerIdName?.toTfJson(),
    'outbound_caller_id_number_id': ?outboundCallerIdNumberId?.toTfJson(),
    'outbound_flow_id': ?outboundFlowId?.toTfJson(),
  };
}

/// Factory wrapper for `aws_connect_queue`.
final class AwsConnectQueue extends Resource {
  AwsConnectQueue(
    super.localName, {
    TfArg<String>? description,
    required RefTo<AwsConnectHoursOfOperation> hoursOfOperationId,
    required RefTo<AwsConnectInstance> instanceId,
    TfArg<num>? maxContacts,
    required TfArg<String> name,
    TfArg<List<RefTo<AwsConnectQuickConnect>>>? quickConnectIds,
    TfArg<String>? region,
    ConnectQueueStatus? status,
    TfArg<Map<String, String>>? tags,
    ConnectQueueOutboundCallerConfig? outboundCallerConfig,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'description': ?description,
           'hours_of_operation_id': hoursOfOperationId.encodeAs(
             'hours_of_operation_id',
           ),
           'instance_id': instanceId.encodeAs('id'),
           'max_contacts': ?maxContacts,
           'name': name,
           'quick_connect_ids': ?quickConnectIds?.encodeAs('quick_connect_id'),
           'region': ?region,
           'status': ?status,
           'tags': ?tags,
           if (outboundCallerConfig != null)
             'outbound_caller_config': TfArg.literal(
               outboundCallerConfig.encode(),
             ),
         },
       );

  static const String tfType = 'aws_connect_queue';

  @override
  Set<String> get sensitiveFields => _awsConnectQueueSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsConnectQueue>`.
  RefTo<AwsConnectQueue> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `queue_id` attribute.
  TfRef<String> get queueId => TfRef.attribute<String>(this, 'queue_id');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `hours_of_operation_id` attribute.
  TfRef<String> get hoursOfOperationId =>
      TfRef.attribute<String>(this, 'hours_of_operation_id');

  /// Reference to `instance_id` attribute.
  TfRef<String> get instanceId => TfRef.attribute<String>(this, 'instance_id');

  /// Reference to `max_contacts` attribute.
  TfRef<num> get maxContacts => TfRef.attribute<num>(this, 'max_contacts');

  /// Reference to `quick_connect_ids` attribute.
  TfRef<List<String>> get quickConnectIds =>
      TfRef.attribute<List<String>>(this, 'quick_connect_ids');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `status` attribute.
  TfRef<String> get status => TfRef.attribute<String>(this, 'status');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');
}
