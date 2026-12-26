// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;
import '../user/cloudflare_user_group.dart';

/// Sensitive field paths for `cloudflare_user_group`.
const Set<String> _cloudflareUserGroupSensitive = <String>{};

/// Exactly one of `user_group_id`, `filter` on `data.cloudflare_user_group`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.userGroupId(...)`.
sealed class DataUserGroupLookup {
  const DataUserGroupLookup();

  /// Sets `user_group_id`.
  const factory DataUserGroupLookup.userGroupId(TfArg<String> userGroupId) =
      DataUserGroupLookupUserGroupId;

  /// Sets `filter`.
  const factory DataUserGroupLookup.filter(DataUserGroupFilter filter) =
      DataUserGroupLookupFilter;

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

/// The [DataUserGroupLookup.userGroupId] choice: sets `user_group_id`.
final class DataUserGroupLookupUserGroupId extends DataUserGroupLookup {
  const DataUserGroupLookupUserGroupId(this.userGroupId);

  final TfArg<String> userGroupId;

  @internal
  @override
  String get blockKey => 'user_group_id';

  @internal
  @override
  Map<String, Object?> encode() => {'user_group_id': userGroupId.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'user_group_id': userGroupId};
}

/// The [DataUserGroupLookup.filter] choice: sets `filter`.
final class DataUserGroupLookupFilter extends DataUserGroupLookup {
  const DataUserGroupLookupFilter(this.filter);

  final DataUserGroupFilter filter;

  @internal
  @override
  String get blockKey => 'filter';

  @internal
  @override
  Map<String, Object?> encode() => {'filter': filter.encode()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'filter': TfArg.literal(filter.encode()),
  };
}

/// Typed helper for the `filter` block of
/// `cloudflare_user_group` (derived from provider schema).
@immutable
final class DataUserGroupFilter {
  const DataUserGroupFilter({
    this.direction,
    this.fuzzyName,
    this.id,
    this.name,
  });

  final DataUserGroupDirection? direction;

  final TfArg<String>? fuzzyName;

  final TfArg<String>? id;

  final TfArg<String>? name;

  @internal
  Map<String, Object?> encode() => {
    'direction': ?direction?.toTfJson(),
    'fuzzy_name': ?fuzzyName?.toTfJson(),
    'id': ?id?.toTfJson(),
    'name': ?name?.toTfJson(),
  };
}

/// `direction` — derived from the provider schema description.
extension type const DataUserGroupDirection._(TfArg<String> _)
    implements TfArg<String> {
  DataUserGroupDirection.variable(String name) : this._(TfArg.variable(name));
  DataUserGroupDirection.expression(String template)
    : this._(TfArg.expression(template));
  const DataUserGroupDirection.arg(TfArg<String> arg) : this._(arg);

  static const asc = DataUserGroupDirection._(TfArgLiteral('asc'));
  static const desc = DataUserGroupDirection._(TfArgLiteral('desc'));

  static const List<DataUserGroupDirection> values = [asc, desc];
}

/// Factory wrapper for `cloudflare_user_group`.
///
/// Accepted Permissions
///
/// - `Account Settings Read` - `Account Settings Write` - `SCIM Provisioning`
final class DataCloudflareUserGroup extends Data {
  DataCloudflareUserGroup(
    super.localName, {
    required RefTo<CloudflareAccount> accountId,
    required DataUserGroupLookup lookup,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {'account_id': accountId.encodeAs('id'), ...lookup.argMap},
       );

  static const String tfType = 'cloudflare_user_group';

  @override
  Set<String> get sensitiveFields => _cloudflareUserGroupSensitive;

  /// A reference to the `cloudflare_user_group` this data source reads, for
  /// arguments typed `RefTo<CloudflareUserGroup>`.
  RefTo<CloudflareUserGroup> get ref => refAs<CloudflareUserGroup>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `created_on` attribute.
  TfRef<String> get createdOn => TfRef.attribute<String>(this, 'created_on');

  /// Reference to `modified_on` attribute.
  TfRef<String> get modifiedOn => TfRef.attribute<String>(this, 'modified_on');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `user_group_id` attribute.
  TfRef<String> get userGroupId =>
      TfRef.attribute<String>(this, 'user_group_id');
}
