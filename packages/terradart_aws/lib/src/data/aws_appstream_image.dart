// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

/// Sensitive field paths for `aws_appstream_image`.
const Set<String> _awsAppstreamImageSensitive = <String>{};

/// Data Appstream Image enum for `type`.
extension type const DataAppstreamImageType._(TfArg<String> _)
    implements TfArg<String> {
  DataAppstreamImageType.variable(String name) : this._(TfArg.variable(name));
  DataAppstreamImageType.expression(String template)
    : this._(TfArg.expression(template));
  const DataAppstreamImageType.arg(TfArg<String> arg) : this._(arg);

  static const public = DataAppstreamImageType._(TfArgLiteral('PUBLIC'));
  static const private = DataAppstreamImageType._(TfArgLiteral('PRIVATE'));
  static const shared = DataAppstreamImageType._(TfArgLiteral('SHARED'));

  static const List<DataAppstreamImageType> values = [public, private, shared];
}

/// At most one of `arn`, `name`, `name_regex` on `data.aws_appstream_image`: the provider rejects
/// more than one, so each variant sets one of them and a
/// null choice sets none.
///
/// Pick one with a dot shorthand: `.arn(...)`.
sealed class DataAppstreamImageLookup {
  const DataAppstreamImageLookup();

  /// Sets `arn`.
  const factory DataAppstreamImageLookup.arn(TfArg<String> arn) =
      DataAppstreamImageLookupArn;

  /// Sets `name`.
  const factory DataAppstreamImageLookup.name(TfArg<String> name) =
      DataAppstreamImageLookupName;

  /// Sets `name_regex`.
  const factory DataAppstreamImageLookup.nameRegex(TfArg<String> nameRegex) =
      DataAppstreamImageLookupNameRegex;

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

/// The [DataAppstreamImageLookup.arn] choice: sets `arn`.
final class DataAppstreamImageLookupArn extends DataAppstreamImageLookup {
  const DataAppstreamImageLookupArn(this.arn);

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

/// The [DataAppstreamImageLookup.name] choice: sets `name`.
final class DataAppstreamImageLookupName extends DataAppstreamImageLookup {
  const DataAppstreamImageLookupName(this.name);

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

/// The [DataAppstreamImageLookup.nameRegex] choice: sets `name_regex`.
final class DataAppstreamImageLookupNameRegex extends DataAppstreamImageLookup {
  const DataAppstreamImageLookupNameRegex(this.nameRegex);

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

/// Factory wrapper for `aws_appstream_image`.
final class DataAwsAppstreamImage extends Data {
  DataAwsAppstreamImage(
    super.localName, {
    DataAppstreamImageLookup? lookup,
    TfArg<bool>? mostRecent,
    TfArg<String>? region,
    DataAppstreamImageType? type,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           ...?lookup?.argMap,
           'most_recent': ?mostRecent,
           'region': ?region,
           'type': ?type,
         },
       );

  static const String tfType = 'aws_appstream_image';

  @override
  Set<String> get sensitiveFields => _awsAppstreamImageSensitive;

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `applications` attribute.
  TfRef<List<Map<String, Object?>>> get applications =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'applications');

  /// Reference to `appstream_agent_version` attribute.
  TfRef<String> get appstreamAgentVersion =>
      TfRef.attribute<String>(this, 'appstream_agent_version');

  /// Reference to `base_image_arn` attribute.
  TfRef<String> get baseImageArn =>
      TfRef.attribute<String>(this, 'base_image_arn');

  /// Reference to `created_time` attribute.
  TfRef<String> get createdTime =>
      TfRef.attribute<String>(this, 'created_time');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `display_name` attribute.
  TfRef<String> get displayName =>
      TfRef.attribute<String>(this, 'display_name');

  /// Reference to `image_builder_name` attribute.
  TfRef<String> get imageBuilderName =>
      TfRef.attribute<String>(this, 'image_builder_name');

  /// Reference to `image_builder_supported` attribute.
  TfRef<bool> get imageBuilderSupported =>
      TfRef.attribute<bool>(this, 'image_builder_supported');

  /// Reference to `image_permissions` attribute.
  TfRef<List<Map<String, Object?>>> get imagePermissions =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'image_permissions');

  /// Reference to `platform` attribute.
  TfRef<String> get platform => TfRef.attribute<String>(this, 'platform');

  /// Reference to `public_base_image_released_date` attribute.
  TfRef<String> get publicBaseImageReleasedDate =>
      TfRef.attribute<String>(this, 'public_base_image_released_date');

  /// Reference to `state` attribute.
  TfRef<String> get state => TfRef.attribute<String>(this, 'state');

  /// Reference to `state_change_reason` attribute.
  TfRef<List<Map<String, Object?>>> get stateChangeReason =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'state_change_reason');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `most_recent` attribute.
  TfRef<bool> get mostRecent => TfRef.attribute<bool>(this, 'most_recent');

  /// Reference to `name_regex` attribute.
  TfRef<String> get nameRegex => TfRef.attribute<String>(this, 'name_regex');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `type` attribute.
  TfRef<String> get type => TfRef.attribute<String>(this, 'type');
}
