// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

/// Sensitive field paths for `aws_resourceexplorer2_view`.
const Set<String> _awsResourceexplorer2ViewSensitive = <String>{};

/// Typed helper for the `filters` block of
/// `aws_resourceexplorer2_view` (derived from provider schema).
@immutable
final class Resourceexplorer2ViewFilters {
  const Resourceexplorer2ViewFilters({required this.filterString});

  final TfArg<String> filterString;

  @internal
  Map<String, Object?> encode() => {'filter_string': filterString.toTfJson()};
}

/// Typed helper for the `included_property` block of
/// `aws_resourceexplorer2_view` (derived from provider schema).
@immutable
final class Resourceexplorer2ViewIncludedProperty {
  const Resourceexplorer2ViewIncludedProperty({required this.name});

  final Resourceexplorer2ViewIncludedPropertyName name;

  @internal
  Map<String, Object?> encode() => {'name': name.toTfJson()};
}

/// `name` — derived from the provider schema description.
extension type const Resourceexplorer2ViewIncludedPropertyName._(
  TfArg<String> _
)
    implements TfArg<String> {
  Resourceexplorer2ViewIncludedPropertyName.variable(String name)
    : this._(TfArg.variable(name));
  Resourceexplorer2ViewIncludedPropertyName.expression(String template)
    : this._(TfArg.expression(template));
  const Resourceexplorer2ViewIncludedPropertyName.arg(TfArg<String> arg)
    : this._(arg);

  static const tags = Resourceexplorer2ViewIncludedPropertyName._(
    TfArgLiteral('tags'),
  );

  static const List<Resourceexplorer2ViewIncludedPropertyName> values = [tags];
}

/// Factory wrapper for `aws_resourceexplorer2_view`.
final class AwsResourceexplorer2View extends Resource {
  AwsResourceexplorer2View(
    super.localName, {
    TfArg<bool>? defaultView,
    required TfArg<String> name,
    TfArg<String>? region,
    TfArg<String>? scope,
    TfArg<Map<String, String>>? tags,
    List<Resourceexplorer2ViewFilters>? filters,
    List<Resourceexplorer2ViewIncludedProperty>? includedProperty,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'default_view': ?defaultView,
           'name': name,
           'region': ?region,
           'scope': ?scope,
           'tags': ?tags,
           if (filters != null)
             'filters': TfArg.literal([for (final e in filters) e.encode()]),
           if (includedProperty != null)
             'included_property': TfArg.literal([
               for (final e in includedProperty) e.encode(),
             ]),
         },
       );

  static const String tfType = 'aws_resourceexplorer2_view';

  @override
  Set<String> get sensitiveFields => _awsResourceexplorer2ViewSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsResourceexplorer2View>`.
  RefTo<AwsResourceexplorer2View> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `tags_all` attribute.
  TfRef<Map<String, String>> get tagsAll =>
      TfRef.attribute<Map<String, String>>(this, 'tags_all');

  /// Reference to `default_view` attribute.
  TfRef<bool> get defaultView => TfRef.attribute<bool>(this, 'default_view');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `scope` attribute.
  TfRef<String> get scope => TfRef.attribute<String>(this, 'scope');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');
}
