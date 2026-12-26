// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../servicecatalogappregistry/aws_servicecatalogappregistry_attribute_group.dart';

/// Sensitive field paths for `aws_servicecatalogappregistry_attribute_group`.
const Set<String> _awsServicecatalogappregistryAttributeGroupSensitive =
    <String>{};

/// Exactly one of `arn`, `id`, `name` on `data.aws_servicecatalogappregistry_attribute_group`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.arn(...)`.
sealed class DataServicecatalogappregistryAttributeGroupLookup {
  const DataServicecatalogappregistryAttributeGroupLookup();

  /// Sets `arn`.
  const factory DataServicecatalogappregistryAttributeGroupLookup.arn(
    TfArg<String> arn,
  ) = DataServicecatalogappregistryAttributeGroupLookupArn;

  /// Sets `id`.
  const factory DataServicecatalogappregistryAttributeGroupLookup.id(
    TfArg<String> id,
  ) = DataServicecatalogappregistryAttributeGroupLookupId;

  /// Sets `name`.
  const factory DataServicecatalogappregistryAttributeGroupLookup.name(
    TfArg<String> name,
  ) = DataServicecatalogappregistryAttributeGroupLookupName;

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

/// The [DataServicecatalogappregistryAttributeGroupLookup.arn] choice: sets `arn`.
final class DataServicecatalogappregistryAttributeGroupLookupArn
    extends DataServicecatalogappregistryAttributeGroupLookup {
  const DataServicecatalogappregistryAttributeGroupLookupArn(this.arn);

  final TfArg<String> arn;

  @internal
  @override
  String get blockKey => 'arn';

  @internal
  @override
  Map<String, Object?> encode() => {'arn': arn.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'arn': arn};
}

/// The [DataServicecatalogappregistryAttributeGroupLookup.id] choice: sets `id`.
final class DataServicecatalogappregistryAttributeGroupLookupId
    extends DataServicecatalogappregistryAttributeGroupLookup {
  const DataServicecatalogappregistryAttributeGroupLookupId(this.id);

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

/// The [DataServicecatalogappregistryAttributeGroupLookup.name] choice: sets `name`.
final class DataServicecatalogappregistryAttributeGroupLookupName
    extends DataServicecatalogappregistryAttributeGroupLookup {
  const DataServicecatalogappregistryAttributeGroupLookupName(this.name);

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

/// Factory wrapper for `aws_servicecatalogappregistry_attribute_group`.
final class DataAwsServicecatalogappregistryAttributeGroup extends Data {
  DataAwsServicecatalogappregistryAttributeGroup(
    super.localName, {
    required DataServicecatalogappregistryAttributeGroupLookup lookup,
    TfArg<String>? region,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {...lookup.argMap, 'region': ?region},
       );

  static const String tfType = 'aws_servicecatalogappregistry_attribute_group';

  @override
  Set<String> get sensitiveFields =>
      _awsServicecatalogappregistryAttributeGroupSensitive;

  /// A reference to the `aws_servicecatalogappregistry_attribute_group` this data source reads, for
  /// arguments typed `RefTo<AwsServicecatalogappregistryAttributeGroup>`.
  RefTo<AwsServicecatalogappregistryAttributeGroup> get ref =>
      refAs<AwsServicecatalogappregistryAttributeGroup>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `attributes` attribute.
  TfRef<String> get attributes => TfRef.attribute<String>(this, 'attributes');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
