// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../connect/aws_connect_instance.dart' show AwsConnectInstance;
import '../connect/aws_connect_routing_profile.dart';

/// Sensitive field paths for `aws_connect_routing_profile`.
const Set<String> _awsConnectRoutingProfileSensitive = <String>{};

/// Exactly one of `name`, `routing_profile_id` on `data.aws_connect_routing_profile`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.name(...)`.
sealed class DataConnectRoutingProfileLookup {
  const DataConnectRoutingProfileLookup();

  /// Sets `name`.
  const factory DataConnectRoutingProfileLookup.name(TfArg<String> name) =
      DataConnectRoutingProfileLookupName;

  /// Sets `routing_profile_id`.
  const factory DataConnectRoutingProfileLookup.routingProfileId(
    TfArg<String> routingProfileId,
  ) = DataConnectRoutingProfileLookupRoutingProfileId;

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

/// The [DataConnectRoutingProfileLookup.name] choice: sets `name`.
final class DataConnectRoutingProfileLookupName
    extends DataConnectRoutingProfileLookup {
  const DataConnectRoutingProfileLookupName(this.name);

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

/// The [DataConnectRoutingProfileLookup.routingProfileId] choice: sets `routing_profile_id`.
final class DataConnectRoutingProfileLookupRoutingProfileId
    extends DataConnectRoutingProfileLookup {
  const DataConnectRoutingProfileLookupRoutingProfileId(this.routingProfileId);

  final TfArg<String> routingProfileId;

  @internal
  @override
  String get blockKey => 'routing_profile_id';

  @internal
  @override
  Map<String, Object?> encode() => {
    'routing_profile_id': routingProfileId.toTfJson(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'routing_profile_id': routingProfileId,
  };
}

/// Factory wrapper for `aws_connect_routing_profile`.
final class DataAwsConnectRoutingProfile extends Data {
  DataAwsConnectRoutingProfile(
    super.localName, {
    required RefTo<AwsConnectInstance> instanceId,
    required DataConnectRoutingProfileLookup lookup,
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

  static const String tfType = 'aws_connect_routing_profile';

  @override
  Set<String> get sensitiveFields => _awsConnectRoutingProfileSensitive;

  /// A reference to the `aws_connect_routing_profile` this data source reads, for
  /// arguments typed `RefTo<AwsConnectRoutingProfile>`.
  RefTo<AwsConnectRoutingProfile> get ref => refAs<AwsConnectRoutingProfile>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `default_outbound_queue_id` attribute.
  TfRef<String> get defaultOutboundQueueId =>
      TfRef.attribute<String>(this, 'default_outbound_queue_id');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `media_concurrencies` attribute.
  TfRef<List<Map<String, Object?>>> get mediaConcurrencies =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'media_concurrencies');

  /// Reference to `queue_configs` attribute.
  TfRef<List<Map<String, Object?>>> get queueConfigs =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'queue_configs');

  /// Reference to `instance_id` attribute.
  TfRef<String> get instanceId => TfRef.attribute<String>(this, 'instance_id');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `routing_profile_id` attribute.
  TfRef<String> get routingProfileId =>
      TfRef.attribute<String>(this, 'routing_profile_id');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');
}
