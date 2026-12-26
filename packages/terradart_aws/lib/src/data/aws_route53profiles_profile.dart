// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../route53profiles/aws_route53profiles_profile.dart';

/// Sensitive field paths for `aws_route53profiles_profile`.
const Set<String> _awsRoute53profilesProfileSensitive = <String>{};

/// Exactly one of `id`, `name` on `data.aws_route53profiles_profile`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.id(...)`.
sealed class DataRoute53profilesProfileLookup {
  const DataRoute53profilesProfileLookup();

  /// Sets `id`.
  const factory DataRoute53profilesProfileLookup.id(TfArg<String> id) =
      DataRoute53profilesProfileLookupId;

  /// Sets `name`.
  const factory DataRoute53profilesProfileLookup.name(TfArg<String> name) =
      DataRoute53profilesProfileLookupName;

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

/// The [DataRoute53profilesProfileLookup.id] choice: sets `id`.
final class DataRoute53profilesProfileLookupId
    extends DataRoute53profilesProfileLookup {
  const DataRoute53profilesProfileLookupId(this.id);

  final TfArg<String> id;

  @internal
  @override
  String get blockKey => 'id';

  @internal
  @override
  Map<String, Object?> encode() => {'id': id.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'id': id};
}

/// The [DataRoute53profilesProfileLookup.name] choice: sets `name`.
final class DataRoute53profilesProfileLookupName
    extends DataRoute53profilesProfileLookup {
  const DataRoute53profilesProfileLookupName(this.name);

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

/// Factory wrapper for `aws_route53profiles_profile`.
final class DataAwsRoute53profilesProfile extends Data {
  DataAwsRoute53profilesProfile(
    super.localName, {
    required DataRoute53profilesProfileLookup lookup,
    TfArg<String>? region,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {...lookup.argMap, 'region': ?region},
       );

  static const String tfType = 'aws_route53profiles_profile';

  @override
  Set<String> get sensitiveFields => _awsRoute53profilesProfileSensitive;

  /// A reference to the `aws_route53profiles_profile` this data source reads, for
  /// arguments typed `RefTo<AwsRoute53profilesProfile>`.
  RefTo<AwsRoute53profilesProfile> get ref =>
      refAs<AwsRoute53profilesProfile>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `owner_id` attribute.
  TfRef<String> get ownerId => TfRef.attribute<String>(this, 'owner_id');

  /// Reference to `share_status` attribute.
  TfRef<String> get shareStatus =>
      TfRef.attribute<String>(this, 'share_status');

  /// Reference to `status` attribute.
  TfRef<String> get status => TfRef.attribute<String>(this, 'status');

  /// Reference to `status_message` attribute.
  TfRef<String> get statusMessage =>
      TfRef.attribute<String>(this, 'status_message');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
