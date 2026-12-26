// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../memorydb/aws_memorydb_user.dart' show AwsMemorydbUser;

/// Sensitive field paths for `aws_memorydb_acl`.
const Set<String> _awsMemorydbAclSensitive = <String>{};

/// At most one of `name`, `name_prefix` on `aws_memorydb_acl`: the provider rejects
/// more than one, so each variant sets one of them and a
/// null choice sets none.
///
/// Pick one with a dot shorthand: `.name(...)`.
sealed class MemorydbAclName {
  const MemorydbAclName();

  /// Sets `name`.
  const factory MemorydbAclName.name(TfArg<String> name) =
      MemorydbAclNameChoice;

  /// Sets `name_prefix`.
  const factory MemorydbAclName.namePrefix(TfArg<String> namePrefix) =
      MemorydbAclNamePrefix;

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

/// The [MemorydbAclName.name] choice: sets `name`.
final class MemorydbAclNameChoice extends MemorydbAclName {
  const MemorydbAclNameChoice(this.name);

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

/// The [MemorydbAclName.namePrefix] choice: sets `name_prefix`.
final class MemorydbAclNamePrefix extends MemorydbAclName {
  const MemorydbAclNamePrefix(this.namePrefix);

  final TfArg<String> namePrefix;

  @internal
  @override
  String get blockKey => 'name_prefix';

  @internal
  @override
  Map<String, Object?> encode() => {'name_prefix': namePrefix.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'name_prefix': namePrefix};
}

/// Factory wrapper for `aws_memorydb_acl`.
final class AwsMemorydbAcl extends Resource {
  AwsMemorydbAcl(
    super.localName, {
    MemorydbAclName? name,
    TfArg<String>? region,
    TfArg<Map<String, String>>? tags,
    TfArg<List<RefTo<AwsMemorydbUser>>>? userNames,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           ...?name?.argMap,
           'region': ?region,
           'tags': ?tags,
           'user_names': ?userNames?.encodeAs('id'),
         },
       );

  static const String tfType = 'aws_memorydb_acl';

  @override
  Set<String> get sensitiveFields => _awsMemorydbAclSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsMemorydbAcl>`.
  RefTo<AwsMemorydbAcl> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `minimum_engine_version` attribute.
  TfRef<String> get minimumEngineVersion =>
      TfRef.attribute<String>(this, 'minimum_engine_version');

  /// Reference to `name_prefix` attribute.
  TfRef<String> get namePrefix => TfRef.attribute<String>(this, 'name_prefix');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');

  /// Reference to `user_names` attribute.
  TfRef<List<String>> get userNames =>
      TfRef.attribute<List<String>>(this, 'user_names');
}
