// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../connect/aws_connect_instance.dart';

/// Sensitive field paths for `aws_connect_instance`.
const Set<String> _awsConnectInstanceSensitive = <String>{};

/// Exactly one of `instance_alias`, `instance_id` on `data.aws_connect_instance`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.instanceAlias(...)`.
sealed class DataConnectInstanceLookup {
  const DataConnectInstanceLookup();

  /// Sets `instance_alias`.
  const factory DataConnectInstanceLookup.instanceAlias(
    TfArg<String> instanceAlias,
  ) = DataConnectInstanceLookupInstanceAlias;

  /// Sets `instance_id`.
  const factory DataConnectInstanceLookup.instanceId(TfArg<String> instanceId) =
      DataConnectInstanceLookupInstanceId;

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

/// The [DataConnectInstanceLookup.instanceAlias] choice: sets `instance_alias`.
final class DataConnectInstanceLookupInstanceAlias
    extends DataConnectInstanceLookup {
  const DataConnectInstanceLookupInstanceAlias(this.instanceAlias);

  final TfArg<String> instanceAlias;

  @internal
  @override
  String get blockKey => 'instance_alias';

  @internal
  @override
  Map<String, Object?> encode() => {'instance_alias': instanceAlias.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'instance_alias': instanceAlias};
}

/// The [DataConnectInstanceLookup.instanceId] choice: sets `instance_id`.
final class DataConnectInstanceLookupInstanceId
    extends DataConnectInstanceLookup {
  const DataConnectInstanceLookupInstanceId(this.instanceId);

  final TfArg<String> instanceId;

  @internal
  @override
  String get blockKey => 'instance_id';

  @internal
  @override
  Map<String, Object?> encode() => {'instance_id': instanceId.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'instance_id': instanceId};
}

/// Factory wrapper for `aws_connect_instance`.
final class DataAwsConnectInstance extends Data {
  DataAwsConnectInstance(
    super.localName, {
    required DataConnectInstanceLookup lookup,
    TfArg<String>? region,
    TfArg<Map<String, String>>? tags,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {...lookup.argMap, 'region': ?region, 'tags': ?tags},
       );

  static const String tfType = 'aws_connect_instance';

  @override
  Set<String> get sensitiveFields => _awsConnectInstanceSensitive;

  /// A reference to the `aws_connect_instance` this data source reads, for
  /// arguments typed `RefTo<AwsConnectInstance>`.
  RefTo<AwsConnectInstance> get ref => refAs<AwsConnectInstance>();

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `auto_resolve_best_voices_enabled` attribute.
  TfRef<bool> get autoResolveBestVoicesEnabled =>
      TfRef.attribute<bool>(this, 'auto_resolve_best_voices_enabled');

  /// Reference to `contact_flow_logs_enabled` attribute.
  TfRef<bool> get contactFlowLogsEnabled =>
      TfRef.attribute<bool>(this, 'contact_flow_logs_enabled');

  /// Reference to `contact_lens_enabled` attribute.
  TfRef<bool> get contactLensEnabled =>
      TfRef.attribute<bool>(this, 'contact_lens_enabled');

  /// Reference to `created_time` attribute.
  TfRef<String> get createdTime =>
      TfRef.attribute<String>(this, 'created_time');

  /// Reference to `early_media_enabled` attribute.
  TfRef<bool> get earlyMediaEnabled =>
      TfRef.attribute<bool>(this, 'early_media_enabled');

  /// Reference to `identity_management_type` attribute.
  TfRef<String> get identityManagementType =>
      TfRef.attribute<String>(this, 'identity_management_type');

  /// Reference to `inbound_calls_enabled` attribute.
  TfRef<bool> get inboundCallsEnabled =>
      TfRef.attribute<bool>(this, 'inbound_calls_enabled');

  /// Reference to `multi_party_conference_enabled` attribute.
  TfRef<bool> get multiPartyConferenceEnabled =>
      TfRef.attribute<bool>(this, 'multi_party_conference_enabled');

  /// Reference to `outbound_calls_enabled` attribute.
  TfRef<bool> get outboundCallsEnabled =>
      TfRef.attribute<bool>(this, 'outbound_calls_enabled');

  /// Reference to `service_role` attribute.
  TfRef<String> get serviceRole =>
      TfRef.attribute<String>(this, 'service_role');

  /// Reference to `status` attribute.
  TfRef<String> get status => TfRef.attribute<String>(this, 'status');

  /// Reference to `instance_alias` attribute.
  TfRef<String> get instanceAlias =>
      TfRef.attribute<String>(this, 'instance_alias');

  /// Reference to `instance_id` attribute.
  TfRef<String> get instanceId => TfRef.attribute<String>(this, 'instance_id');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');
}
