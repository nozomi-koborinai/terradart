// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

/// Sensitive field paths for `aws_imagebuilder_container_recipes`.
const Set<String> _awsImagebuilderContainerRecipesSensitive = <String>{};

/// Data Imagebuilder Container Recipes enum for `owner`.
extension type const DataImagebuilderContainerRecipesOwner._(TfArg<String> _)
    implements TfArg<String> {
  DataImagebuilderContainerRecipesOwner.variable(String name)
    : this._(TfArg.variable(name));
  DataImagebuilderContainerRecipesOwner.expression(String template)
    : this._(TfArg.expression(template));
  const DataImagebuilderContainerRecipesOwner.arg(TfArg<String> arg)
    : this._(arg);

  static const self = DataImagebuilderContainerRecipesOwner._(
    TfArgLiteral('Self'),
  );
  static const shared = DataImagebuilderContainerRecipesOwner._(
    TfArgLiteral('Shared'),
  );
  static const amazon = DataImagebuilderContainerRecipesOwner._(
    TfArgLiteral('Amazon'),
  );
  static const thirdParty = DataImagebuilderContainerRecipesOwner._(
    TfArgLiteral('ThirdParty'),
  );
  static const awsmarketplace = DataImagebuilderContainerRecipesOwner._(
    TfArgLiteral('AWSMarketplace'),
  );

  static const List<DataImagebuilderContainerRecipesOwner> values = [
    self,
    shared,
    amazon,
    thirdParty,
    awsmarketplace,
  ];
}

/// Typed helper for the `filter` block of
/// `aws_imagebuilder_container_recipes` (derived from provider schema).
@immutable
final class DataImagebuilderContainerRecipesFilter {
  const DataImagebuilderContainerRecipesFilter({
    required this.name,
    required this.values,
  });

  final TfArg<String> name;

  final TfArg<List<String>> values;

  @internal
  Map<String, Object?> encode() => {
    'name': name.toTfJson(),
    'values': values.toTfJson(),
  };
}

/// Factory wrapper for `aws_imagebuilder_container_recipes`.
final class DataAwsImagebuilderContainerRecipes extends Data {
  DataAwsImagebuilderContainerRecipes(
    super.localName, {
    DataImagebuilderContainerRecipesOwner? owner,
    TfArg<String>? region,
    List<DataImagebuilderContainerRecipesFilter>? filter,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'owner': ?owner,
           'region': ?region,
           if (filter != null)
             'filter': TfArg.literal([for (final e in filter) e.encode()]),
         },
       );

  static const String tfType = 'aws_imagebuilder_container_recipes';

  @override
  Set<String> get sensitiveFields => _awsImagebuilderContainerRecipesSensitive;

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arns` attribute.
  TfRef<List<String>> get arns => TfRef.attribute<List<String>>(this, 'arns');

  /// Reference to `names` attribute.
  TfRef<List<String>> get names => TfRef.attribute<List<String>>(this, 'names');

  /// Reference to `owner` attribute.
  TfRef<String> get owner => TfRef.attribute<String>(this, 'owner');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
