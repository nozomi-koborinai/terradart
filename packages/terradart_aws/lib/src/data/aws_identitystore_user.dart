// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../identitystore/aws_identitystore_user.dart';

/// Sensitive field paths for `aws_identitystore_user`.
const Set<String> _awsIdentitystoreUserSensitive = <String>{};

/// Exactly one of `alternate_identifier`, `user_id` on `data.aws_identitystore_user`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.alternateIdentifier(...)`.
sealed class DataIdentitystoreUserLookup {
  const DataIdentitystoreUserLookup();

  /// Sets `alternate_identifier`.
  const factory DataIdentitystoreUserLookup.alternateIdentifier(
    DataIdentitystoreUserAlternateIdentifier alternateIdentifier,
  ) = DataIdentitystoreUserLookupAlternateIdentifier;

  /// Sets `user_id`.
  const factory DataIdentitystoreUserLookup.userId(TfArg<String> userId) =
      DataIdentitystoreUserLookupUserId;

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

/// The [DataIdentitystoreUserLookup.alternateIdentifier] choice: sets `alternate_identifier`.
final class DataIdentitystoreUserLookupAlternateIdentifier
    extends DataIdentitystoreUserLookup {
  const DataIdentitystoreUserLookupAlternateIdentifier(
    this.alternateIdentifier,
  );

  final DataIdentitystoreUserAlternateIdentifier alternateIdentifier;

  @internal
  @override
  String get blockKey => 'alternate_identifier';

  @internal
  @override
  Map<String, Object?> encode() => {
    'alternate_identifier': alternateIdentifier.encode(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'alternate_identifier': TfArg.literal(alternateIdentifier.encode()),
  };
}

/// The [DataIdentitystoreUserLookup.userId] choice: sets `user_id`.
final class DataIdentitystoreUserLookupUserId
    extends DataIdentitystoreUserLookup {
  const DataIdentitystoreUserLookupUserId(this.userId);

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

/// Exactly one of `external_id`, `unique_attribute` on the `alternate_identifier` block of `aws_identitystore_user`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.externalId(...)`.
sealed class DataIdentitystoreUserAlternateIdentifier {
  const DataIdentitystoreUserAlternateIdentifier();

  /// Sets `external_id`.
  const factory DataIdentitystoreUserAlternateIdentifier.externalId(
    DataIdentitystoreUserExternalId externalId,
  ) = DataIdentitystoreUserAlternateIdentifierExternalId;

  /// Sets `unique_attribute`.
  const factory DataIdentitystoreUserAlternateIdentifier.uniqueAttribute(
    DataIdentitystoreUserUniqueAttribute uniqueAttribute,
  ) = DataIdentitystoreUserAlternateIdentifierUniqueAttribute;

  /// The Terraform argument this choice sets.
  @internal
  String get blockKey;

  @internal
  Map<String, Object?> encode();
}

/// The [DataIdentitystoreUserAlternateIdentifier.externalId] choice: sets `external_id`.
final class DataIdentitystoreUserAlternateIdentifierExternalId
    extends DataIdentitystoreUserAlternateIdentifier {
  const DataIdentitystoreUserAlternateIdentifierExternalId(this.externalId);

  final DataIdentitystoreUserExternalId externalId;

  @internal
  @override
  String get blockKey => 'external_id';

  @internal
  @override
  Map<String, Object?> encode() => {'external_id': externalId.encode()};
}

/// The [DataIdentitystoreUserAlternateIdentifier.uniqueAttribute] choice: sets `unique_attribute`.
final class DataIdentitystoreUserAlternateIdentifierUniqueAttribute
    extends DataIdentitystoreUserAlternateIdentifier {
  const DataIdentitystoreUserAlternateIdentifierUniqueAttribute(
    this.uniqueAttribute,
  );

  final DataIdentitystoreUserUniqueAttribute uniqueAttribute;

  @internal
  @override
  String get blockKey => 'unique_attribute';

  @internal
  @override
  Map<String, Object?> encode() => {
    'unique_attribute': uniqueAttribute.encode(),
  };
}

/// Typed helper for the `alternate_identifier.external_id` block of
/// `aws_identitystore_user` (derived from provider schema).
@immutable
final class DataIdentitystoreUserExternalId {
  const DataIdentitystoreUserExternalId({
    required this.id,
    required this.issuer,
  });

  final TfArg<String> id;

  final TfArg<String> issuer;

  @internal
  Map<String, Object?> encode() => {
    'id': id.toTfJson(),
    'issuer': issuer.toTfJson(),
  };
}

/// Typed helper for the `alternate_identifier.unique_attribute` block of
/// `aws_identitystore_user` (derived from provider schema).
@immutable
final class DataIdentitystoreUserUniqueAttribute {
  const DataIdentitystoreUserUniqueAttribute({
    required this.attributePath,
    required this.attributeValue,
  });

  final TfArg<String> attributePath;

  final TfArg<String> attributeValue;

  @internal
  Map<String, Object?> encode() => {
    'attribute_path': attributePath.toTfJson(),
    'attribute_value': attributeValue.toTfJson(),
  };
}

/// Factory wrapper for `aws_identitystore_user`.
final class DataAwsIdentitystoreUser extends Data {
  DataAwsIdentitystoreUser(
    super.localName, {
    required TfArg<String> identityStoreId,
    TfArg<String>? region,
    required DataIdentitystoreUserLookup lookup,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'identity_store_id': identityStoreId,
           'region': ?region,
           ...lookup.argMap,
         },
       );

  static const String tfType = 'aws_identitystore_user';

  @override
  Set<String> get sensitiveFields => _awsIdentitystoreUserSensitive;

  /// A reference to the `aws_identitystore_user` this data source reads, for
  /// arguments typed `RefTo<AwsIdentitystoreUser>`.
  RefTo<AwsIdentitystoreUser> get ref => refAs<AwsIdentitystoreUser>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `addresses` attribute.
  TfRef<List<Map<String, Object?>>> get addresses =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'addresses');

  /// Reference to `display_name` attribute.
  TfRef<String> get displayName =>
      TfRef.attribute<String>(this, 'display_name');

  /// Reference to `emails` attribute.
  TfRef<List<Map<String, Object?>>> get emails =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'emails');

  /// Reference to `external_ids` attribute.
  TfRef<List<Map<String, Object?>>> get externalIds =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'external_ids');

