// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

/// Sensitive field paths for `aws_servicecatalogappregistry_attribute_group_associations`.
const Set<String>
_awsServicecatalogappregistryAttributeGroupAssociationsSensitive = <String>{};

/// Exactly one of `id`, `name` on `data.aws_servicecatalogappregistry_attribute_group_associations`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.id(...)`.
sealed class DataServicecatalogappregistryAttributeGroupAssociationsLookup {
  const DataServicecatalogappregistryAttributeGroupAssociationsLookup();

  /// Sets `id`.
  const factory DataServicecatalogappregistryAttributeGroupAssociationsLookup.id(
    TfArg<String> id,
  ) = DataServicecatalogappregistryAttributeGroupAssociationsLookupId;

  /// Sets `name`.
  const factory DataServicecatalogappregistryAttributeGroupAssociationsLookup.name(
    TfArg<String> name,
  ) = DataServicecatalogappregistryAttributeGroupAssociationsLookupName;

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

/// The [DataServicecatalogappregistryAttributeGroupAssociationsLookup.id] choice: sets `id`.
final class DataServicecatalogappregistryAttributeGroupAssociationsLookupId
    extends DataServicecatalogappregistryAttributeGroupAssociationsLookup {
  const DataServicecatalogappregistryAttributeGroupAssociationsLookupId(
    this.id,
  );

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

/// The [DataServicecatalogappregistryAttributeGroupAssociationsLookup.name] choice: sets `name`.
final class DataServicecatalogappregistryAttributeGroupAssociationsLookupName
    extends DataServicecatalogappregistryAttributeGroupAssociationsLookup {
  const DataServicecatalogappregistryAttributeGroupAssociationsLookupName(
    this.name,
  );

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

/// Factory wrapper for `aws_servicecatalogappregistry_attribute_group_associations`.
final class DataAwsServicecatalogappregistryAttributeGroupAssociations
    extends Data {
  DataAwsServicecatalogappregistryAttributeGroupAssociations(
    super.localName, {
    required DataServicecatalogappregistryAttributeGroupAssociationsLookup
    lookup,
    TfArg<String>? region,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {...lookup.argMap, 'region': ?region},
       );

  static const String tfType =
      'aws_servicecatalogappregistry_attribute_group_associations';

  @override
  Set<String> get sensitiveFields =>
      _awsServicecatalogappregistryAttributeGroupAssociationsSensitive;

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `attribute_group_ids` attribute.
  TfRef<List<String>> get attributeGroupIds =>
      TfRef.attribute<List<String>>(this, 'attribute_group_ids');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
