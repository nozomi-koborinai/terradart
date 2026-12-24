// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

/// Sensitive field paths for `supabase_project`.
const Set<String> _supabaseProjectSensitive = <String>{
  'database_password',
  'database_password_wo',
};

/// Project Instance enum for `instance_size`.
extension type const ProjectInstanceSize._(TfArg<String> _)
    implements TfArg<String> {
  ProjectInstanceSize.variable(String name) : this._(TfArg.variable(name));
  ProjectInstanceSize.expression(String template)
    : this._(TfArg.expression(template));
  const ProjectInstanceSize.arg(TfArg<String> arg) : this._(arg);

  static const large = ProjectInstanceSize._(TfArgLiteral('large'));
  static const medium = ProjectInstanceSize._(TfArgLiteral('medium'));
  static const micro = ProjectInstanceSize._(TfArgLiteral('micro'));
  static const v12xlarge = ProjectInstanceSize._(TfArgLiteral('12xlarge'));
  static const v16xlarge = ProjectInstanceSize._(TfArgLiteral('16xlarge'));
  static const v24xlarge = ProjectInstanceSize._(TfArgLiteral('24xlarge'));
  static const v24xlargeHighMemory = ProjectInstanceSize._(
    TfArgLiteral('24xlarge_high_memory'),
  );
  static const v24xlargeOptimizedCpu = ProjectInstanceSize._(
    TfArgLiteral('24xlarge_optimized_cpu'),
  );
  static const v24xlargeOptimizedMemory = ProjectInstanceSize._(
    TfArgLiteral('24xlarge_optimized_memory'),
  );
  static const v2xlarge = ProjectInstanceSize._(TfArgLiteral('2xlarge'));
  static const v48xlarge = ProjectInstanceSize._(TfArgLiteral('48xlarge'));
  static const v48xlargeHighMemory = ProjectInstanceSize._(
    TfArgLiteral('48xlarge_high_memory'),
  );
  static const v48xlargeOptimizedCpu = ProjectInstanceSize._(
    TfArgLiteral('48xlarge_optimized_cpu'),
  );
  static const v48xlargeOptimizedMemory = ProjectInstanceSize._(
    TfArgLiteral('48xlarge_optimized_memory'),
  );
  static const v4xlarge = ProjectInstanceSize._(TfArgLiteral('4xlarge'));
  static const v8xlarge = ProjectInstanceSize._(TfArgLiteral('8xlarge'));
  static const nano = ProjectInstanceSize._(TfArgLiteral('nano'));
  static const small = ProjectInstanceSize._(TfArgLiteral('small'));
  static const xlarge = ProjectInstanceSize._(TfArgLiteral('xlarge'));

  static const List<ProjectInstanceSize> values = [
    large,
    medium,
    micro,
    v12xlarge,
    v16xlarge,
    v24xlarge,
    v24xlargeHighMemory,
    v24xlargeOptimizedCpu,
    v24xlargeOptimizedMemory,
    v2xlarge,
    v48xlarge,
    v48xlargeHighMemory,
    v48xlargeOptimizedCpu,
    v48xlargeOptimizedMemory,
    v4xlarge,
    v8xlarge,
    nano,
    small,
    xlarge,
  ];
}

/// Project enum for `region`.
extension type const ProjectRegion._(TfArg<String> _) implements TfArg<String> {
  ProjectRegion.variable(String name) : this._(TfArg.variable(name));
  ProjectRegion.expression(String template)
    : this._(TfArg.expression(template));
  const ProjectRegion.arg(TfArg<String> arg) : this._(arg);

  static const apNortheast1 = ProjectRegion._(TfArgLiteral('ap-northeast-1'));
  static const apNortheast2 = ProjectRegion._(TfArgLiteral('ap-northeast-2'));
  static const apSouth1 = ProjectRegion._(TfArgLiteral('ap-south-1'));
  static const apSoutheast1 = ProjectRegion._(TfArgLiteral('ap-southeast-1'));
  static const apSoutheast2 = ProjectRegion._(TfArgLiteral('ap-southeast-2'));
  static const caCentral1 = ProjectRegion._(TfArgLiteral('ca-central-1'));
  static const euCentral1 = ProjectRegion._(TfArgLiteral('eu-central-1'));
  static const euCentral2 = ProjectRegion._(TfArgLiteral('eu-central-2'));
  static const euNorth1 = ProjectRegion._(TfArgLiteral('eu-north-1'));
  static const euWest1 = ProjectRegion._(TfArgLiteral('eu-west-1'));
  static const euWest2 = ProjectRegion._(TfArgLiteral('eu-west-2'));
  static const euWest3 = ProjectRegion._(TfArgLiteral('eu-west-3'));
  static const saEast1 = ProjectRegion._(TfArgLiteral('sa-east-1'));
  static const usEast1 = ProjectRegion._(TfArgLiteral('us-east-1'));
  static const usEast2 = ProjectRegion._(TfArgLiteral('us-east-2'));
  static const usWest1 = ProjectRegion._(TfArgLiteral('us-west-1'));
  static const usWest2 = ProjectRegion._(TfArgLiteral('us-west-2'));

