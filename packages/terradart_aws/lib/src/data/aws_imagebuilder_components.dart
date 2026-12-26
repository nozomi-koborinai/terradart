// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

/// Sensitive field paths for `aws_imagebuilder_components`.
const Set<String> _awsImagebuilderComponentsSensitive = <String>{};

/// Data Imagebuilder Components enum for `owner`.
extension type const DataImagebuilderComponentsOwner._(TfArg<String> _)
    implements TfArg<String> {
  DataImagebuilderComponentsOwner.variable(String name)
    : this._(TfArg.variable(name));
  DataImagebuilderComponentsOwner.expression(String template)
    : this._(TfArg.expression(template));
  const DataImagebuilderComponentsOwner.arg(TfArg<String> arg) : this._(arg);

  static const self = DataImagebuilderComponentsOwner._(TfArgLiteral('Self'));
  static const shared = DataImagebuilderComponentsOwner._(
    TfArgLiteral('Shared'),
  );
  static const amazon = DataImagebuilderComponentsOwner._(
    TfArgLiteral('Amazon'),
  );
  static const thirdParty = DataImagebuilderComponentsOwner._(
    TfArgLiteral('ThirdParty'),
  );
  static const awsmarketplace = DataImagebuilderComponentsOwner._(
    TfArgLiteral('AWSMarketplace'),
  );

  static const List<DataImagebuilderComponentsOwner> values = [
    self,
    shared,
    amazon,
    thirdParty,
    awsmarketplace,
  ];
}

/// Typed helper for the `filter` block of
/// `aws_imagebuilder_components` (derived from provider schema).
@immutable
final class DataImagebuilderComponentsFilter {
  const DataImagebuilderComponentsFilter({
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

/// Factory wrapper for `aws_imagebuilder_components`.
final class DataAwsImagebuilderComponents extends Data {
  DataAwsImagebuilderComponents(
    super.localName, {
    DataImagebuilderComponentsOwner? owner,
    TfArg<String>? region,
    List<DataImagebuilderComponentsFilter>? filter,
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

  static const String tfType = 'aws_imagebuilder_components';

  @override
  Set<String> get sensitiveFields => _awsImagebuilderComponentsSensitive;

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
