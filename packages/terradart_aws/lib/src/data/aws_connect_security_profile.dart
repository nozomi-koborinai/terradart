// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../connect/aws_connect_instance.dart' show AwsConnectInstance;
import '../connect/aws_connect_security_profile.dart';

/// Sensitive field paths for `aws_connect_security_profile`.
const Set<String> _awsConnectSecurityProfileSensitive = <String>{};

/// Exactly one of `name`, `security_profile_id` on `data.aws_connect_security_profile`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.name(...)`.
sealed class DataConnectSecurityProfileLookup {
  const DataConnectSecurityProfileLookup();

  /// Sets `name`.
  const factory DataConnectSecurityProfileLookup.name(TfArg<String> name) =
      DataConnectSecurityProfileLookupName;

  /// Sets `security_profile_id`.
  const factory DataConnectSecurityProfileLookup.securityProfileId(
    TfArg<String> securityProfileId,
  ) = DataConnectSecurityProfileLookupSecurityProfileId;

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

/// The [DataConnectSecurityProfileLookup.name] choice: sets `name`.
final class DataConnectSecurityProfileLookupName
    extends DataConnectSecurityProfileLookup {
  const DataConnectSecurityProfileLookupName(this.name);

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

/// The [DataConnectSecurityProfileLookup.securityProfileId] choice: sets `security_profile_id`.
final class DataConnectSecurityProfileLookupSecurityProfileId
    extends DataConnectSecurityProfileLookup {
  const DataConnectSecurityProfileLookupSecurityProfileId(
    this.securityProfileId,
  );

  final TfArg<String> securityProfileId;

  @internal
  @override
  String get blockKey => 'security_profile_id';

  @internal
  @override
  Map<String, Object?> encode() => {
    'security_profile_id': securityProfileId.toTfJson(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'security_profile_id': securityProfileId,
  };
}

/// Factory wrapper for `aws_connect_security_profile`.
final class DataAwsConnectSecurityProfile extends Data {
  DataAwsConnectSecurityProfile(
    super.localName, {
    required RefTo<AwsConnectInstance> instanceId,
    required DataConnectSecurityProfileLookup lookup,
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

  static const String tfType = 'aws_connect_security_profile';

  @override
  Set<String> get sensitiveFields => _awsConnectSecurityProfileSensitive;

  /// A reference to the `aws_connect_security_profile` this data source reads, for
  /// arguments typed `RefTo<AwsConnectSecurityProfile>`.
  RefTo<AwsConnectSecurityProfile> get ref =>
      refAs<AwsConnectSecurityProfile>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `organization_resource_id` attribute.
  TfRef<String> get organizationResourceId =>
      TfRef.attribute<String>(this, 'organization_resource_id');

  /// Reference to `permissions` attribute.
  TfRef<List<String>> get permissions =>
      TfRef.attribute<List<String>>(this, 'permissions');

  /// Reference to `instance_id` attribute.
  TfRef<String> get instanceId => TfRef.attribute<String>(this, 'instance_id');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `security_profile_id` attribute.
  TfRef<String> get securityProfileId =>
      TfRef.attribute<String>(this, 'security_profile_id');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');
}
