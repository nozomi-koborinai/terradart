import 'package:terradart_codegen/src/codegen/naming.dart';
import 'package:terradart_codegen/src/codegen/providers/provider_registry.dart';
import 'package:test/test.dart';

void main() {
  group('Naming', () {
    test('snakeToCamel', () {
      expect(
        snakeToCamel('message_retention_duration'),
        'messageRetentionDuration',
      );
      expect(snakeToCamel('id'), 'id');
      expect(snakeToCamel('kms_key_name'), 'kmsKeyName');
    });

    test('snakeToPascal', () {
      expect(snakeToPascal('google_pubsub_topic'), 'GooglePubsubTopic');
      expect(snakeToPascal('schema_settings'), 'SchemaSettings');
    });

    test('empty segments, digits and non-ASCII letters', () {
      expect(snakeToCamel(''), '');
      expect(snakeToCamel('__a__b_'), 'AB');
      expect(snakeToPascal('_9_lives'), '9Lives');
      expect(snakeToCamel('a_9b'), 'a9b');
      expect(snakeToPascal('élan__vital'), 'ÉlanVital');
      expect(snakeToCamel('max_élan'), 'maxÉlan');
    });

    test('terraformAbstractClassName prefixes \$', () {
      expect(
        terraformAbstractClassName('google_pubsub_topic'),
        r'$GooglePubsubTopic',
      );
    });

    test('nestedAbstractClassName prefixes \$ and PascalCases', () {
      expect(nestedAbstractClassName('schema_settings'), r'$SchemaSettings');
    });

    test('shortResourcePascal strips the google_ prefix then PascalCases', () {
      expect(
        shortResourcePascal('google_app_engine_domain_mapping'),
        'AppEngineDomainMapping',
      );
    });

    test('shortResourcePascal strips cloudflare_ and appwrite_ prefixes', () {
      expect(shortResourcePascal('cloudflare_zone'), 'Zone');
      expect(shortResourcePascal('cloudflare_dns_record'), 'DnsRecord');
      expect(shortResourcePascal('appwrite_project'), 'Project');
    });

    test('shortResourcePascal strips the aws_ prefix', () {
      expect(shortResourcePascal('aws_lambda_function'), 'LambdaFunction');
      expect(shortResourcePascal('aws_s3_bucket'), 'S3Bucket');
    });

    test(
      'shortResourcePascal leaves an unregistered prefix in the Pascal name',
      () {
        expect(shortResourcePascal('foo_bar'), 'FooBar');
      },
    );

    test('shortResourcePascal strips every registered provider prefix', () {
      for (final rules in providerRulesById.values) {
        expect(
          shortResourcePascal('${rules.terraformTypePrefix}widget'),
          'Widget',
          reason: rules.providerId,
        );
      }
    });

    test('shortResourcePascal strips a prefix passed by the caller', () {
      expect(
        shortResourcePascal('azurerm_resource_group', prefixes: ['azurerm_']),
        'ResourceGroup',
      );
      expect(
        shortResourcePascal(
          'google_beta_widget',
          prefixes: ['google_', 'google_beta_'],
        ),
        'Widget',
      );
    });

    test(
      'enumName builds Pascal name and screaming-snake to camel members',
      () {
        final e = enumName(
          resourceType: 'google_pubsub_topic',
          fieldPath: 'schema_settings.encoding',
          members: const ['ENCODING_UNSPECIFIED', 'JSON', 'BINARY'],
        );
        expect(e.dartName, 'PubsubTopicEncoding');
        expect(e.dartMembers, ['encodingUnspecified', 'json', 'binary']);
      },
    );

    test('resourceFileName converts to snake-case .dart name', () {
      expect(
        resourceFileName('google_pubsub_topic'),
        'google_pubsub_topic.dart',
      );
    });

    test('screamingToCamel converts without collision', () {
      expect(screamingToCamel('AUTOMATIC'), 'automatic');
      expect(screamingToCamel('ENCODING_UNSPECIFIED'), 'encodingUnspecified');
      expect(screamingToCamel('connect-failure'), 'connectFailure');
    });

    test('screamingToCamel appends Case on a reserved-word collision', () {
      expect(screamingToCamel('DEFAULT'), 'defaultCase');
      expect(screamingToCamel('IN'), 'inCase');
    });

    test('safeDartIdentifier suffixes reserved words with Case', () {
      expect(safeDartIdentifier('default'), 'defaultCase');
      expect(safeDartIdentifier('enum'), 'enumCase');
      expect(safeDartIdentifier('displayName'), 'displayName');
    });

    test('snakeToDartIdent reserves default', () {
      expect(snakeToDartIdent('default'), 'defaultCase');
      expect(snakeToDartIdent('zone_id'), 'zoneId');
    });

    test('dataSourceClassName prefixes Data except google_project', () {
      expect(
        dataSourceClassName('google_compute_network'),
        'DataGoogleComputeNetwork',
      );
      expect(dataSourceClassName('google_project'), 'DataGoogleProject');
    });

    test('enumName carries the reserved-word-safe member through', () {
      final e = enumName(
        resourceType: 'google_compute_router',
        fieldPath: 'advertise_mode',
        members: const ['DEFAULT', 'CUSTOM'],
      );
      expect(e.dartMembers, ['defaultCase', 'custom']);
    });
  });

  group('enumMemberNames', () {
    test('keeps screamingToCamel for every legal value set', () {
      expect(
        enumMemberNames(['ENCODING_UNSPECIFIED', 'connect-failure', 'default']),
        ['encodingUnspecified', 'connectFailure', 'defaultCase'],
      );
    });
    test('names values screamingToCamel cannot', () {
      expect(
        enumMemberNames([
          '1.2',
          '12',
          '404-page',
          '@cf/meta/llama-3-8b',
          'thresholds.\$key',
          '<=',
          '>',
          '',
          '*',
        ]),
        [
          'v1p2',
          'v12',
          'v404Page',
          'cfMetaLlama3x8b',
          'thresholdsKey',
          'lte',
          'gt',
          'empty',
          'value',
        ],
      );
    });
    test('suffixes enum-reserved members', () {
      expect(enumMemberNames(['values', 'index', 'override', 'name']), [
        'valuesCase',
        'indexCase',
        'overrideCase',
        'name',
      ]);
    });
    test('dedupes collisions in value order', () {
      expect(enumMemberNames(['a b', 'a.b', 'a/b']), ['aB', 'aB2', 'aB3']);
    });
    test('keeps lower-to-upper word breaks without touching anything else', () {
      expect(
        enumMemberNames([
          'ReadWrite',
          'FileStorage',
          'rateLimit',
          'HTTPSOnly',
          'S3Bucket',
          'SystemAssigned, UserAssigned',
          'AWS::SecretsManager::Secret',
        ]),
        [
          'readWrite',
          'fileStorage',
          'rateLimit',
          'httpsonly',
          's3bucket',
          'systemAssignedUserAssigned',
          'awsSecretsManagerSecret',
        ],
      );
    });
    test(
      'handles word-break collisions with siblings and reserved members',
      () {
        expect(
          enumMemberNames([
            'ReadWrite',
            'read_write',
            'HashCode',
            'ToString',
            'to_string',
          ]),
          [
            'readWrite',
            'readWrite2',
            'hashCodeCase',
            'toStringCase',
            'toStringCase2',
          ],
        );
      },
    );
  });
}
