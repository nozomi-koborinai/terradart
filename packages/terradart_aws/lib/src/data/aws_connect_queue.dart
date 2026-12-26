// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../connect/aws_connect_instance.dart' show AwsConnectInstance;
import '../connect/aws_connect_queue.dart';

/// Sensitive field paths for `aws_connect_queue`.
const Set<String> _awsConnectQueueSensitive = <String>{};

/// Exactly one of `name`, `queue_id` on `data.aws_connect_queue`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.name(...)`.
sealed class DataConnectQueueLookup {
  const DataConnectQueueLookup();

  /// Sets `name`.
  const factory DataConnectQueueLookup.name(TfArg<String> name) =
      DataConnectQueueLookupName;

  /// Sets `queue_id`.
  const factory DataConnectQueueLookup.queueId(TfArg<String> queueId) =
      DataConnectQueueLookupQueueId;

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

/// The [DataConnectQueueLookup.name] choice: sets `name`.
final class DataConnectQueueLookupName extends DataConnectQueueLookup {
  const DataConnectQueueLookupName(this.name);

  final TfArg<String> name;

  @internal
  @override
  String get blockKey => 'name';

  @internal
  @override
  Map<String, Object?> encode() => {'name': name.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'name': name};
}

/// The [DataConnectQueueLookup.queueId] choice: sets `queue_id`.
final class DataConnectQueueLookupQueueId extends DataConnectQueueLookup {
  const DataConnectQueueLookupQueueId(this.queueId);

  final TfArg<String> queueId;

  @internal
  @override
  String get blockKey => 'queue_id';

  @internal
  @override
  Map<String, Object?> encode() => {'queue_id': queueId.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'queue_id': queueId};
}

/// Factory wrapper for `aws_connect_queue`.
final class DataAwsConnectQueue extends Data {
  DataAwsConnectQueue(
    super.localName, {
    required RefTo<AwsConnectInstance> instanceId,
    required DataConnectQueueLookup lookup,
    TfArg<String>? region,
    TfArg<Map<String, String>>? tags,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'instance_id': instanceId.encodeAs('id'),
           ...lookup.argMap,
           'region': ?region,
           'tags': ?tags,
         },
       );

  static const String tfType = 'aws_connect_queue';

  @override
  Set<String> get sensitiveFields => _awsConnectQueueSensitive;

  /// A reference to the `aws_connect_queue` this data source reads, for
  /// arguments typed `RefTo<AwsConnectQueue>`.
  RefTo<AwsConnectQueue> get ref => refAs<AwsConnectQueue>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `hours_of_operation_id` attribute.
  TfRef<String> get hoursOfOperationId =>
      TfRef.attribute<String>(this, 'hours_of_operation_id');

  /// Reference to `max_contacts` attribute.
  TfRef<num> get maxContacts => TfRef.attribute<num>(this, 'max_contacts');

  /// Reference to `outbound_caller_config` attribute.
  TfRef<List<Map<String, Object?>>> get outboundCallerConfig =>
      TfRef.attribute<List<Map<String, Object?>>>(
        this,
        'outbound_caller_config',
      );

  /// Reference to `status` attribute.
  TfRef<String> get status => TfRef.attribute<String>(this, 'status');

  /// Reference to `instance_id` attribute.
  TfRef<String> get instanceId => TfRef.attribute<String>(this, 'instance_id');

  /// Reference to `queue_id` attribute.
  TfRef<String> get queueId => TfRef.attribute<String>(this, 'queue_id');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');
}