  /// Reference to `locale` attribute.
  TfRef<String> get locale => TfRef.attribute<String>(this, 'locale');

  /// Reference to `nickname` attribute.
  TfRef<String> get nickname => TfRef.attribute<String>(this, 'nickname');

  /// Reference to `phone_numbers` attribute.
  TfRef<List<Map<String, Object?>>> get phoneNumbers =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'phone_numbers');

  /// Reference to `preferred_language` attribute.
  TfRef<String> get preferredLanguage =>
      TfRef.attribute<String>(this, 'preferred_language');

  /// Reference to `profile_url` attribute.
  TfRef<String> get profileUrl => TfRef.attribute<String>(this, 'profile_url');

  /// Reference to `timezone` attribute.
  TfRef<String> get timezone => TfRef.attribute<String>(this, 'timezone');

  /// Reference to `title` attribute.
  TfRef<String> get title => TfRef.attribute<String>(this, 'title');

  /// Reference to `user_name` attribute.
  TfRef<String> get userName => TfRef.attribute<String>(this, 'user_name');

  /// Reference to `user_status` attribute.
  TfRef<String> get userStatus => TfRef.attribute<String>(this, 'user_status');

  /// Reference to `user_type` attribute.
  TfRef<String> get userType => TfRef.attribute<String>(this, 'user_type');

  /// Reference to `identity_store_id` attribute.
  TfRef<String> get identityStoreId =>
      TfRef.attribute<String>(this, 'identity_store_id');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `user_id` attribute.
  TfRef<String> get userId => TfRef.attribute<String>(this, 'user_id');
}
