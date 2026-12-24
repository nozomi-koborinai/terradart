/// Supabase quickstart — every `terradart_supabase` resource and data source
/// at the current provider pin, wired as the backend of one app.
///
/// `terradart-demo-org` and `my-firebase-project` are placeholders; replace
/// them before applying. The two secrets are Terraform variables, so their
/// values never appear in `tf-out/`.
library;

import 'dart:convert';

import 'package:terradart_supabase/auth.dart';
import 'package:terradart_supabase/branch.dart';
import 'package:terradart_supabase/data.dart';
import 'package:terradart_supabase/functions.dart';
import 'package:terradart_supabase/project.dart';
import 'package:terradart_supabase/provider.dart';

/// A Supabase project with its settings, keys, sign-in, function and branch.
final class SupabaseDemoStack extends Stack {
  SupabaseDemoStack() : super(providers: [const SupabaseProvider()]) {
    final dbPassword = variable<String>('db_password', sensitive: true);
    final resendApiKey = variable<String>('resend_api_key', sensitive: true);

    final project = add(
      SupabaseProject(
        'app',
        name: .literal('terradart-demo'),
        organizationId: .literal('terradart-demo-org'),
        region: .usEast1,
        // Write-only: the password stays out of the Terraform state. Raise the
        // version to rotate it.
        databasePassword: .databasePasswordWo(dbPassword),
        databasePasswordWoVersion: .literal(1),
      ),
    );
    add(
      SupabaseSettings(
        'app',
        projectRef: project.ref,
        api: .literal(
          jsonEncode({
            'db_schema': 'public,graphql_public',
            'db_extra_search_path': 'public,extensions',
            'max_rows': 1000,
          }),
        ),
        auth: .literal(jsonEncode({'site_url': 'https://app.example.com'})),
        sslEnforcement: .literal(true),
      ),
    );
    final appKey = add(
      SupabaseApikey(
        'app',
        projectRef: project.ref,
        name: .literal('flutter_app'),
        type: .publishable,
      ),
    );
    add(
      SupabaseThirdPartyAuth(
        'firebase',
        projectRef: project.ref,
        jwks: .oidcIssuerUrl(
          .literal('https://securetoken.google.com/my-firebase-project'),
        ),
      ),
    );

    add(
      SupabaseEdgeFunction(
        'hello',
        projectRef: project.ref,
        slug: .literal('hello'),
        entrypoint: .expression(
          r'${path.module}/../supabase/functions/hello/index.ts',
        ),
      ),
    );
    add(
      SupabaseEdgeFunctionSecrets(
        'app',
        projectRef: project.ref,
        secrets: [
          EdgeFunctionSecrets(
            name: .literal('RESEND_API_KEY'),
            value: resendApiKey,
          ),
        ],
      ),
    );

    final develop = add(
      SupabaseBranch(
        'develop',
        parentProjectRef: project.ref,
        gitBranch: .literal('develop'),
      ),
    );

    add(DataSupabaseApikeys('app', projectRef: project.ref));
    add(DataSupabaseBranch('all', parentProjectRef: project.ref));
    final bans = add(DataSupabaseNetworkBans('app', projectRef: project.ref));
    // A branch is a project of its own; `database.id` is its project ref.
    final developPooler = add(
      DataSupabasePooler(
        'develop',
        projectRef: .arg(TfRef.attribute<String>(develop, 'database.id')),
      ),
    );

    addOutput('project_ref', project.id);
    addOutput('publishable_key', appKey.apiKey, sensitive: true);
    addOutput('banned_ipv4_addresses', bans.bannedIpv4Addresses);
    addOutput('develop_pooler_urls', developPooler.url);
  }
}
