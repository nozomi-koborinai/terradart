// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../project/appwrite_project.dart' show AppwriteProject;

/// Sensitive field paths for `appwrite_project_environment`.
const Set<String> _appwriteProjectEnvironmentSensitive = <String>{};

/// Project Environment enum for `resources`.
extension type const ProjectEnvironmentResources._(TfArg<String> _)
    implements TfArg<String> {
  ProjectEnvironmentResources.variable(String name)
    : this._(TfArg.variable(name));
  ProjectEnvironmentResources.expression(String template)
    : this._(TfArg.expression(template));
  const ProjectEnvironmentResources.arg(TfArg<String> arg) : this._(arg);
  ProjectEnvironmentResources.allOf(TfArg<List<String>> whole)
    : this._(TfArgAll(whole));

  static const user = ProjectEnvironmentResources._(TfArgLiteral('user'));
  static const team = ProjectEnvironmentResources._(TfArgLiteral('team'));
  static const membership = ProjectEnvironmentResources._(
    TfArgLiteral('membership'),
  );
  static const authMethods = ProjectEnvironmentResources._(
    TfArgLiteral('auth-methods'),
  );
  static const policies = ProjectEnvironmentResources._(
    TfArgLiteral('policies'),
  );
  static const oauth2Provider = ProjectEnvironmentResources._(
    TfArgLiteral('oauth2-provider'),
  );
  static const database = ProjectEnvironmentResources._(
    TfArgLiteral('database'),
  );
  static const documentsdb = ProjectEnvironmentResources._(
    TfArgLiteral('documentsdb'),
  );
  static const vectorsdb = ProjectEnvironmentResources._(
    TfArgLiteral('vectorsdb'),
  );
  static const table = ProjectEnvironmentResources._(TfArgLiteral('table'));
  static const collection = ProjectEnvironmentResources._(
    TfArgLiteral('collection'),
  );
  static const column = ProjectEnvironmentResources._(TfArgLiteral('column'));
  static const attribute = ProjectEnvironmentResources._(
    TfArgLiteral('attribute'),
  );
  static const indexCase = ProjectEnvironmentResources._(TfArgLiteral('index'));
  static const row = ProjectEnvironmentResources._(TfArgLiteral('row'));
  static const document = ProjectEnvironmentResources._(
    TfArgLiteral('document'),
  );
  static const bucket = ProjectEnvironmentResources._(TfArgLiteral('bucket'));
  static const file = ProjectEnvironmentResources._(TfArgLiteral('file'));
  static const function = ProjectEnvironmentResources._(
    TfArgLiteral('function'),
  );
  static const environmentVariable = ProjectEnvironmentResources._(
    TfArgLiteral('environment-variable'),
  );
  static const deployment = ProjectEnvironmentResources._(
    TfArgLiteral('deployment'),
  );
  static const site = ProjectEnvironmentResources._(TfArgLiteral('site'));
  static const siteVariable = ProjectEnvironmentResources._(
    TfArgLiteral('site-variable'),
  );
  static const siteDeployment = ProjectEnvironmentResources._(
    TfArgLiteral('site-deployment'),
  );
  static const provider = ProjectEnvironmentResources._(
    TfArgLiteral('provider'),
  );
  static const topic = ProjectEnvironmentResources._(TfArgLiteral('topic'));
  static const subscriber = ProjectEnvironmentResources._(
    TfArgLiteral('subscriber'),
  );
  static const platform = ProjectEnvironmentResources._(
    TfArgLiteral('platform'),
  );
  static const smtp = ProjectEnvironmentResources._(TfArgLiteral('smtp'));
  static const projectVariable = ProjectEnvironmentResources._(
    TfArgLiteral('project-variable'),
  );
  static const projectProtocols = ProjectEnvironmentResources._(
    TfArgLiteral('project-protocols'),
  );
  static const projectLabels = ProjectEnvironmentResources._(
    TfArgLiteral('project-labels'),
  );
  static const projectServices = ProjectEnvironmentResources._(
    TfArgLiteral('project-services'),
  );
  static const projectEmailTemplate = ProjectEnvironmentResources._(
    TfArgLiteral('project-email-template'),
  );

  static const List<ProjectEnvironmentResources> values = [
    user,
    team,
    membership,
    authMethods,
    policies,
    oauth2Provider,
    database,
    documentsdb,
    vectorsdb,
    table,
    collection,
    column,
    attribute,
    indexCase,
    row,
    document,
    bucket,
    file,
    function,
    environmentVariable,
    deployment,
    site,
    siteVariable,
    siteDeployment,
    provider,
    topic,
    subscriber,
    platform,
    smtp,
    projectVariable,
    projectProtocols,
    projectLabels,
    projectServices,
    projectEmailTemplate,
  ];
}

/// Factory wrapper for `appwrite_project_environment`.
///
/// Manages an environment of a project, such as staging: a separate project in
/// the same organization and region, with its own resources and users, billed
/// under the project it belongs to. Appwrite Cloud only.
final class AppwriteProjectEnvironment extends Resource {
  AppwriteProjectEnvironment(
    super.localName, {
    required TfArg<String> name,
    RefTo<AppwriteProject>? projectId,
    List<ProjectEnvironmentResources>? resources,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'name': name,
           'project_id': ?projectId?.encodeAs('id'),
           'resources': ?resources?.encode(),
         },
       );

  static const String tfType = 'appwrite_project_environment';

  @override
  Set<String> get sensitiveFields => _appwriteProjectEnvironmentSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AppwriteProjectEnvironment>`.
  RefTo<AppwriteProjectEnvironment> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `created_at` attribute.
  TfRef<String> get createdAt => TfRef.attribute<String>(this, 'created_at');

  /// Reference to `updated_at` attribute.
  TfRef<String> get updatedAt => TfRef.attribute<String>(this, 'updated_at');

  /// Reference to `project_id` attribute.
  TfRef<String> get projectId => TfRef.attribute<String>(this, 'project_id');

  /// Reference to `resources` attribute.
  TfRef<List<String>> get resources =>
      TfRef.attribute<List<String>>(this, 'resources');
}
