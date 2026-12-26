// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../identitystore/aws_identitystore_group.dart';

/// Sensitive field paths for `aws_identitystore_group`.
const Set<String> _awsIdentitystoreGroupSensitive = <String>{};

/// Exactly one of `alternate_identifier`, `group_id` on `data.aws_identitystore_group`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.alternateIdentifier(...)`.
sealed class DataIdentitystoreGroupLookup {
  const DataIdentitystoreGroupLookup();

  /// Sets `alternate_identifier`.
  const factory DataIdentitystoreGroupLookup.alternateIdentifier(
    DataIdentitystoreGroupAlternateIdentifier alternateIdentifier,
  ) = DataIdentitystoreGroupLookupAlternateIdentifier;

  /// Sets `group_id`.
  const factory DataIdentitystoreGroupLookup.groupId(TfArg<String> groupId) =
      DataIdentitystoreGroupLookupGroupId;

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

/// The [DataIdentitystoreGroupLookup.alternateIdentifier] choice: sets `alternate_identifier`.
final class DataIdentitystoreGroupLookupAlternateIdentifier
    extends DataIdentitystoreGroupLookup {
  const DataIdentitystoreGroupLookupAlternateIdentifier(
    this.alternateIdentifier,
  );

  final DataIdentitystoreGroupAlternateIdentifier alternateIdentifier;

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

/// The [DataIdentitystoreGroupLookup.groupId] choice: sets `group_id`.
final class DataIdentitystoreGroupLookupGroupId
    extends DataIdentitystoreGroupLookup {
  const DataIdentitystoreGroupLookupGroupId(this.groupId);

  final TfArg<String> groupId;

  @internal
  @override
  String get blockKey => 'group_id';

  @internal
  @override
  Map<String, Object?> encode() => {'group_id': groupId.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'group_id': groupId};
}

/// Exactly one of `external_id`, `unique_attribute` on the `alternate_identifier` block of `aws_identitystore_group`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.externalId(...)`.
sealed class DataIdentitystoreGroupAlternateIdentifier {
  const DataIdentitystoreGroupAlternateIdentifier();

  /// Sets `external_id`.
  const factory DataIdentitystoreGroupAlternateIdentifier.externalId(
    DataIdentitystoreGroupExternalId externalId,
  ) = DataIdentitystoreGroupAlternateIdentifierExternalId;

  /// Sets `unique_attribute`.
  const factory DataIdentitystoreGroupAlternateIdentifier.uniqueAttribute(
    DataIdentitystoreGroupUniqueAttribute uniqueAttribute,
  ) = DataIdentitystoreGroupAlternateIdentifierUniqueAttribute;

  /// The Terraform argument this choice sets.
  @internal
  String get blockKey;

  @internal
  Map<String, Object?> encode();
}

/// The [DataIdentitystoreGroupAlternateIdentifier.externalId] choice: sets `external_id`.
final class DataIdentitystoreGroupAlternateIdentifierExternalId
    extends DataIdentitystoreGroupAlternateIdentifier {
  const DataIdentitystoreGroupAlternateIdentifierExternalId(this.externalId);

  final DataIdentitystoreGroupExternalId externalId;

  @internal
  @override
  String get blockKey => 'external_id';

  @internal
  @override
  Map<String, Object?> encode() => {'external_id': externalId.encode()};
}

/// The [DataIdentitystoreGroupAlternateIdentifier.uniqueAttribute] choice: sets `unique_attribute`.
final class DataIdentitystoreGroupAlternateIdentifierUniqueAttribute
    extends DataIdentitystoreGroupAlternateIdentifier {
  const DataIdentitystoreGroupAlternateIdentifierUniqueAttribute(
    this.uniqueAttribute,
  );

  final DataIdentitystoreGroupUniqueAttribute uniqueAttribute;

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
/// `aws_identitystore_group` (derived from provider schema).
@immutable
final class DataIdentitystoreGroupExternalId {
  const DataIdentitystoreGroupExternalId({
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
/// `aws_identitystore_group` (derived from provider schema).
@immutable
final class DataIdentitystoreGroupUniqueAttribute {
  const DataIdentitystoreGroupUniqueAttribute({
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

/// Factory wrapper for `aws_identitystore_group`.
final class DataAwsIdentitystoreGroup extends Data {
  DataAwsIdentitystoreGroup(
    super.localName, {
    required DataIdentitystoreGroupLookup lookup,
    required TfArg<String> identityStoreId,
    TfArg<String>? region,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           ...lookup.argMap,
           'identity_store_id': identityStoreId,
           'region': ?region,
         },
       );

  static const String tfType = 'aws_identitystore_group';

  @override
  Set<String> get sensitiveFields => _awsIdentitystoreGroupSensitive;

  /// A reference to the `aws_identitystore_group` this data source reads, for
  /// arguments typed `RefTo<AwsIdentitystoreGroup>`.
  RefTo<AwsIdentitystoreGroup> get ref => refAs<AwsIdentitystoreGroup>();

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `display_name` attribute.
  TfRef<String> get displayName =>
      TfRef.attribute<String>(this, 'display_name');

  /// Reference to `external_ids` attribute.
  TfRef<List<Map<String, Object?>>> get externalIds =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'external_ids');

  /// Reference to `group_id` attribute.
  TfRef<String> get groupId => TfRef.attribute<String>(this, 'group_id');

  /// Reference to `identity_store_id` attribute.
  TfRef<String> get identityStoreId =>
      TfRef.attribute<String>(this, 'identity_store_id');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
