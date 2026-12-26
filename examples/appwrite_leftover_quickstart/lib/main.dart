// GENERATED — dart tool/coverage_stack.dart --lane appwrite

/// Coverage stack for the `terradart_appwrite` factories that
/// `appwrite_quickstart` does not construct, at the current pin.
/// Dummy constructor values; synth + terraform validate only.
/// Never apply.
library;

import 'package:terradart_appwrite/terradart_appwrite.dart';

final class AppwriteLeftoverStack extends Stack {
  AppwriteLeftoverStack() : super(providers: [const AppwriteProvider()]) {
    add(
      AppwriteAnalyticsAnnotation(
        'analytics_annotation',
        propertyId: .literal('leftover'),
        content: .literal('leftover'),
        date: .literal('2024-01-01T00:00:00Z'),
      ),
    );
    add(
      AppwriteAnalyticsProperty(
        'analytics_property',
        name: .literal('leftover'),
      ),
    );
    add(
      AppwriteApp(
        'app',
        name: .literal('leftover'),
        redirectUris: .literal(['leftover']),
      ),
    );
    add(AppwriteAppKey('app_key', appId: .literal('leftover')));
    add(AppwriteAppSecret('app_secret', appId: .literal('leftover')));
    add(
      AppwriteAuthTeamInstallation(
        'auth_team_installation',
        teamId: .literal('leftover'),
        appId: .literal('leftover'),
      ),
    );
    add(
      AppwriteAuthTeamMembership(
        'auth_team_membership',
        teamId: .literal('leftover'),
        member: .userId(.literal('leftover')),
        roles: .literal(['leftover']),
      ),
    );
    add(
      AppwriteAuthUserTarget(
        'auth_user_target',
        userId: .literal('leftover'),
        providerType: .email,
        identifier: .literal('leftover@example.com'),
      ),
    );
    add(AppwriteDocumentsdb('documentsdb', name: .literal('leftover')));
    add(
      AppwriteDocumentsdbCollection(
        'documentsdb_collection',
        databaseId: .literal('leftover'),
        name: .literal('leftover'),
      ),
    );
    add(
      AppwriteDocumentsdbDocument(
        'documentsdb_document',
        databaseId: .literal('leftover'),
        collectionId: .literal('leftover'),
        data: .literal('{}'),
      ),
    );
    add(
      AppwriteDocumentsdbIndex(
        'documentsdb_index',
        databaseId: .literal('leftover'),
        collectionId: .literal('leftover'),
        key: .literal('leftover'),
        type: .literal('leftover'),
        attributes: .literal(['leftover']),
      ),
    );
    add(AppwriteDomain('domain', domain: .literal('leftover.example.com')));
    add(
      AppwriteDomainNameservers(
        'domain_nameservers',
        domainId: .literal('leftover'),
      ),
    );
    add(
      AppwriteDomainNameserversVerification(
        'domain_nameservers_verification',
        domainId: .literal('leftover'),
      ),
    );
    add(
      AppwriteDomainRecord(
        'domain_record',
        domainId: .literal('leftover'),
        name: .literal('leftover'),
        type: .a,
        value: .literal('10.0.0.1'),
      ),
    );
    add(
      AppwriteMonitor(
        'monitor',
        name: .literal('leftover'),
        type: .http,
        target: .url(.literal('https://example.com')),
      ),
    );
    add(
      AppwriteOrganizationInstallation(
        'organization_installation',
        appId: .literal('leftover'),
      ),
    );
    add(
      AppwriteOrganizationMembership(
        'organization_membership',
        member: .userId(.literal('leftover')),
        roles: .literal(['leftover']),
      ),
    );
    add(AppwriteProjectAuthMethods('project_auth_methods'));
    add(AppwriteProjectAuthPolicies('project_auth_policies'));
    add(
      AppwriteProjectEmailTemplate(
        'project_email_template',
        type: .verification,
        locale: .af,
        subject: .literal('leftover'),
        message: .literal('leftover'),
      ),
    );
    add(
      AppwriteProjectEnvironment(
        'project_environment',
        name: .literal('leftover'),
      ),
    );
    add(
      AppwriteProjectLabels('project_labels', labels: .literal(['leftover'])),
    );
    add(
      AppwriteProjectLdap(
        'project_ldap',
        hosts: .literal(['leftover']),
        baseDn: .literal('leftover'),
      ),
    );
    add(
      AppwriteProjectMockPhone(
        'project_mock_phone',
        number: .literal('+12025550123'),
        otp: Sensitive.expression(r'${sensitive("123456")}'),
      ),
    );
    add(
      AppwriteProjectOauthProvider(
        'project_oauth_provider',
        providerId: .amazon,
      ),
    );
    add(
      AppwriteProjectPlatform(
        'project_platform',
        name: .literal('leftover'),
        type: .web,
        identifier: .hostname(.literal('leftover.example.com')),
      ),
    );
    add(AppwriteProjectPrefs('project_prefs', prefs: .literal('{}')));
    add(AppwriteProjectProtocols('project_protocols'));
    add(AppwriteProjectServices('project_services'));
    add(
      AppwriteProjectSmtp(
        'project_smtp',
        host: .literal('leftover'),
        port: .literal(1),
        senderEmail: .literal('leftover@example.com'),
      ),
    );
    add(
      AppwriteProjectVariable(
        'project_variable',
        key: .literal('leftover'),
        value: .value(Sensitive.expression(r'${sensitive("leftover")}')),
      ),
    );
    add(
      AppwriteStorageFileToken(
        'storage_file_token',
        bucketId: .literal('leftover'),
        fileId: .literal('leftover'),
      ),
    );
    add(AppwriteVectorsdb('vectorsdb', name: .literal('leftover')));
    add(
      AppwriteVectorsdbCollection(
        'vectorsdb_collection',
        databaseId: .literal('leftover'),
        name: .literal('leftover'),
        dimension: .literal(1),
      ),
    );
    add(
      AppwriteVectorsdbDocument(
        'vectorsdb_document',
        databaseId: .literal('leftover'),
        collectionId: .literal('leftover'),
        data: .literal('{}'),
      ),
    );
    add(
      AppwriteVectorsdbIndex(
        'vectorsdb_index',
        databaseId: .literal('leftover'),
        collectionId: .literal('leftover'),
        key: .literal('leftover'),
        type: .literal('leftover'),
        attributes: .literal(['leftover']),
      ),
    );
    add(AppwriteWafRule('waf_rule', name: .literal('leftover'), type: .bypass));
    add(
      DataAppwriteAnalyticsProperty(
        'analytics_property',
        id: .literal('leftover'),
      ),
    );
    add(DataAppwriteDocumentsdb('documentsdb', id: .literal('leftover')));
    add(DataAppwriteDocumentsdbSpecifications('documentsdb_specifications'));
    add(
      DataAppwriteDomain(
        'domain',
        identifier: .domain(.literal('leftover.example.com')),
      ),
    );
    add(DataAppwriteEscalation('escalation', id: .literal('leftover')));
    add(DataAppwriteMonitor('monitor', id: .literal('leftover')));
    add(DataAppwriteProject('project', id: .literal('leftover')));
    add(
      DataAppwriteProxyRule(
        'proxy_rule',
        identifier: .domain(.literal('leftover.example.com')),
      ),
    );
    add(DataAppwriteVectorsdb('vectorsdb', id: .literal('leftover')));
    add(DataAppwriteVectorsdbSpecifications('vectorsdb_specifications'));
    add(DataAppwriteWafRule('waf_rule', id: .literal('leftover')));
  }
}