  static const List<ProjectRegion> values = [
    apNortheast1,
    apNortheast2,
    apSouth1,
    apSoutheast1,
    apSoutheast2,
    caCentral1,
    euCentral1,
    euCentral2,
    euNorth1,
    euWest1,
    euWest2,
    euWest3,
    saEast1,
    usEast1,
    usEast2,
    usWest1,
    usWest2,
  ];
}

/// Exactly one of `database_password`, `database_password_wo` on `supabase_project`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.databasePassword(...)`.
sealed class ProjectDatabasePassword {
  const ProjectDatabasePassword();

  /// Sets `database_password`.
  const factory ProjectDatabasePassword.databasePassword(
    Sensitive<String> databasePassword,
  ) = ProjectDatabasePasswordChoice;

  /// Sets `database_password_wo`.
  const factory ProjectDatabasePassword.databasePasswordWo(
    Sensitive<String> databasePasswordWo,
  ) = ProjectDatabasePasswordWo;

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

/// The [ProjectDatabasePassword.databasePassword] choice: sets `database_password`.
final class ProjectDatabasePasswordChoice extends ProjectDatabasePassword {
  const ProjectDatabasePasswordChoice(this.databasePassword);

  final Sensitive<String> databasePassword;

  @internal
  @override
  String get blockKey => 'database_password';

  @internal
  @override
  Map<String, Object?> encode() => {
    'database_password': databasePassword.toTfJson(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'database_password': databasePassword,
  };
}

/// The [ProjectDatabasePassword.databasePasswordWo] choice: sets `database_password_wo`.
final class ProjectDatabasePasswordWo extends ProjectDatabasePassword {
  const ProjectDatabasePasswordWo(this.databasePasswordWo);

  final Sensitive<String> databasePasswordWo;

  @internal
  @override
  String get blockKey => 'database_password_wo';

  @internal
  @override
  Map<String, Object?> encode() => {
    'database_password_wo': databasePasswordWo.toTfJson(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'database_password_wo': databasePasswordWo,
  };
}

/// Factory wrapper for `supabase_project`.
///
/// Creates and manages a Supabase project: a dedicated Postgres database with
/// its API, Auth, Storage and Realtime services. Creating a project waits until
/// it's active. Destroying the project permanently deletes its database and
/// everything stored in it.
///
/// ~> **Note:** `database_password` is stored in Terraform state in plaintext.
/// Use `database_password_wo` to keep the password out of state. See [Sensitive
/// data in
/// state](https://developer.hashicorp.com/terraform/language/state/sensitive-data).
final class SupabaseProject extends Resource {
  SupabaseProject(
    super.localName, {
    required ProjectDatabasePassword databasePassword,
    TfArg<num>? databasePasswordWoVersion,
    TfArg<bool>? forceDestroy,
    ProjectInstanceSize? instanceSize,
    TfArg<bool>? legacyApiKeysEnabled,
    required TfArg<String> name,
    required TfArg<String> organizationId,
    required ProjectRegion region,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           ...databasePassword.argMap,
           'database_password_wo_version': ?databasePasswordWoVersion,
           'force_destroy': ?forceDestroy,
           'instance_size': ?instanceSize,
           'legacy_api_keys_enabled': ?legacyApiKeysEnabled,
           'name': name,
           'organization_id': organizationId,
           'region': region,
         },
       );

  static const String tfType = 'supabase_project';

  @override
  Set<String> get sensitiveFields => _supabaseProjectSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<SupabaseProject>`.
  RefTo<SupabaseProject> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `database_password` attribute.
  TfRef<String> get databasePassword =>
      TfRef.attribute<String>(this, 'database_password');

  /// Reference to `database_password_wo_version` attribute.
  TfRef<num> get databasePasswordWoVersion =>
      TfRef.attribute<num>(this, 'database_password_wo_version');

  /// Reference to `force_destroy` attribute.
  TfRef<bool> get forceDestroy => TfRef.attribute<bool>(this, 'force_destroy');

  /// Reference to `instance_size` attribute.
  TfRef<String> get instanceSize =>
      TfRef.attribute<String>(this, 'instance_size');

  /// Reference to `legacy_api_keys_enabled` attribute.
  TfRef<bool> get legacyApiKeysEnabled =>
      TfRef.attribute<bool>(this, 'legacy_api_keys_enabled');

  /// Reference to `organization_id` attribute.
  TfRef<String> get organizationId =>
      TfRef.attribute<String>(this, 'organization_id');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
