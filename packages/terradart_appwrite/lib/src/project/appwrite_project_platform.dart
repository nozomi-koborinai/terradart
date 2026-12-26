// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../project/appwrite_project.dart' show AppwriteProject;

/// Sensitive field paths for `appwrite_project_platform`.
const Set<String> _appwriteProjectPlatformSensitive = <String>{};

/// Project Platform enum for `type`.
extension type const ProjectPlatformType._(TfArg<String> _)
    implements TfArg<String> {
  ProjectPlatformType.variable(String name) : this._(TfArg.variable(name));
  ProjectPlatformType.expression(String template)
    : this._(TfArg.expression(template));
  const ProjectPlatformType.arg(TfArg<String> arg) : this._(arg);

  static const web = ProjectPlatformType._(TfArgLiteral('web'));
  static const android = ProjectPlatformType._(TfArgLiteral('android'));
  static const apple = ProjectPlatformType._(TfArgLiteral('apple'));
  static const linux = ProjectPlatformType._(TfArgLiteral('linux'));
  static const windows = ProjectPlatformType._(TfArgLiteral('windows'));

  static const List<ProjectPlatformType> values = [
    web,
    android,
    apple,
    linux,
    windows,
  ];
}

/// Exactly one of `application_id`, `bundle_identifier`, `hostname`, `package_identifier_name`, `package_name` on `appwrite_project_platform`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.applicationId(...)`.
sealed class ProjectPlatformIdentifier {
  const ProjectPlatformIdentifier();

  /// Sets `application_id`.
  const factory ProjectPlatformIdentifier.applicationId(
    TfArg<String> applicationId,
  ) = ProjectPlatformIdentifierApplicationId;

  /// Sets `bundle_identifier`.
  const factory ProjectPlatformIdentifier.bundleIdentifier(
    TfArg<String> bundleIdentifier,
  ) = ProjectPlatformBundleIdentifier;

  /// Sets `hostname`.
  const factory ProjectPlatformIdentifier.hostname(TfArg<String> hostname) =
      ProjectPlatformIdentifierHostname;

  /// Sets `package_identifier_name`.
  const factory ProjectPlatformIdentifier.packageIdentifierName(
    TfArg<String> packageIdentifierName,
  ) = ProjectPlatformIdentifierPackageIdentifierName;

  /// Sets `package_name`.
  const factory ProjectPlatformIdentifier.packageName(
    TfArg<String> packageName,
  ) = ProjectPlatformIdentifierPackageName;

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

/// The [ProjectPlatformIdentifier.applicationId] choice: sets `application_id`.
final class ProjectPlatformIdentifierApplicationId
    extends ProjectPlatformIdentifier {
  const ProjectPlatformIdentifierApplicationId(this.applicationId);

  final TfArg<String> applicationId;

  @internal
  @override
  String get blockKey => 'application_id';

  @internal
  @override
  Map<String, Object?> encode() => {'application_id': applicationId.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'application_id': applicationId};
}

/// The [ProjectPlatformIdentifier.bundleIdentifier] choice: sets `bundle_identifier`.
final class ProjectPlatformBundleIdentifier extends ProjectPlatformIdentifier {
  const ProjectPlatformBundleIdentifier(this.bundleIdentifier);

  final TfArg<String> bundleIdentifier;

  @internal
  @override
  String get blockKey => 'bundle_identifier';

  @internal
  @override
  Map<String, Object?> encode() => {
    'bundle_identifier': bundleIdentifier.toTfJson(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'bundle_identifier': bundleIdentifier,
  };
}

/// The [ProjectPlatformIdentifier.hostname] choice: sets `hostname`.
final class ProjectPlatformIdentifierHostname
    extends ProjectPlatformIdentifier {
  const ProjectPlatformIdentifierHostname(this.hostname);

  final TfArg<String> hostname;

  @internal
  @override
  String get blockKey => 'hostname';

  @internal
  @override
  Map<String, Object?> encode() => {'hostname': hostname.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'hostname': hostname};
}

/// The [ProjectPlatformIdentifier.packageIdentifierName] choice: sets `package_identifier_name`.
final class ProjectPlatformIdentifierPackageIdentifierName
    extends ProjectPlatformIdentifier {
  const ProjectPlatformIdentifierPackageIdentifierName(
    this.packageIdentifierName,
  );

  final TfArg<String> packageIdentifierName;

  @internal
  @override
  String get blockKey => 'package_identifier_name';

  @internal
  @override
  Map<String, Object?> encode() => {
    'package_identifier_name': packageIdentifierName.toTfJson(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'package_identifier_name': packageIdentifierName,
  };
}

/// The [ProjectPlatformIdentifier.packageName] choice: sets `package_name`.
final class ProjectPlatformIdentifierPackageName
    extends ProjectPlatformIdentifier {
  const ProjectPlatformIdentifierPackageName(this.packageName);

  final TfArg<String> packageName;

  @internal
  @override
  String get blockKey => 'package_name';

  @internal
  @override
  Map<String, Object?> encode() => {'package_name': packageName.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'package_name': packageName};
}

/// Factory wrapper for `appwrite_project_platform`.
///
/// Manages a platform of an Appwrite project: a web app, or an Android, Apple,
/// Linux or Windows app, allowed to call the project's APIs from a client SDK.
///
/// [type] decides which `identifier` applies: `web` takes `.hostname`,
/// `android` `.applicationId`, `apple` `.bundleIdentifier`, `linux`
/// `.packageName` and `windows` `.packageIdentifierName`.
final class AppwriteProjectPlatform extends Resource {
  AppwriteProjectPlatform(
    super.localName, {
    required TfArg<String> name,
    required ProjectPlatformType type,
    required ProjectPlatformIdentifier identifier,
    RefTo<AppwriteProject>? projectId,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'name': name,
           'type': type,
           ...identifier.argMap,
           'project_id': ?projectId?.encodeAs('id'),
         },
       );

  static const String tfType = 'appwrite_project_platform';

  @override
  Set<String> get sensitiveFields => _appwriteProjectPlatformSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AppwriteProjectPlatform>`.
  RefTo<AppwriteProjectPlatform> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `created_at` attribute.
  TfRef<String> get createdAt => TfRef.attribute<String>(this, 'created_at');

  /// Reference to `updated_at` attribute.
  TfRef<String> get updatedAt => TfRef.attribute<String>(this, 'updated_at');

  /// Reference to `application_id` attribute.
  TfRef<String> get applicationId =>
      TfRef.attribute<String>(this, 'application_id');

  /// Reference to `bundle_identifier` attribute.
  TfRef<String> get bundleIdentifier =>
      TfRef.attribute<String>(this, 'bundle_identifier');

  /// Reference to `hostname` attribute.
  TfRef<String> get hostname => TfRef.attribute<String>(this, 'hostname');

  /// Reference to `package_identifier_name` attribute.
  TfRef<String> get packageIdentifierName =>
      TfRef.attribute<String>(this, 'package_identifier_name');

  /// Reference to `package_name` attribute.
  TfRef<String> get packageName =>
      TfRef.attribute<String>(this, 'package_name');

  /// Reference to `project_id` attribute.
  TfRef<String> get projectId => TfRef.attribute<String>(this, 'project_id');

  /// Reference to `type` attribute.
  TfRef<String> get type => TfRef.attribute<String>(this, 'type');
}
