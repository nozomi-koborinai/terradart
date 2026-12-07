// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
// ignore_for_file: prefer_relative_imports
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';
import '../compute/azurerm_image.dart';
import '../resource/azurerm_resource_group.dart' show AzurermResourceGroup;

/// Sensitive field paths for `azurerm_image`.
const Set<String> _azurermImageSensitive = <String>{};

/// Exactly one of `name`, `name_regex` on `data.azurerm_image`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.name(...)`.
sealed class DataImageName {
  const DataImageName();

  /// Sets `name`.
  const factory DataImageName.name(TfArg<String> name) = DataImageNameChoice;

  /// Sets `name_regex`.
  const factory DataImageName.nameRegex(TfArg<String> nameRegex) =
      DataImageNameRegex;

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

/// The [DataImageName.name] choice: sets `name`.
final class DataImageNameChoice extends DataImageName {
  const DataImageNameChoice(this.name);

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

/// The [DataImageName.nameRegex] choice: sets `name_regex`.
final class DataImageNameRegex extends DataImageName {
  const DataImageNameRegex(this.nameRegex);

  final TfArg<String> nameRegex;

  @internal
  @override
  String get blockKey => 'name_regex';

  @internal
  @override
  Map<String, Object?> encode() => {'name_regex': nameRegex.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'name_regex': nameRegex};
}

/// Factory wrapper for `azurerm_image`.
///
/// Use this data source to access information about an existing Image.
final class DataAzurermImage extends Data {
  static const String tfType = 'azurerm_image';

  DataAzurermImage(
    super.localName, {
    required DataImageName name,
    required RefTo<AzurermResourceGroup> resourceGroupName,
    TfArg<bool>? sortDescending,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           ...name.argMap,
           'resource_group_name': resourceGroupName.encodeAs('name'),
           'sort_descending': ?sortDescending,
         },
       );

  @override
  Set<String> get sensitiveFields => _azurermImageSensitive;

  /// A reference to the `azurerm_image` this data source reads, for
  /// arguments typed `RefTo<AzurermImage>`.
  RefTo<AzurermImage> get ref =>
      RefTo.read(this); // ignore: invalid_use_of_internal_member

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `data_disk` attribute.
  TfRef<List<Map<String, Object?>>> get dataDisk =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'data_disk');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `os_disk` attribute.
  TfRef<List<Map<String, Object?>>> get osDisk =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'os_disk');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');

  /// Reference to `zone_resilient` attribute.
  TfRef<bool> get zoneResilient =>
      TfRef.attribute<bool>(this, 'zone_resilient');

  /// Reference to `name_regex` attribute.
  TfRef<String> get nameRegex => TfRef.attribute<String>(this, 'name_regex');

  /// Reference to `resource_group_name` attribute.
  TfRef<String> get resourceGroupName =>
      TfRef.attribute<String>(this, 'resource_group_name');

  /// Reference to `sort_descending` attribute.
  TfRef<bool> get sortDescending =>
      TfRef.attribute<bool>(this, 'sort_descending');
}
