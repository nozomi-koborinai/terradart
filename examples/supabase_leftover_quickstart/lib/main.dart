// GENERATED — dart tool/coverage_stack.dart --lane supabase
// ignore_for_file: unused_element

/// Coverage stack for leftover Supabase factories at the current pin.
/// Dummy constructor values; synth + terraform validate only.
/// Never apply.
library;

import 'package:terradart_supabase/terradart_supabase.dart';

final class SupabaseLeftoverStack extends Stack {
  SupabaseLeftoverStack() : super(providers: [const SupabaseProvider()]) {
    const leftover = 'leftover';

    final leftoverSecret = variable<String>('leftover_secret', sensitive: true);

    add(
      SupabaseApikey(
        'apikey',
        name: .literal(leftover),
        projectRef: .literal(leftover),
      ),
    );

    add(
      SupabaseBranch(
        'branch',
        gitBranch: .literal(leftover),
        parentProjectRef: .literal(leftover),
      ),
    );

    add(
      SupabaseEdgeFunction(
        'edge_function',
        entrypoint: .literal(leftover),
        projectRef: .literal(leftover),
        slug: .literal(leftover),
      ),
    );

    add(
      SupabaseEdgeFunctionSecrets(
        'edge_function_secrets',
        projectRef: .literal(leftover),
        secrets: [
          EdgeFunctionSecrets(name: .literal(leftover), value: leftoverSecret),
        ],
      ),
    );

    add(
      SupabaseProject(
        'project',
        databasePassword: .databasePassword(leftoverSecret),
        name: .literal(leftover),
        organizationId: .literal(leftover),
        region: .apNortheast1,
      ),
    );

    add(SupabaseSettings('settings', projectRef: .literal(leftover)));

    add(
      SupabaseThirdPartyAuth(
        'third_party_auth',
        jwks: .oidcIssuerUrl(.literal('https://example.com')),
        projectRef: .literal(leftover),
      ),
    );

    add(DataSupabaseApikeys('d_apikeys', projectRef: .literal(leftover)));

    add(DataSupabaseBranch('d_branch', parentProjectRef: .literal(leftover)));

    add(
      DataSupabaseNetworkBans('d_network_bans', projectRef: .literal(leftover)),
    );

    add(DataSupabasePooler('d_pooler', projectRef: .literal(leftover)));
  }
}
