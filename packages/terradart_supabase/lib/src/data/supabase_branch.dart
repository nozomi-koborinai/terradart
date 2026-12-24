// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../branch/supabase_branch.dart';
import '../project/supabase_project.dart' show SupabaseProject;

/// Sensitive field paths for `supabase_branch`.
const Set<String> _supabaseBranchSensitive = <String>{};

/// Factory wrapper for `supabase_branch`.
///
/// Lists the database branches of a project, not including its default
/// (production) branch. The set is empty when the project has no other
/// branches.
///
/// ~> **Upcoming change:** This data source returns every branch of a project,
/// so in a future release it will be available as `supabase_branches`, and
/// `supabase_branch` will return a single branch.
///
/// -> **Plan requirements:** Branching is available on the Pro plan and above.
/// See [Supabase pricing](https://supabase.com/pricing) for details.
final class DataSupabaseBranch extends Data {
  DataSupabaseBranch(
    super.localName, {
    required RefTo<SupabaseProject> parentProjectRef,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {'parent_project_ref': parentProjectRef.encodeAs('id')},
       );

  static const String tfType = 'supabase_branch';

  @override
  Set<String> get sensitiveFields => _supabaseBranchSensitive;

  /// A reference to the `supabase_branch` this data source reads, for
  /// arguments typed `RefTo<SupabaseBranch>`.
  RefTo<SupabaseBranch> get ref => refAs<SupabaseBranch>();

  /// Reference to `parent_project_ref` attribute.
  TfRef<String> get parentProjectRef =>
      TfRef.attribute<String>(this, 'parent_project_ref');
}
