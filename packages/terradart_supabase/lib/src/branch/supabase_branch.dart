// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../project/supabase_project.dart' show SupabaseProject;

/// Sensitive field paths for `supabase_branch`.
const Set<String> _supabaseBranchSensitive = <String>{
  'database.jwt_secret',
  'database.password',
};

/// Branch enum for `region`.
extension type const BranchRegion._(TfArg<String> _) implements TfArg<String> {
  BranchRegion.variable(String name) : this._(TfArg.variable(name));
  BranchRegion.expression(String template) : this._(TfArg.expression(template));
  const BranchRegion.arg(TfArg<String> arg) : this._(arg);

  static const apNortheast1 = BranchRegion._(TfArgLiteral('ap-northeast-1'));
  static const apNortheast2 = BranchRegion._(TfArgLiteral('ap-northeast-2'));
  static const apSouth1 = BranchRegion._(TfArgLiteral('ap-south-1'));
  static const apSoutheast1 = BranchRegion._(TfArgLiteral('ap-southeast-1'));
  static const apSoutheast2 = BranchRegion._(TfArgLiteral('ap-southeast-2'));
  static const caCentral1 = BranchRegion._(TfArgLiteral('ca-central-1'));
  static const euCentral1 = BranchRegion._(TfArgLiteral('eu-central-1'));
  static const euCentral2 = BranchRegion._(TfArgLiteral('eu-central-2'));
  static const euNorth1 = BranchRegion._(TfArgLiteral('eu-north-1'));
  static const euWest1 = BranchRegion._(TfArgLiteral('eu-west-1'));
  static const euWest2 = BranchRegion._(TfArgLiteral('eu-west-2'));
  static const euWest3 = BranchRegion._(TfArgLiteral('eu-west-3'));
  static const saEast1 = BranchRegion._(TfArgLiteral('sa-east-1'));
  static const usEast1 = BranchRegion._(TfArgLiteral('us-east-1'));
  static const usEast2 = BranchRegion._(TfArgLiteral('us-east-2'));
  static const usWest1 = BranchRegion._(TfArgLiteral('us-west-1'));
  static const usWest2 = BranchRegion._(TfArgLiteral('us-west-2'));

  static const List<BranchRegion> values = [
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

/// Factory wrapper for `supabase_branch`.
///
/// Creates and manages a database branch of a Supabase project: a separate
/// project with its own database, for development, testing or previews. See
/// [Branching](https://supabase.com/docs/guides/deployment/branching).
///
/// -> **Plan requirements:** Branching is available on the Pro plan and above.
/// On a Free plan, creating a branch fails. See [Supabase
/// pricing](https://supabase.com/pricing) for details.
///
/// Creating a branch waits until its database is healthy. Set `timeouts.create`
/// to change how long to wait. The first branch you create for a project also
/// turns branching on for it, which creates the project's default `Production`
/// branch. Destroying a branch deletes its database.
///
/// ~> **Note:** `database.password` and `database.jwt_secret` are stored in
/// Terraform state in plaintext. They are deprecated and will be removed in a
/// future major version. Read them with the `supabase_branch` ephemeral
/// resource instead, which doesn't store them in state. See [Sensitive data in
/// state](https://developer.hashicorp.com/terraform/language/state/sensitive-data).
final class SupabaseBranch extends Resource {
  SupabaseBranch(
    super.localName, {
    required TfArg<String> gitBranch,
    required RefTo<SupabaseProject> parentProjectRef,
    TfArg<bool>? persistent,
    BranchRegion? region,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'git_branch': gitBranch,
           'parent_project_ref': parentProjectRef.encodeAs('id'),
           'persistent': ?persistent,
           'region': ?region,
         },
       );

  static const String tfType = 'supabase_branch';

  @override
  Set<String> get sensitiveFields => _supabaseBranchSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<SupabaseBranch>`.
  RefTo<SupabaseBranch> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `git_branch` attribute.
  TfRef<String> get gitBranch => TfRef.attribute<String>(this, 'git_branch');

  /// Reference to `parent_project_ref` attribute.
  TfRef<String> get parentProjectRef =>
      TfRef.attribute<String>(this, 'parent_project_ref');

  /// Reference to `persistent` attribute.
  TfRef<bool> get persistent => TfRef.attribute<bool>(this, 'persistent');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
