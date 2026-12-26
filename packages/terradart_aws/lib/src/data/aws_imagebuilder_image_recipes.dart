// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

/// Sensitive field paths for `aws_imagebuilder_image_recipes`.
const Set<String> _awsImagebuilderImageRecipesSensitive = <String>{};

/// Data Imagebuilder Image Recipes enum for `owner`.
extension type const DataImagebuilderImageRecipesOwner._(TfArg<String> _)
    implements TfArg<String> {
  DataImagebuilderImageRecipesOwner.variable(String name)
    : this._(TfArg.variable(name));
  DataImagebuilderImageRecipesOwner.expression(String template)
    : this._(TfArg.expression(template));
  const DataImagebuilderImageRecipesOwner.arg(TfArg<String> arg) : this._(arg);

  static const self = DataImagebuilderImageRecipesOwner._(TfArgLiteral('Self'));
  static const shared = DataImagebuilderImageRecipesOwner._(
    TfArgLiteral('Shared'),
  );
  static const amazon = DataImagebuilderImageRecipesOwner._(
    TfArgLiteral('Amazon'),
  );
  static const thirdparty = DataImagebuilderImageRecipesOwner._(
    TfArgLiteral('ThirdParty'),
  );
  static const awsmarketplace = DataImagebuilderImageRecipesOwner._(
    TfArgLiteral('AWSMarketplace'),
  );

  static const List<DataImagebuilderImageRecipesOwner> values = [
    self,
    shared,
    amazon,
    thirdparty,
    awsmarketplace,
  ];
}

/// Typed helper for the `filter` block of
/// `aws_imagebuilder_image_recipes` (derived from provider schema).
@immutable
final class DataImagebuilderImageRecipesFilter {
  const DataImagebuilderImageRecipesFilter({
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

/// Factory wrapper for `aws_imagebuilder_image_recipes`.
final class DataAwsImagebuilderImageRecipes extends Data {
  DataAwsImagebuilderImageRecipes(
    super.localName, {
    DataImagebuilderImageRecipesOwner? owner,
    TfArg<String>? region,
    List<DataImagebuilderImageRecipesFilter>? filter,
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

  static const String tfType = 'aws_imagebuilder_image_recipes';

  @override
  Set<String> get sensitiveFields => _awsImagebuilderImageRecipesSensitive;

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
