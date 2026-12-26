// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../connect/aws_connect_instance.dart' show AwsConnectInstance;
import '../connect/aws_connect_user.dart';

/// Sensitive field paths for `aws_connect_user`.
const Set<String> _awsConnectUserSensitive = <String>{};

/// Exactly one of `name`, `user_id` on `data.aws_connect_user`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.name(...)`.
sealed class DataConnectUserLookup {
  const DataConnectUserLookup();

  /// Sets `name`.
  const factory DataConnectUserLookup.name(TfArg<String> name) =
      DataConnectUserLookupName;

  /// Sets `user_id`.
  const factory DataConnectUserLookup.userId(TfArg<String> userId) =
      DataConnectUserLookupUserId;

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

/// The [DataConnectUserLookup.name] choice: sets `name`.
final class DataConnectUserLookupName extends DataConnectUserLookup {
  const DataConnectUserLookupName(this.name);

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

/// The [DataConnectUserLookup.userId] choice: sets `user_id`.
final class DataConnectUserLookupUserId extends DataConnectUserLookup {
  const DataConnectUserLookupUserId(this.userId);

  final TfArg<String> userId;

  @internal
  @override
  String get blockKey => 'user_id';

  @internal
  @override
  Map<String, Object?> encode() => {'user_id': userId.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'user_id': userId};
}

/// Factory wrapper for `aws_connect_user`.
final class DataAwsConnectUser extends Data {
  DataAwsConnectUser(
    super.localName, {
    required RefTo<AwsConnectInstance> instanceId,
    required DataConnectUserLookup lookup,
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

  static const String tfType = 'aws_connect_user';

  @override
  Set<String> get sensitiveFields => _awsConnectUserSensitive;

  /// A reference to the `aws_connect_user` this data source reads, for
  /// arguments typed `RefTo<AwsConnectUser>`.
  RefTo<AwsConnectUser> get ref => refAs<AwsConnectUser>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `directory_user_id` attribute.
  TfRef<String> get directoryUserId =>
      TfRef.attribute<String>(this, 'directory_user_id');

  /// Reference to `hierarchy_group_id` attribute.
  TfRef<String> get hierarchyGroupId =>
      TfRef.attribute<String>(this, 'hierarchy_group_id');

  /// Reference to `identity_info` attribute.
  TfRef<List<Map<String, Object?>>> get identityInfo =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'identity_info');

  /// Reference to `phone_config` attribute.
  TfRef<List<Map<String, Object?>>> get phoneConfig =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'phone_config');

  /// Reference to `routing_profile_id` attribute.
  TfRef<String> get routingProfileId =>
      TfRef.attribute<String>(this, 'routing_profile_id');

  /// Reference to `security_profile_ids` attribute.
  TfRef<List<String>> get securityProfileIds =>
      TfRef.attribute<List<String>>(this, 'security_profile_ids');

  /// Reference to `instance_id` attribute.
  TfRef<String> get instanceId => TfRef.attribute<String>(this, 'instance_id');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');

  /// Reference to `user_id` attribute.
  TfRef<String> get userId => TfRef.attribute<String>(this, 'user_id');
}
