// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../mq/aws_mq_broker.dart';

/// Sensitive field paths for `aws_mq_broker`.
const Set<String> _awsMqBrokerSensitive = <String>{};

/// At most one of `broker_id`, `broker_name` on `data.aws_mq_broker`: the provider rejects
/// more than one, so each variant sets one of them and a
/// null choice sets none.
///
/// Pick one with a dot shorthand: `.brokerId(...)`.
sealed class DataMqBrokerLookup {
  const DataMqBrokerLookup();

  /// Sets `broker_id`.
  const factory DataMqBrokerLookup.brokerId(TfArg<String> brokerId) =
      DataMqBrokerLookupBrokerId;

  /// Sets `broker_name`.
  const factory DataMqBrokerLookup.brokerName(TfArg<String> brokerName) =
      DataMqBrokerLookupBrokerName;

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

/// The [DataMqBrokerLookup.brokerId] choice: sets `broker_id`.
final class DataMqBrokerLookupBrokerId extends DataMqBrokerLookup {
  const DataMqBrokerLookupBrokerId(this.brokerId);

  final TfArg<String> brokerId;

  @internal
  @override
  String get blockKey => 'broker_id';

  @internal
  @override
  Map<String, Object?> encode() => {'broker_id': brokerId.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'broker_id': brokerId};
}

/// The [DataMqBrokerLookup.brokerName] choice: sets `broker_name`.
final class DataMqBrokerLookupBrokerName extends DataMqBrokerLookup {
  const DataMqBrokerLookupBrokerName(this.brokerName);

  final TfArg<String> brokerName;

  @internal
  @override
  String get blockKey => 'broker_name';

  @internal
  @override
  Map<String, Object?> encode() => {'broker_name': brokerName.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'broker_name': brokerName};
}

/// Factory wrapper for `aws_mq_broker`.
final class DataAwsMqBroker extends Data {
  DataAwsMqBroker(
    super.localName, {
    DataMqBrokerLookup? lookup,
    TfArg<String>? region,
    TfArg<Map<String, String>>? tags,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {...?lookup?.argMap, 'region': ?region, 'tags': ?tags},
       );

  static const String tfType = 'aws_mq_broker';

  @override
  Set<String> get sensitiveFields => _awsMqBrokerSensitive;

  /// A reference to the `aws_mq_broker` this data source reads, for
  /// arguments typed `RefTo<AwsMqBroker>`.
  RefTo<AwsMqBroker> get ref => refAs<AwsMqBroker>();

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `authentication_strategy` attribute.
  TfRef<String> get authenticationStrategy =>
      TfRef.attribute<String>(this, 'authentication_strategy');

  /// Reference to `auto_minor_version_upgrade` attribute.
  TfRef<bool> get autoMinorVersionUpgrade =>
      TfRef.attribute<bool>(this, 'auto_minor_version_upgrade');

  /// Reference to `configuration` attribute.
  TfRef<List<Map<String, Object?>>> get configuration =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'configuration');

  /// Reference to `deployment_mode` attribute.
  TfRef<String> get deploymentMode =>
      TfRef.attribute<String>(this, 'deployment_mode');

  /// Reference to `encryption_options` attribute.
  TfRef<List<Map<String, Object?>>> get encryptionOptions =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'encryption_options');

  /// Reference to `engine_type` attribute.
  TfRef<String> get engineType => TfRef.attribute<String>(this, 'engine_type');

  /// Reference to `engine_version` attribute.
  TfRef<String> get engineVersion =>
      TfRef.attribute<String>(this, 'engine_version');

  /// Reference to `host_instance_type` attribute.
  TfRef<String> get hostInstanceType =>
      TfRef.attribute<String>(this, 'host_instance_type');

  /// Reference to `instances` attribute.
  TfRef<List<Map<String, Object?>>> get instances =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'instances');

  /// Reference to `ldap_server_metadata` attribute.
  TfRef<List<Map<String, Object?>>> get ldapServerMetadata =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'ldap_server_metadata');

  /// Reference to `logs` attribute.
  TfRef<List<Map<String, Object?>>> get logs =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'logs');

  /// Reference to `maintenance_window_start_time` attribute.
  TfRef<List<Map<String, Object?>>> get maintenanceWindowStartTime =>
      TfRef.attribute<List<Map<String, Object?>>>(
        this,
        'maintenance_window_start_time',
      );

  /// Reference to `publicly_accessible` attribute.
  TfRef<bool> get publiclyAccessible =>
      TfRef.attribute<bool>(this, 'publicly_accessible');

  /// Reference to `resource_share_arns` attribute.
  TfRef<List<String>> get resourceShareArns =>
      TfRef.attribute<List<String>>(this, 'resource_share_arns');

  /// Reference to `security_groups` attribute.
  TfRef<List<String>> get securityGroups =>
      TfRef.attribute<List<String>>(this, 'security_groups');

  /// Reference to `shared_resources` attribute.
  TfRef<List<Map<String, Object?>>> get sharedResources =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'shared_resources');

  /// Reference to `storage_type` attribute.
  TfRef<String> get storageType =>
      TfRef.attribute<String>(this, 'storage_type');

  /// Reference to `subnet_ids` attribute.
  TfRef<List<String>> get subnetIds =>
      TfRef.attribute<List<String>>(this, 'subnet_ids');

  /// Reference to `user` attribute.
  TfRef<List<Map<String, Object?>>> get user =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'user');

  /// Reference to `broker_id` attribute.
  TfRef<String> get brokerId => TfRef.attribute<String>(this, 'broker_id');

  /// Reference to `broker_name` attribute.
  TfRef<String> get brokerName => TfRef.attribute<String>(this, 'broker_name');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');
}
