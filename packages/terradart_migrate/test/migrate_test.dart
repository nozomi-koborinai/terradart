import 'dart:convert';
import 'dart:io';

import 'package:terradart_appwrite/provider.dart'
    show kAppwriteProviderVersionConstraint;
import 'package:terradart_aws/provider.dart' show kAwsProviderVersionConstraint;
import 'package:terradart_azure/provider.dart'
    show kAzureProviderVersionConstraint;
import 'package:terradart_cloudflare/provider.dart'
    show kCloudflareProviderVersionConstraint;
import 'package:terradart_hcl/terradart_hcl.dart';
import 'package:terradart_migrate/terradart_migrate.dart';
import 'package:terradart_supabase/provider.dart'
    show kSupabaseProviderVersionConstraint;
import 'package:test/test.dart';

MigrationResult _migrateJson(
  Map<String, Object?> json, {
  String name = 'demo',
}) => migrateModule(
  TfModule.fromTfJson(jsonEncode(json), fileName: 'main.tf.json'),
  name: name,
  format: false,
);

MigrationResult _migrateHcl(String hcl, {String name = 'demo'}) =>
    migrateModule(
      TfModule.fromHcl(hcl, fileName: 'main.tf'),
      name: name,
      format: false,
    );

const _google = {
  'required_version': '>= 1.11.0',
  'required_providers': {
    'google': {'source': 'hashicorp/google', 'version': '~> 8.0'},
  },
};

void main() {
  group('passthrough slots', () {
    test('a bare Map parameter takes the collection itself', () {
      const manifest = MigrateManifest(
        package: 'terradart_google',
        entries: [
          MigrateEntry(
            tfType: 'google_x_instance',
            className: 'GoogleXInstance',
            barrel: 'instance',
            kind: CatalogKind.resource,
            slots: [
              MigrateSlot(
                tfName: 'settings',
                dartName: 'settings',
                kind: MigrateSlotKind.helper,
                required: true,
                wrapped: false,
                helper: 'XInstanceSettings',
              ),
            ],
            getters: [],
          ),
        ],
        helpers: {
          'XInstanceSettings': MigrateHelper(
            className: 'XInstanceSettings',
            slots: [
              MigrateSlot(
                tfName: 'tier',
                dartName: 'tier',
                kind: MigrateSlotKind.scalar,
                required: true,
                dartType: 'String',
              ),
              MigrateSlot(
                tfName: '',
                dartName: 'advancedExtra',
                kind: MigrateSlotKind.passthrough,
                required: false,
                wrapped: false,
                merged: true,
                dartType: 'Map<String, Object?>',
              ),
            ],
          ),
        },
        enums: {},
      );
      final r = migrateModule(
        TfModule.fromTfJson(
          jsonEncode({
            'terraform': _google,
            'resource': {
              'google_x_instance': {
                'primary': {
                  'settings': [
                    {
                      'tier': 'db-f1-micro',
                      'insights_config': [
                        {
                          'query_insights_enabled': true,
                          'query_string_length': 1024,
                        },
                      ],
                    },
                  ],
                },
              },
            },
          }),
          fileName: 'main.tf.json',
        ),
        name: 'demo',
        format: false,
        manifests: const [manifest],
      );
      expect(r.report.isComplete, isTrue, reason: r.report.renderText());
      expect(
        r.stackSource,
        contains(
          "advancedExtra: {'insights_config': [{'query_insights_enabled': "
          "true, 'query_string_length': 1024}]}",
        ),
      );
      expect(r.stackSource, isNot(contains('advancedExtra: .literal(')));
    });

    test(
      'a TfArg<Map> parameter keeps TfArg.literal, from tf.json and HCL',
      () {
        const expected =
            'objectLock: .objectLockConfiguration('
            ".literal({'object_lock_enabled': 'Enabled'}))";
        final aws = {
          'required_providers': {
            'aws': {
              'source': 'hashicorp/aws',
              'version': kAwsProviderVersionConstraint,
            },
          },
        };
        final json = _migrateJson({
          'terraform': aws,
          'resource': {
            'aws_s3_bucket': {
              'logs': {
                'bucket': 'logs',
                'object_lock_configuration': {'object_lock_enabled': 'Enabled'},
              },
            },
          },
        });
        expect(
          json.report.isComplete,
          isTrue,
          reason: json.report.renderText(),
        );
        expect(json.stackSource, contains(expected));

        final hcl = _migrateHcl('''
terraform {
  required_providers {
    aws = { source = "hashicorp/aws", version = "$kAwsProviderVersionConstraint" }
  }
}

resource "aws_s3_bucket" "logs" {
  bucket = "logs"
  object_lock_configuration {
    object_lock_enabled = "Enabled"
  }
}
''');
        expect(hcl.report.isComplete, isTrue, reason: hcl.report.renderText());
        expect(hcl.stackSource, contains(expected));

        final listForm = _migrateJson({
          'terraform': aws,
          'resource': {
            'aws_s3_bucket': {
              'logs': {
                'bucket': 'logs',
                'object_lock_configuration': [
                  {'object_lock_enabled': 'Enabled'},
                ],
              },
            },
          },
        });
        expect(listForm.stackSource, contains(expected));
      },
    );
  });

  group('pubsub_quickstart synth output', () {
    final file = File('test/fixtures/pubsub_quickstart.tf.json');
    final result = migrateModule(
      TfModule.fromTfJson(file.readAsStringSync(), fileName: file.path),
      name: 'pubsub_quickstart',
      format: false,
    );
    final formatted = migrateModule(
      TfModule.fromTfJson(file.readAsStringSync(), fileName: file.path),
      name: 'pubsub_quickstart',
    );

    test('migrates every block', () {
      expect(
        result.report.isComplete,
        isTrue,
        reason: result.report.renderText(),
      );
      expect(
        result.report.migratedAddresses,
        containsAll([
          'provider.google',
          'terraform.required_version',
          'google_pubsub_topic.orders',
          'google_pubsub_subscription.orders_push',
          'data.google_project.current',
          'output.ORDERS_TOPIC_ID',
        ]),
      );
      expect(result.report.packages, ['terradart_google']);
      expect(result.report.warnings, isEmpty);
    });

    test('emits the quickstart shape', () {
      final src = result.stackSource;
      expect(result.stackClass, 'PubsubQuickstartStack');
      expect(src, contains("import 'package:terradart_google/pubsub.dart';"));
      expect(
        src,
        contains(
          "const GoogleProvider(project: 'ci-test-project-id', region: 'us-central1')",
        ),
      );
      expect(src, contains("requiredVersion: '>= 1.11.0'"));
      expect(src, contains('topic: orders.ref,'));
      expect(src, contains('.protocolBuffer'));
      expect(src, contains('.pushConfig(.new('));
      expect(src, contains('ackDeadlineSeconds: .literal(60)'));
      expect(src, contains('members: .literal([ordersPublisher.principal])'));
      expect(src, contains('dependsOn: [ordersProto, ordersPublisher]'));
      expect(
        src,
        contains(
          r"r'serviceAccount:service-${data.google_project.current.number}@gcp-sa-pubsub.iam.gserviceaccount.com'",
        ),
      );
      expect(src, contains("add(DataGoogleProject('current'))"));
      expect(src, contains("addOutput('ORDERS_TOPIC_ID', orders.id);"));
      expect(src, isNot(contains('appExports')));
      expect(src, isNot(contains('final ordersPush =')));
      expect(src, contains('final orders = add('));
    });

    test('formats the Stack and writes the package files', () {
      expect(formatted.stackSource, isNot(equals(result.stackSource)));
      expect(
        formatted.stackSource,
        contains('final class PubsubQuickstartStack extends Stack {'),
      );
      expect(
        result.files.keys,
        containsAll([
          'lib/pubsub_quickstart_stack.dart',
          'bin/infra.dart',
          'pubspec.yaml',
        ]),
      );
      expect(
        result.files['pubspec.yaml'],
        contains('terradart_google: ^$packageVersion'),
      );
      expect(
        result.files['bin/infra.dart'],
        contains('runStack(args, () => PubsubQuickstartStack()'),
      );
    });
  });

  group('IAM principals', () {
    final result = _migrateJson({
      'terraform': _google,
      'variable': {
        'admins': {'type': 'list(string)'},
      },
      'resource': {
        'google_service_account': {
          'runtime': {'account_id': 'runtime'},
        },
        'google_pubsub_topic': {
          'orders': {'name': 'orders'},
        },
        'google_pubsub_topic_iam_member': {
          'runtime': {
            'topic': r'${google_pubsub_topic.orders.name}',
            'role': 'roles/pubsub.publisher',
            'member': r'${google_service_account.runtime.member}',
          },
          'public': {
            'topic': r'${google_pubsub_topic.orders.name}',
            'role': 'roles/pubsub.subscriber',
            'member': 'allUsers',
          },
          'agent': {
            'topic': r'${google_pubsub_topic.orders.name}',
            'role': 'roles/pubsub.viewer',
            'member': r'serviceAccount:${google_service_account.runtime.email}',
          },
        },
        'google_pubsub_topic_iam_binding': {
          'viewers': {
            'topic': r'${google_pubsub_topic.orders.name}',
            'role': 'roles/viewer',
            'members': [
              'user:a@example.com',
              'group:sre@example.com',
              'deleted:user:b@example.com?uid=1',
              r'${google_service_account.runtime.member}',
            ],
          },
          'editors': {
            'topic': r'${google_pubsub_topic.orders.name}',
            'role': 'roles/editor',
            'members': r'${var.admins}',
          },
        },
      },
    });
    final src = result.stackSource;

    test('migrates every block', () {
      expect(
        result.report.isComplete,
        isTrue,
        reason: result.report.renderText(),
      );
    });

    test("a block's member reads its principal getter", () {
      expect(src, contains('member: runtime.principal)'));
    });

    test('a literal takes the named constructor of its kind', () {
      expect(src, contains('member: .allUsers)'));
      expect(
        src,
        contains(
          "members: .literal([.user('a@example.com'), "
          ".group('sre@example.com'), ",
        ),
      );
      expect(src, contains(".literal('deleted:user:b@example.com?uid=1')"));
      expect(src, contains('runtime.principal]'));
    });

    test('a template and a whole-list variable stay as they are', () {
      expect(
        src,
        contains(
          r"member: .arg(.expression(r'serviceAccount:${google_service_account.runtime.email}')))",
        ),
      );
      expect(src, contains("members: .variable('admins'))"));
    });
  });

  group('Appwrite permissions', () {
    final result = _migrateJson({
      'terraform': {
        'required_version': '>= 1.11.0',
        'required_providers': {
          'appwrite': {
            'source': 'appwrite/appwrite',
            'version': '2.0.0-beta.1',
          },
        },
      },
      'variable': {
        'grants': {'type': 'list(string)'},
      },
      'resource': {
        'appwrite_auth_team': {
          'editors': {'name': 'Editors'},
        },
        'appwrite_auth_user': {
          'ann': {'name': 'Ann'},
        },
        'appwrite_storage_bucket': {
          'uploads': {
            'name': 'Uploads',
            'permissions': [
              'read("any")',
              'create("users/verified")',
              'update("user:u1")',
              'delete("team:t1/owner")',
              'write("label:admin")',
              'read("member:m1")',
              'read("guests")',
              'read("somebody")',
              'share("any")',
              r'write("team:${appwrite_auth_team.editors.id}")',
              r'delete("team:${appwrite_auth_team.editors.id}/owner")',
              r'update("user:${appwrite_auth_user.ann.id}/verified")',
              r'read("user:${appwrite_auth_user.ann.id}/other")',
              r'read("user:${appwrite_auth_team.editors.id}")',
              r'read("team:${appwrite_auth_team.editors.name}")',
              r'read("team:x-${appwrite_auth_team.editors.id}")',
            ],
          },
        },
        'appwrite_tablesdb_table': {
          'orders': {
            'name': 'orders',
            'database_id': 'db',
            'permissions': r'${var.grants}',
          },
        },
      },
    });
    final src = result.stackSource;

    test('migrates every block', () {
      expect(
        result.report.isComplete,
        isTrue,
        reason: result.report.renderText(),
      );
    });

    test('a literal takes the named constructors of its action and role', () {
      expect(
        src,
        contains(
          'permissions: .literal([.read(.any), '
          '.create(.users(verified: true)), '
          ".update(.user(.literal('u1'))), "
          ".delete(.team(.literal('t1'), role: 'owner')), "
          ".write(.label('admin')), "
          ".read(.member('m1')), "
          '.read(.guests), ',
        ),
      );
    });

    test('a role or action it does not spell stays a literal', () {
      expect(src, contains(""".literal('read("somebody")')"""));
      expect(src, contains(""".literal('share("any")')"""));
    });

    test("an id inside the string is the team's or user's ref", () {
      expect(src, contains('.write(.team(editors.ref))'));
      expect(src, contains(".delete(.team(editors.ref, role: 'owner'))"));
      expect(src, contains('.update(.user(ann.ref, verified: true))'));
    });

    test('another template and a whole-list variable stay as they are', () {
      for (final permission in [
        r'read("user:${appwrite_auth_user.ann.id}/other")',
        r'read("user:${appwrite_auth_team.editors.id}")',
        r'read("team:${appwrite_auth_team.editors.name}")',
        r'read("team:x-${appwrite_auth_team.editors.id}")',
      ]) {
        expect(src, contains("arg(.expression(r'$permission'))"));
      }
      expect(src, contains("permissions: .variable('grants')"));
    });
  });

  group('kept in Terraform, with a reason', () {
    Map<String, Object?> module(
      Map<String, Object?> body, {
      String type = 'google_pubsub_topic',
    }) => {
      'terraform': _google,
      'resource': {
        type: {'x': body},
      },
    };

    String reasonOf(MigrationResult r, String address) =>
        r.report.kept.singleWhere((k) => k.address == address).reason;

    test('a type outside every catalog', () {
      final r = _migrateJson(
        module({'name': 'x'}, type: 'azuread_application'),
      );
      expect(
        reasonOf(r, 'azuread_application.x'),
        contains('no curated factory'),
      );
      expect(r.stackSource, isNot(contains('azuread_application')));
    });

    test('a kept block the Stack reads is declared external', () {
      final r = _migrateJson({
        'terraform': _google,
        'resource': {
          'google_pubsub_topic': {
            'kept': {'name': 'k', 'count': r'${var.n}'},
            'unread': {'name': 'u', 'count': r'${var.n}'},
            'bare': {'name': 'b', 'count': r'${var.n}'},
            'reader': {'name': r'${google_pubsub_topic.kept[0].name}-r'},
            'counter': {'name': r'n-${length(google_pubsub_topic.bare)}'},
          },
        },
      });
      expect(
        r.report.kept.map((k) => k.address),
        containsAll(['google_pubsub_topic.kept', 'google_pubsub_topic.unread']),
      );
      expect(
        r.stackSource,
        allOf(
          contains("addExternalBlock('google_pubsub_topic.kept');"),
          contains("addExternalBlock('google_pubsub_topic.bare');"),
        ),
      );
      expect(r.stackSource, isNot(contains('google_pubsub_topic.unread')));
    });

    test('count / for_each / dynamic / provisioner', () {
      expect(
        reasonOf(
          _migrateJson(module({'name': 'x', 'count': r'${var.n}'})),
          'google_pubsub_topic.x',
        ),
        contains('count = var.n is not a literal number'),
      );
      expect(
        reasonOf(
          _migrateJson(
            module({'name': 'x', 'for_each': r'${toset(var.names)}'}),
          ),
          'google_pubsub_topic.x',
        ),
        contains('for_each = toset(var.names) is not a literal'),
      );
      expect(
        reasonOf(
          _migrateJson(
            module({
              'name': 'x',
              'provisioner': {
                'local-exec': {'command': 'true'},
              },
            }),
          ),
          'google_pubsub_topic.x',
        ),
        contains('provisioner'),
      );
    });

    test('an argument with no Dart parameter', () {
      final r = _migrateJson(module({'name': 'x', 'no_such_arg': 1}));
      expect(reasonOf(r, 'google_pubsub_topic.x'), contains('"no_such_arg"'));
    });

    test('a required argument that is missing', () {
      final r = _migrateJson(
        module({
          'labels': {'a': 'b'},
        }),
      );
      expect(
        reasonOf(r, 'google_pubsub_topic.x'),
        contains('required argument "name"'),
      );
    });

    test('an enum template that names no member', () {
      final r = _migrateJson({
        'terraform': _google,
        'resource': {
          'google_pubsub_schema': {
            's': {'name': 's', 'type': r'$${YAML}'},
          },
        },
      });
      expect(
        reasonOf(r, 'google_pubsub_schema.s'),
        contains(r'"${YAML}" is not a member of PubsubSchemaType'),
      );
    });

    group('an at-most-one sealed slot', () {
      const manifest = MigrateManifest(
        package: 'terradart_google',
        entries: [
          MigrateEntry(
            tfType: 'google_x_thing',
            className: 'GoogleXThing',
            barrel: 'thing',
            kind: CatalogKind.resource,
            slots: [
              MigrateSlot(
                tfName: 'name',
                dartName: 'name',
                kind: MigrateSlotKind.scalar,
                required: true,
                dartType: 'String',
              ),
              MigrateSlot(
                tfName: '',
                dartName: 'contentOrData',
                kind: MigrateSlotKind.sealed,
                required: false,
                wrapped: false,
                merged: true,
                variants: {
                  'content': 'XThingContentOption',
                  'data': 'XThingContentOrDataData',
                },
              ),
            ],
            getters: [],
          ),
        ],
        helpers: {
          'XThingContentOption': MigrateHelper(
            className: 'XThingContentOption',
            slots: [
              MigrateSlot(
                tfName: 'content',
                dartName: 'content',
                kind: MigrateSlotKind.scalar,
                required: true,
                dartType: 'String',
              ),
            ],
          ),
          'XThingContentOrDataData': MigrateHelper(
            className: 'XThingContentOrDataData',
            slots: [
              MigrateSlot(
                tfName: 'data',
                dartName: 'data',
                kind: MigrateSlotKind.scalar,
                required: true,
                positional: true,
                dartType: 'String',
              ),
            ],
            shorthand: 'data',
          ),
        },
        enums: {},
      );
      MigrationResult migrate(Map<String, Object?> body) => migrateModule(
        TfModule.fromTfJson(
          jsonEncode({
            'terraform': _google,
            'resource': {
              'google_x_thing': {'t': body},
            },
          }),
          fileName: 'main.tf.json',
        ),
        name: 'demo',
        format: false,
        manifests: const [manifest],
      );

      test('sets nothing when no member is set', () {
        final r = migrate({'name': 't'});
        expect(r.report.migratedAddresses, contains('google_x_thing.t'));
        expect(r.files['lib/demo_stack.dart'], isNot(contains('OrData')));
      });

      test('builds the variant of the member that is set by dot shorthand', () {
        final r = migrate({'name': 't', 'data': 'd'});
        expect(r.report.migratedAddresses, contains('google_x_thing.t'));
        expect(
          r.files['lib/demo_stack.dart'],
          contains("contentOrData: .data(.literal('d'))"),
        );
      });

      test('names a variant class its sealed type has no factory for', () {
        final r = migrate({'name': 't', 'content': 'c'});
        expect(
          r.files['lib/demo_stack.dart'],
          contains(
            "contentOrData: XThingContentOption(content: .literal('c'))",
          ),
        );
      });

      test('keeps a block that sets more than one in Terraform', () {
        final r = migrate({'name': 't', 'content': 'c', 'data': 'd'});
        expect(
          reasonOf(r, 'google_x_thing.t'),
          contains('more than one of "content", "data" is set'),
        );
      });
    });

    test('a variant of an empty block takes no argument', () {
      final r = _migrateHcl('''
resource "google_datastream_connection_profile" "warehouse" {
  connection_profile_id = "warehouse"
  location              = "us-central1"
  display_name          = "Warehouse"
  bigquery_profile {}
}
''');
      expect(r.stackSource, contains('endpoint: .bigqueryProfile()'));
    });

    test('a helper variant whose block has a scalar of the same name', () {
      const manifest = MigrateManifest(
        package: 'terradart_google',
        entries: [
          MigrateEntry(
            tfType: 'google_x_job',
            className: 'GoogleXJob',
            barrel: 'job',
            kind: CatalogKind.resource,
            slots: [
              MigrateSlot(
                tfName: '',
                dartName: 'configuration',
                kind: MigrateSlotKind.sealed,
                required: true,
                wrapped: false,
                merged: true,
                variants: {'query': 'XJobConfigurationQuery'},
              ),
            ],
            getters: [],
          ),
        ],
        helpers: {
          'XJobConfigurationQuery': MigrateHelper(
            className: 'XJobConfigurationQuery',
            slots: [
              MigrateSlot(
                tfName: 'query',
                dartName: 'query',
                kind: MigrateSlotKind.helper,
                required: true,
                wrapped: false,
                positional: true,
                helper: 'XJobQuery',
              ),
            ],
            shorthand: 'query',
          ),
          'XJobQuery': MigrateHelper(
            className: 'XJobQuery',
            slots: [
              MigrateSlot(
                tfName: 'query',
                dartName: 'query',
                kind: MigrateSlotKind.scalar,
                required: true,
                dartType: 'String',
              ),
            ],
          ),
        },
        enums: {},
      );
      final r = migrateModule(
        TfModule.fromTfJson(
          jsonEncode({
            'terraform': _google,
            'resource': {
              'google_x_job': {
                'j': {
                  'query': {'query': 'SELECT 1'},
                },
              },
            },
          }),
          fileName: 'main.tf.json',
        ),
        name: 'demo',
        format: false,
        manifests: const [manifest],
      );
      expect(r.report.migratedAddresses, contains('google_x_job.j'));
      expect(
        r.files['lib/demo_stack.dart'],
        contains("configuration: .query(.new(query: .literal('SELECT 1')))"),
      );
    });

    group('an enum value that differs from a member only in case', () {
      const module = {
        'terraform': _google,
        'resource': {
          'google_pubsub_schema': {
            's': {'name': 's', 'type': 'avro'},
          },
        },
      };
      MigrationResult migrate({required bool caseInsensitive}) => migrateModule(
        TfModule.fromTfJson(jsonEncode(module), fileName: 'main.tf.json'),
        name: 'demo',
        format: false,
        manifests: [
          MigrateManifest(
            package: googleMigrateManifest.package,
            entries: googleMigrateManifest.entries,
            helpers: googleMigrateManifest.helpers,
            enums: googleMigrateManifest.enums,
            caseInsensitiveEnums: caseInsensitive,
          ),
        ],
      );

      test('names the canonical member, with a warning, otherwise', () {
        final r = migrate(caseInsensitive: true);
        expect(r.report.migratedAddresses, contains('google_pubsub_schema.s'));
        expect(r.files['lib/demo_stack.dart'], contains('type: .avro'));
        expect(
          r.report.warnings.single,
          contains(
            '"avro" becomes PubsubSchemaType.avro, which synthesizes '
            'as "AVRO"',
          ),
        );
      });
    });

    test('an enum filled by a variable is the enum\'s own variable', () {
      final r = _migrateJson({
        'terraform': _google,
        'variable': {
          'schema_type': {'type': 'string'},
        },
        'resource': {
          'google_pubsub_schema': {
            's': {'name': 's', 'type': r'${var.schema_type}'},
          },
        },
      });
      expect(r.report.migratedAddresses, contains('google_pubsub_schema.s'));
      expect(
        r.files['lib/demo_stack.dart'],
        contains("type: .variable('schema_type')"),
      );
      expect(r.report.shapes, contains(MigratedShape.enumVariable));
      expect(r.report.types, contains('PubsubSchemaType'));
    });

    group('a list of enum values', () {
      MigrationResult migrate(Object regions) => _migrateJson({
        'terraform': _google,
        'resource': {
          'google_monitoring_uptime_check_config': {
            'u': {
              'display_name': 'u',
              'timeout': '10s',
              'monitored_resource': [
                {
                  'type': 'uptime_url',
                  'labels': {'host': 'example.com'},
                },
              ],
              'selected_regions': regions,
            },
          },
        },
      });

      test('names one member per element', () {
        final r = migrate(['USA', 'EUROPE']);
        expect(
          r.report.migratedAddresses,
          contains('google_monitoring_uptime_check_config.u'),
        );
        expect(
          r.files['lib/demo_stack.dart'],
          contains('selectedRegions: .literal([.usa, .europe])'),
        );
      });

      test('a reference to a whole list is the list variable', () {
        final r = _migrateJson({
          'terraform': _google,
          'variable': {
            'regions': {'type': 'list(string)'},
          },
          'resource': {
            'google_monitoring_uptime_check_config': {
              'u': {
                'display_name': 'u',
                'timeout': '10s',
                'monitored_resource': [
                  {
                    'type': 'uptime_url',
                    'labels': {'host': 'example.com'},
                  },
                ],
                'selected_regions': r'${var.regions}',
              },
            },
          },
        });
        expect(
          r.files['lib/demo_stack.dart'],
          contains("selectedRegions: .variable('regions')"),
        );
        expect(r.report.shapes, contains(MigratedShape.enumListVariable));
      });
    });

    test('an expression on a non-string argument is TfArg.expression', () {
      final r = _migrateJson(
        module({
          'name': 'x',
          'message_retention_duration': 'ok',
          'labels': r'${var.labels}',
        }),
      );
      expect(r.report.isComplete, isTrue, reason: r.report.renderText());
      final r2 = _migrateJson({
        'terraform': _google,
        'resource': {
          'google_pubsub_subscription': {
            's': {
              'name': 's',
              'topic': 't',
              'ack_deadline_seconds': r'${var.n * 2}',
              'enable_message_ordering': r'${var.env == "prod"}',
            },
          },
        },
      });
      expect(r2.report.isComplete, isTrue, reason: r2.report.renderText());
      final src = r2.stackSource;
      expect(
        src,
        contains(r"ackDeadlineSeconds: .expression(r'${var.n * 2}')"),
      );
      expect(
        src,
        contains(
          "enableMessageOrdering: .expression(r'\${var.env == \"prod\"}')",
        ),
      );
      expect(src, contains("externalVariable('n');"));
      expect(src, contains("externalVariable('env');"));
    });

    test('an expression on an enum argument is TfArg.expression', () {
      final r = _migrateJson({
        'terraform': _google,
        'resource': {
          'google_pubsub_schema': {
            's': {
              'name': 's',
              'type': r'${upper(var.schema_type)}',
              'definition': 'x',
            },
          },
        },
      });
      expect(r.report.isComplete, isTrue, reason: r.report.renderText());
      expect(
        r.stackSource,
        contains(r"type: .expression(r'${upper(var.schema_type)}')"),
      );
    });

    test('an expression on a sensitive argument is TfArg.expression', () {
      final r = _migrateJson({
        'terraform': _google,
        'resource': {
          'google_sql_user': {
            'u': {
              'name': 'u',
              'instance': 'db',
              'password': r'${var.pw_prefix}-${random_id.suffix.hex}',
            },
          },
        },
      });
      expect(r.report.isComplete, isTrue, reason: r.report.renderText());
      expect(
        r.stackSource,
        contains(
          r"password: .expression(r'${var.pw_prefix}-${random_id.suffix.hex}')",
        ),
      );
    });

    test('an expression inside a typed collection stays a blocker', () {
      final r = _migrateJson({
        'terraform': _google,
        'resource': {
          'google_pubsub_topic': {
            'x': {
              'name': 'x',
              'message_storage_policy': {
                'allowed_persistence_regions': ['us-central1', r'${var.r}'],
              },
            },
          },
        },
      });
      expect(r.report.isComplete, isTrue, reason: r.report.renderText());
      expect(r.stackSource, contains(r"['us-central1', r'${var.r}']"));
    });

    test('a provider alias the module does not configure', () {
      final r = _migrateJson(module({'name': 'x', 'provider': 'google.eu'}));
      expect(
        reasonOf(r, 'google_pubsub_topic.x'),
        contains('no provider "google" block with alias = "eu"'),
      );
    });

    test('a provider alias inside a child module', () {
      final r = migrateModule(
        TfModule.fromHcl('''
terraform {
  required_providers {
    google = { source = "hashicorp/google", version = "~> 8.0" }
  }
}

resource "google_pubsub_topic" "x" {
  name     = "x"
  provider = google.eu
}
''', fileName: 'main.tf'),
        name: 'demo',
        format: false,
        childModule: true,
      );
      expect(r.report.isComplete, isTrue, reason: r.report.renderText());
      expect(
        r.stackSource,
        contains(
          'final googleEuProvider = addConfigurationAlias('
          "const GoogleProvider(alias: 'eu'));",
        ),
      );
      expect(
        r.stackSource,
        contains(
          "GooglePubsubTopic('x', name: .literal('x'), "
          'provider: googleEuProvider)',
        ),
      );
    });

    test('a provider block inside a child module stays with its resource', () {
      final r = migrateModule(
        TfModule.fromHcl('''
terraform {
  required_providers {
    google = { source = "hashicorp/google", version = "~> 8.0" }
  }
}

provider "google" {
  alias  = "eu"
  region = "europe-west1"
}

resource "google_pubsub_topic" "x" {
  name     = "x"
  provider = google.eu
}
''', fileName: 'main.tf'),
        name: 'demo',
        format: false,
        childModule: true,
      );
      expect(reasonOf(r, 'google_pubsub_topic.x'), contains('child module'));
      expect(reasonOf(r, 'provider.google.eu'), contains('child module'));
      expect(r.stackSource, isNot(contains('addConfigurationAlias')));
    });

    test('a provider with no Terradart factory', () {
      final r = _migrateJson(module({'name': 'x', 'provider': 'azuread'}));
      expect(
        reasonOf(r, 'google_pubsub_topic.x'),
        contains('provider "azuread" has no Terradart factory'),
      );
    });

    test('depends_on a resource that is kept', () {
      final r = _migrateJson({
        'terraform': _google,
        'resource': {
          'google_pubsub_topic': {
            'x': {'name': 'x', 'count': r'${var.n}'},
            'y': {
              'name': 'y',
              'depends_on': ['google_pubsub_topic.x'],
            },
          },
        },
      });
      expect(reasonOf(r, 'google_pubsub_topic.x'), contains('count'));
      expect(
        reasonOf(r, 'google_pubsub_topic.y'),
        contains('depends_on target "google_pubsub_topic.x" is not migrated'),
      );
    });

    test('a reference to a kept resource stays a verbatim expression', () {
      final r = _migrateJson({
        'terraform': _google,
        'resource': {
          'google_pubsub_topic': {
            'x': {'name': 'x', 'no_such_arg': 1},
            'y': {'name': r'${google_pubsub_topic.x.name}-copy'},
          },
        },
      });
      expect(r.report.kept.map((k) => k.address), ['google_pubsub_topic.x']);
      expect(
        r.stackSource,
        contains(r"name: .expression(r'${google_pubsub_topic.x.name}-copy')"),
      );
    });

    test('a sensitive literal is never copied', () {
      final r = _migrateJson({
        'terraform': _google,
        'resource': {
          'google_sql_user': {
            'u': {'name': 'u', 'instance': 'i', 'password': 'hunter2'},
          },
        },
      });
      expect(reasonOf(r, 'google_sql_user.u'), contains('sensitive'));
      expect(r.stackSource, isNot(contains('hunter2')));
    });

    test(
      'a write-only literal is never copied, while *_wo_version stays literal',
      () {
        final literal = _migrateJson({
          'terraform': _google,
          'resource': {
            'google_sql_user': {
              'u': {
                'name': 'u',
                'instance': 'i',
                'password_wo': 'hunter2',
                'password_wo_version': 1,
              },
            },
          },
        });
        expect(reasonOf(literal, 'google_sql_user.u'), contains('sensitive'));
        expect(literal.stackSource, isNot(contains('hunter2')));

        final withVar = _migrateJson({
          'terraform': _google,
          'variable': {
            'db_password': {'type': 'string', 'sensitive': true},
          },
          'resource': {
            'google_sql_user': {
              'u': {
                'name': 'u',
                'instance': 'i',
                'password_wo': r'${var.db_password}',
                'password_wo_version': 1,
              },
            },
          },
        });
        expect(
          withVar.report.isComplete,
          isTrue,
          reason: withVar.report.renderText(),
        );
        expect(withVar.stackSource, contains('passwordWo: dbPassword'));
        expect(withVar.stackSource, contains('passwordWoVersion: .literal(1)'));

        final withWorkspace = migrateModule(
          TfModule.fromHcl('''
terraform {
  required_providers {
    google = { source = "hashicorp/google", version = "~> 8.0" }
  }
}
resource "google_sql_user" "u" {
  name                = "u"
  instance            = "i"
  password_wo         = terraform.workspace
  password_wo_version = 1
}
'''),
          name: 'test',
          liftWorkspace: true,
        );
        expect(
          withWorkspace.report.isComplete,
          isTrue,
          reason: withWorkspace.report.renderText(),
        );
        expect(
          withWorkspace.stackSource,
          contains(r"passwordWo: .expression(r'${terraform.workspace}')"),
        );
        expect(withWorkspace.stackSource, isNot(contains('.workspace()')));
        expect(
          withWorkspace.stackSource,
          isNot(contains('.literal(workspace)')),
        );
      },
    );
  });

  group('a map of blocks (nesting_mode map)', () {
    const cloudflare = {
      'required_version': '>= 1.11.0',
      'required_providers': {
        'cloudflare': {
          'source': 'cloudflare/cloudflare',
          'version': kCloudflareProviderVersionConstraint,
        },
      },
    };

    test('becomes a Dart map of helpers, one per key', () {
      final r = _migrateJson({
        'terraform': cloudflare,
        'resource': {
          'cloudflare_zero_trust_risk_behavior': {
            'rb': {
              'account_id': 'acct',
              'behaviors': {
                'imp_travel': {'enabled': true, 'risk_level': 'high'},
                'high_dlp': {'enabled': false, 'risk_level': 'low'},
              },
            },
          },
        },
      });
      expect(
        r.report.migratedAddresses,
        contains('cloudflare_zero_trust_risk_behavior.rb'),
      );
      expect(
        r.stackSource,
        contains(
          "behaviors: {'imp_travel': ZeroTrustRiskBehaviorBehaviors("
          'enabled: .literal(true), riskLevel: '
          '.high), '
          "'high_dlp': ZeroTrustRiskBehaviorBehaviors(",
        ),
      );
    });

    MigrationResult pages(Object secret) => _migrateJson({
      'terraform': cloudflare,
      'resource': {
        'cloudflare_pages_project': {
          'site': {
            'account_id': 'acct',
            'name': 'site',
            'production_branch': 'main',
            'deployment_configs': {
              'preview': {
                'env_vars': {
                  'API_KEY': {'type': 'secret_text', 'value': secret},
                },
              },
            },
          },
        },
      },
    });

    test('a sensitive field under a key stays out of Dart', () {
      final r = pages('hunter2');
      expect(
        r.report.kept
            .singleWhere((k) => k.address == 'cloudflare_pages_project.site')
            .reason,
        contains('sensitive'),
      );
      expect(r.stackSource, isNot(contains('hunter2')));
    });

    test('a sensitive field under a key takes a variable', () {
      final r = pages(r'${var.api_key}');
      expect(
        r.report.migratedAddresses,
        contains('cloudflare_pages_project.site'),
      );
      expect(r.stackSource, contains("envVars: {'API_KEY': "));
      expect(r.stackSource, contains("value: .variable('api_key')"));
    });
  });

  group('module-level blocks', () {
    test(
      'providers come from required_providers, configured from provider blocks',
      () {
        final r = _migrateJson({
          'terraform': {
            'required_version': '>= 1.11.0',
            'required_providers': {
              'google': {'source': 'hashicorp/google', 'version': '~> 8.0'},
              'cloudflare': {
                'source': 'cloudflare/cloudflare',
                'version': kCloudflareProviderVersionConstraint,
              },
            },
          },
          'provider': {
            'google': {'project': 'p', 'region': 'r', 'zone': 'z'},
          },
        });
        expect(
          r.stackSource,
          contains(
            "const GoogleProvider(project: 'p', region: 'r', zone: 'z')",
          ),
        );
        expect(r.stackSource, contains('const CloudflareProvider()'));
        expect(r.report.packages, ['terradart_cloudflare', 'terradart_google']);
      },
    );

    test('aws nested provider blocks translate, credentials never do', () {
      final r = _migrateHcl('''
terraform {
  required_providers {
    aws = { source = "hashicorp/aws", version = "$kAwsProviderVersionConstraint" }
  }
}
provider "aws" {
  region              = "eu-west-1"
  access_key          = "AKIAEXAMPLE"
  secret_key          = "wJalrEXAMPLE"
  allowed_account_ids = ["111111111111"]
  default_tags {
    tags = { env = "prod", team = "platform" }
  }
  assume_role {
    role_arn     = "arn:aws:iam::111111111111:role/deploy"
    session_name = "ci"
    tags         = { via = "terradart" }
  }
  assume_role {
    role_arn = "arn:aws:iam::222222222222:role/chain"
  }
  ignore_tags {
    key_prefixes = ["kube:"]
  }
  endpoints {
    s3 = "http://localhost:4566"
  }
}
resource "aws_cloudwatch_log_group" "fn" {
  name = "/aws/lambda/hello"
}
''');
      expect(
        r.stackSource,
        contains(
          "const AwsProvider(region: 'eu-west-1', "
          "allowedAccountIds: ['111111111111'], "
          "defaultTags: {'env': 'prod', 'team': 'platform'}, "
          "assumeRole: [AwsAssumeRole(roleArn: "
          "'arn:aws:iam::111111111111:role/deploy', sessionName: 'ci', "
          "tags: {'via': 'terradart'}), AwsAssumeRole(roleArn: "
          "'arn:aws:iam::222222222222:role/chain')], "
          "ignoreTags: AwsIgnoreTags(keyPrefixes: ['kube:']), "
          "endpoints: {'s3': 'http://localhost:4566'})",
        ),
      );
      expect(r.stackSource, isNot(contains('AKIAEXAMPLE')));
      expect(r.stackSource, isNot(contains('wJalrEXAMPLE')));
      expect(r.report.warnings, hasLength(2));
      expect(r.report.warnings.join('\n'), contains('"access_key"'));
      expect(r.report.warnings.join('\n'), contains('"secret_key"'));
    });

    test('azure provider settings translate, credentials never do', () {
      final r = _migrateHcl('''
terraform {
  required_providers {
    azurerm = { source = "hashicorp/azurerm", version = "$kAzureProviderVersionConstraint" }
  }
}
provider "azurerm" {
  subscription_id = "00000000-0000-0000-0000-000000000000"
  client_id       = "11111111-1111-1111-1111-111111111111"
  client_secret   = "secret-value"
  features {
    key_vault {
      purge_soft_delete_on_destroy = false
    }
  }
}
resource "azurerm_resource_group" "app" {
  name     = "app"
  location = "eastus"
}
''');
      expect(
        r.stackSource,
        contains(
          "const AzureProvider(subscriptionId: '00000000-0000-0000-0000-000000000000', "
          'features: AzureFeatures(keyVault: AzureKeyVaultFeatures('
          'purgeSoftDeleteOnDestroy: false)))',
        ),
      );
      expect(r.stackSource, isNot(contains('secret-value')));
      expect(
        r.stackSource,
        isNot(contains('11111111-1111-1111-1111-111111111111')),
      );
      expect(r.report.warnings.join('\n'), contains('"client_id"'));
      expect(r.report.warnings.join('\n'), contains('"client_secret"'));
    });

    test('an azurerm backend emits AzurermBackend and drops credentials', () {
      const secrets = {
        'client_id': '11111111-1111-1111-1111-111111111111',
        'client_secret': 'secret-value',
        'client_certificate_password': 'cert-password-secret',
        'oidc_token': 'oidc-token-secret',
        'access_key': 'storage-access-key',
        'sas_token': 'storage-sas-token',
      };
      void check(MigrationResult r) {
        expect(
          r.stackSource,
          contains(
            "backend: const AzurermBackend(storageAccountName: 'tfstate', "
            "containerName: 'state', key: 'prod.tfstate')",
          ),
        );
        expect(
          r.report.kept.map((k) => k.address),
          isNot(contains('terraform.backend')),
        );
        final warnings = r.report.warnings.join('\n');
        final written = r.files.values.join('\n');
        for (final e in secrets.entries) {
          expect(written, isNot(contains(e.key)), reason: e.key);
          expect(written, isNot(contains(e.value)), reason: e.value);
          expect(r.stackSource, isNot(contains(e.value)), reason: e.value);
          expect(warnings, contains('"${e.key}"'));
        }
      }

      final assigns = secrets.entries
          .map((e) => '    ${e.key} = "${e.value}"')
          .join('\n');
      check(
        _migrateHcl('''
terraform {
  required_providers {
    azurerm = { source = "hashicorp/azurerm", version = "$kAzureProviderVersionConstraint" }
  }
  backend "azurerm" {
    storage_account_name = "tfstate"
    container_name       = "state"
    key                  = "prod.tfstate"
$assigns
  }
}
provider "azurerm" {
  features {}
}
resource "azurerm_resource_group" "app" {
  name     = "app"
  location = "eastus"
}
'''),
      );
      check(
        _migrateJson({
          'terraform': {
            'required_providers': {
              'azurerm': {
                'source': 'hashicorp/azurerm',
                'version': kAzureProviderVersionConstraint,
              },
            },
            'backend': {
              'azurerm': {
                'storage_account_name': 'tfstate',
                'container_name': 'state',
                'key': 'prod.tfstate',
                ...secrets,
              },
            },
          },
          'provider': {
            'azurerm': {
              'features': [<String, Object?>{}],
            },
          },
          'resource': {
            'azurerm_resource_group': {
              'app': {'name': 'app', 'location': 'eastus'},
            },
          },
        }),
      );
    });

    test('a kept azuread provider drops ARM credentials', () {
      final r = _migrateHcl('''
terraform {
  required_providers {
    azurerm = { source = "hashicorp/azurerm", version = "$kAzureProviderVersionConstraint" }
    azuread = { source = "hashicorp/azuread", version = "~> 3.0" }
  }
}
provider "azurerm" {
  features {}
}
provider "azuread" {
  client_id     = "11111111-1111-1111-1111-111111111111"
  client_secret = "ARM-SECRET"
}
resource "azurerm_resource_group" "app" {
  name     = "app"
  location = "eastus"
}
''');
      final files = r.files.values.join('\n');
      final sidecar = r.sidecar.files.values.join('\n');
      expect(files, isNot(contains('ARM-SECRET')));
      expect(sidecar, isNot(contains('ARM-SECRET')));
      expect(sidecar, isNot(contains('client_secret')));
      expect(r.report.warnings.join('\n'), contains('"client_secret"'));
    });

    test('repeated aws endpoints blocks merge into one map', () {
      final r = _migrateHcl('''
terraform {
  required_providers {
    aws = { source = "hashicorp/aws", version = "$kAwsProviderVersionConstraint" }
  }
}
provider "aws" {
  endpoints {
    s3 = "http://localhost:4566"
  }
  endpoints {
    dynamodb = "http://localhost:4566"
    s3       = "http://localhost:4566"
  }
}
resource "aws_cloudwatch_log_group" "fn" {
  name = "/aws/lambda/hello"
}
''');
      expect(
        r.stackSource,
        contains(
          "const AwsProvider(endpoints: {'s3': 'http://localhost:4566', "
          "'dynamodb': 'http://localhost:4566'})",
        ),
      );
      expect(r.report.warnings, isEmpty);
    });

    test('aws endpoints blocks that disagree on a key are dropped', () {
      final r = _migrateHcl('''
terraform {
  required_providers {
    aws = { source = "hashicorp/aws", version = "$kAwsProviderVersionConstraint" }
  }
}
provider "aws" {
  endpoints {
    s3 = "http://localhost:4566"
  }
  endpoints {
    s3 = "http://localhost:9000"
  }
}
resource "aws_cloudwatch_log_group" "fn" {
  name = "/aws/lambda/hello"
}
''');
      expect(r.stackSource, contains('const AwsProvider()'));
      expect(r.report.warnings.single, contains('"endpoints"'));
    });

    test('user_project_override is carried on GoogleProvider', () {
      final r = _migrateJson({
        'terraform': _google,
        'provider': {
          'google': {'project': 'p', 'user_project_override': true},
        },
      });
      expect(r.report.isComplete, isTrue, reason: r.report.renderText());
      expect(
        r.stackSource,
        contains(
          "const GoogleProvider(project: 'p', userProjectOverride: true)",
        ),
      );
      expect(r.report.warnings, isEmpty);
    });

    test('an unmodeled provider argument keeps the configuration', () {
      final r = _migrateJson({
        'terraform': _google,
        'provider': {
          'google': {
            'project': 'p',
            'credentials': 'secret-json',
            'impersonate_service_account': 'sa@x',
          },
        },
        'resource': {
          'google_pubsub_topic': {
            'orders': {'name': 'orders'},
          },
        },
      });
      expect(
        r.stackSource,
        contains('addExternalProvider(const GoogleProvider());'),
      );
      expect(r.stackSource, isNot(contains("project: 'p'")));
      expect(r.stackSource, isNot(contains('secret-json')));
      expect(r.stackSource, isNot(contains('sa@x')));
      expect(r.report.warnings.single, contains('"credentials"'));
      final leftover = r.sidecar.files[leftoverFileName]!;
      expect(leftover, contains('impersonate_service_account'));
      expect(leftover, contains('project'));
      expect(leftover, isNot(contains('secret-json')));
      expect(leftover, isNot(contains('credentials')));
      expect(r.report.kept.map((k) => k.address), contains('provider.google'));
    });

    test('an Appwrite API key is dropped, not kept in the sidecar', () {
      final r = _migrateHcl('''
terraform {
  required_providers {
    appwrite = {
      source  = "appwrite/appwrite"
      version = "$kAppwriteProviderVersionConstraint"
    }
  }
}
provider "appwrite" {
  endpoint              = "https://cloud.appwrite.io/v1"
  api_key               = "standard_secret"
  organization_api_key  = "org_secret"
}
resource "appwrite_project" "demo" {
  name = "demo"
}
''');
      expect(
        r.stackSource,
        contains(
          "const AppwriteProvider(endpoint: 'https://cloud.appwrite.io/v1')",
        ),
      );
      expect(r.stackSource, isNot(contains('standard_secret')));
      expect(r.stackSource, isNot(contains('org_secret')));
      expect(r.report.warnings.join('\n'), contains('"api_key"'));
      expect(r.report.warnings.join('\n'), contains('"organization_api_key"'));
      final sidecar = r.sidecar.files.values.join('\n');
      expect(sidecar, isNot(contains('standard_secret')));
      expect(sidecar, isNot(contains('org_secret')));
    });

    test('a Supabase access token is dropped, not kept in the sidecar', () {
      final r = _migrateHcl('''
terraform {
  required_providers {
    supabase = {
      source  = "supabase/supabase"
      version = "$kSupabaseProviderVersionConstraint"
    }
  }
}
provider "supabase" {
  endpoint     = "https://api.supabase.example"
  access_token = "sbp_secret"
}
resource "supabase_apikey" "server" {
  project_ref = "abcdefghijklmnopqrst"
  name        = "server"
  type        = "secret"
}
''');
      expect(
        r.stackSource,
        contains(
          "const SupabaseProvider(endpoint: 'https://api.supabase.example')",
        ),
      );
      expect(r.stackSource, contains('type: .secret'));
      expect(r.stackSource, isNot(contains('sbp_secret')));
      expect(r.report.warnings.join('\n'), contains('"access_token"'));
      expect(r.sidecar.files.values.join('\n'), isNot(contains('sbp_secret')));
    });

    test('Appwrite max_retries maps onto maxRetries', () {
      final r = _migrateHcl('''
terraform {
  required_providers {
    appwrite = {
      source  = "appwrite/appwrite"
      version = "$kAppwriteProviderVersionConstraint"
    }
  }
}
provider "appwrite" {
  endpoint    = "https://cloud.appwrite.io/v1"
  max_retries = 0
}
resource "appwrite_project" "demo" {
  name = "demo"
}
''');
      expect(
        r.stackSource,
        contains(
          "const AppwriteProvider(endpoint: 'https://cloud.appwrite.io/v1', maxRetries: 0)",
        ),
      );
      expect(r.report.warnings, isEmpty);
    });

    test('a nested credential block is stripped from the sidecar', () {
      final r = _migrateHcl('''
terraform {
  required_providers {
    aws = { source = "hashicorp/aws", version = "$kAwsProviderVersionConstraint" }
  }
}
provider "aws" {
  region = "us-east-1"
  http_proxy = "http://proxy.example:8080"
  assume_role_with_web_identity {
    role_arn              = "arn:aws:iam::111111111111:role/deploy"
    web_identity_token    = "eyJhbGciOi-secret"
  }
}
resource "aws_sns_topic" "events" {
  name = "events"
}
''');
      expect(
        r.stackSource,
        contains('addExternalProvider(const AwsProvider());'),
      );
      expect(r.stackSource, isNot(contains('eyJhbGciOi-secret')));
      final leftover = r.sidecar.files[leftoverFileName]!;
      expect(leftover, contains('http_proxy'));
      expect(leftover, isNot(contains('assume_role_with_web_identity')));
      expect(leftover, isNot(contains('eyJhbGciOi-secret')));
      expect(leftover, isNot(contains('web_identity_token')));
    });

    test(
      'a Google external_credentials block is stripped from the sidecar',
      () {
        final r = _migrateHcl('''
terraform {
  required_providers {
    google = { source = "hashicorp/google", version = "~> 8.0" }
  }
}
provider "google" {
  project                      = "p"
  impersonate_service_account  = "sa@x"
  external_credentials {
    audience              = "//iam.googleapis.com/projects/1/locations/global/workloadIdentityPools/pool/providers/prov"
    service_account_email = "sa@x.iam.gserviceaccount.com"
    identity_token        = "eyJhb-google-secret"
  }
}
resource "google_pubsub_topic" "orders" {
  name = "orders"
}
''');
        expect(
          r.stackSource,
          contains('addExternalProvider(const GoogleProvider());'),
        );
        expect(r.stackSource, isNot(contains('eyJhb-google-secret')));
        expect(
          r.report.warnings.join('\n'),
          contains('"external_credentials"'),
        );
        final leftover = r.sidecar.files[leftoverFileName]!;
        expect(leftover, contains('impersonate_service_account'));
        expect(leftover, isNot(contains('external_credentials')));
        expect(leftover, isNot(contains('eyJhb-google-secret')));
        expect(leftover, isNot(contains('identity_token')));
      },
    );

    test('a pin that differs from the package is a warning', () {
      final r = _migrateJson({
        'terraform': {
          'required_providers': {
            'google': {'source': 'hashicorp/google', 'version': '~> 6.0'},
          },
        },
      });
      expect(r.report.warnings.single, contains('"~> 6.0"'));
    });

    test('backends: gcs, local, s3, partial, unknown', () {
      String backend(Map<String, Object?> b) => _migrateJson({
        'terraform': {..._google, 'backend': b},
      }).stackSource;
      expect(
        backend({
          'gcs': {'bucket': 'b', 'prefix': 'p'},
        }),
        contains("backend: const GcsBackend(bucket: 'b', prefix: 'p')"),
      );
      expect(
        backend({
          'local': {'path': 'x.tfstate'},
        }),
        contains("backend: const LocalBackend(path: 'x.tfstate')"),
      );
      expect(
        backend({
          's3': {
            'bucket': 'b',
            'key': 'k',
            'region': 'auto',
            'use_path_style': true,
          },
        }),
        contains(
          "backend: const S3Backend(bucket: 'b', key: 'k', region: 'auto', usePathStyle: true)",
        ),
      );
      final partial = _migrateJson({
        'terraform': {
          ..._google,
          'backend': {'gcs': <String, Object?>{}},
        },
      });
      expect(partial.report.kept, isEmpty);
      expect(partial.stackSource, contains('backend: const GcsBackend()'));
      expect(
        backend({
          's3': {'key': 'k', 'region': 'auto'},
        }),
        contains("backend: const S3Backend(key: 'k', region: 'auto')"),
      );
      expect(
        backend({
          'azurerm': {
            'storage_account_name': 'st',
            'container_name': 'tfstate',
            'key': 'k',
          },
        }),
        contains(
          "backend: const AzurermBackend(storageAccountName: 'st', "
          "containerName: 'tfstate', key: 'k')",
        ),
      );
      expect(
        backend({'azurerm': <String, Object?>{}}),
        contains('backend: const AzurermBackend()'),
      );
      final unmodeled = _migrateJson({
        'terraform': {
          ..._google,
          'backend': {
            'azurerm': {'key': 'k', 'not_a_parameter': 'x'},
          },
        },
      });
      expect(
        unmodeled.report.kept.single.reason,
        contains('"not_a_parameter"'),
      );
      expect(unmodeled.stackSource, isNot(contains('AzurermBackend')));
      final unknown = _migrateJson({
        'terraform': {
          ..._google,
          'backend': {
            'http': {'address': 'https://example.invalid'},
          },
        },
      });
      expect(unknown.report.kept.single.reason, contains('backend "http"'));
    });

    test('variables become handles; validation keeps them external', () {
      final r = _migrateJson({
        'terraform': _google,
        'variable': {
          'project': {
            'type': 'string',
            'description': 'd',
            'default': 'p',
            'sensitive': false,
          },
          'checked': {
            'type': 'number',
            'validation': {
              'condition': r'${var.checked > 0}',
              'error_message': 'positive',
            },
          },
        },
        'resource': {
          'google_pubsub_topic': {
            'x': {
              'name': r'${var.project}',
              'labels': {'k': r'${var.other}'},
            },
          },
        },
      });
      expect(
        r.stackSource,
        contains(
          "final project = variable<String>('project', description: 'd', defaultValue: 'p', sensitive: false);",
        ),
      );
      expect(r.stackSource, contains("externalVariable('checked');"));
      expect(r.stackSource, contains("externalVariable('other');"));
      expect(r.stackSource, contains('name: project'));
      expect(
        r.stackSource,
        contains(r"labels: .literal({'k': r'${var.other}'})"),
      );
      expect(r.report.kept.single.address, 'variable.checked');
      expect(r.report.warnings.single, contains('"other"'));
    });

    test('default = null keeps the variable optional, typed nullable', () {
      final r = _migrateJson({
        'terraform': _google,
        'variable': {
          'suffix': {'type': 'string', 'default': null},
          'labels': {'default': null},
        },
        'resource': {
          'google_pubsub_topic': {
            'x': {'name': r'orders${var.suffix}'},
          },
        },
      });
      expect(
        r.stackSource,
        contains("variable<String?>('suffix', defaultValue: null);"),
      );
      expect(
        r.stackSource,
        contains("variable<Object?>('labels', defaultValue: null);"),
      );
    });

    test('a variable whose type is unreadable stays in the sidecar', () {
      final r = _migrateJson({
        'terraform': _google,
        'provider': {'google': <String, Object?>{}},
        'variable': {
          'odd': {'type': 'strin(g'},
        },
        'resource': {
          'google_pubsub_topic': {
            'x': {'name': r'${var.odd}'},
          },
        },
      });
      expect(r.stackSource, contains("externalVariable('odd');"));
      expect(r.report.kept.single.address, 'variable.odd');
      expect(r.report.kept.single.reason, contains('not readable'));
    });

    test('outputs: one attribute becomes addOutput, anything else is kept', () {
      final r = _migrateJson({
        'terraform': _google,
        'resource': {
          'google_pubsub_topic': {
            'x': {'name': 'x'},
          },
        },
        'output': {
          'topic-id': {
            'value': r'${google_pubsub_topic.x.id}',
            'description': 'the id',
            'sensitive': true,
          },
          'labels': {'value': r'${google_pubsub_topic.x.labels}'},
          'unknown': {'value': r'${google_pubsub_topic.x.not_in_schema}'},
          'literal': {'value': 'plain'},
        },
      });
      expect(
        r.stackSource,
        contains(
          "addOutput('topic-id', x.id, description: 'the id', sensitive: true);",
        ),
      );
      expect(r.stackSource, contains("addOutput('labels', x.labels);"));
      expect(
        r.stackSource,
        contains(
          "addOutput('unknown', "
          "TfRef.attribute<Object?>(x, 'not_in_schema'));",
        ),
      );
      expect(r.report.kept.single.address, 'output.literal');
    });

    test(
      'an output of the outputs environment becomes addDartDefineOutput',
      () {
        final r = _migrateJson({
          'terraform': _google,
          'resource': {
            'google_pubsub_topic': {
              'x': {'name': 'x'},
            },
          },
          'output': {
            'topic_id': {'value': r'${google_pubsub_topic.x.id}'},
            'labels': {'value': r'${google_pubsub_topic.x.labels}'},
            'secret': {
              'value': r'${google_pubsub_topic.x.name}',
              'sensitive': true,
            },
            'dart_defines': {
              'value': {
                'TOPIC_ID': r'${google_pubsub_topic.x.id}',
                'LABELS': r'${jsonencode(google_pubsub_topic.x.labels)}',
              },
            },
            'admin_defines': {
              'value': {
                'LABELS': r'${jsonencode(google_pubsub_topic.x.labels)}',
              },
              'description': 'admin app',
            },
            'raw_labels': {
              'value': {'LABELS': r'${google_pubsub_topic.x.labels}'},
            },
            'other': {
              'value': {'TOPIC': r'${google_pubsub_topic.x.id}'},
            },
            'empty': {'value': <String, Object?>{}},
          },
        });
        expect(r.stackSource, contains('addDartDefineOutput();'));
        expect(
          r.stackSource,
          contains(
            "addDartDefineOutput(name: 'admin_defines', only: ['labels'], "
            "description: 'admin app');",
          ),
        );
        expect(
          r.report.kept.map((k) => k.address),
          unorderedEquals([
            'output.raw_labels',
            'output.other',
            'output.empty',
          ]),
          reason:
              'a value that is not the encoding, a key no output has, or no '
              'key at all',
        );
        expect(r.stackSource, isNot(contains('only: []')));
      },
    );

    test('locals and unresolvable moved blocks stay in Terraform', () {
      final r = _migrateJson({
        'terraform': _google,
        'locals': {'prefix': 'p'},
        'module': {
          'net': {'source': './net'},
        },
        'moved': {'from': 'a.b', 'to': 'a.c'},
      });
      expect(
        r.report.kept.map((k) => k.address),
        unorderedEquals(['local.prefix', 'moved']),
      );
      expect(
        r.report.kept.singleWhere((k) => k.address == 'moved').reason,
        contains('"a.c" stays in Terraform'),
      );
      expect(
        r.stackSource,
        contains("addModule(ModuleCall('net', source: './net'))"),
      );
    });
  });

  group('count / for_each unrolling', () {
    test('a literal count becomes one resource per instance, state moved', () {
      final r = _migrateHcl('''
terraform {
  required_providers {
    google = { source = "hashicorp/google", version = "~> 8.0" }
  }
}

resource "google_pubsub_topic" "t" {
  count  = 2
  name   = "t-\${count.index}"
  labels = { index = "\${count.index}" }
}

resource "google_pubsub_subscription" "s" {
  name       = "s"
  topic      = google_pubsub_topic.t[1].name
  depends_on = [google_pubsub_topic.t]
}

output "first" {
  value = google_pubsub_topic.t[0].id
}
''');
      expect(r.report.isComplete, isTrue, reason: r.report.renderText());
      expect(
        r.report.migratedAddresses,
        containsAll([
          'google_pubsub_topic.t_0',
          'google_pubsub_topic.t_1',
          'google_pubsub_subscription.s',
          'output.first',
        ]),
      );
      expect(
        r.report.migratedAddresses,
        isNot(contains('google_pubsub_topic.t')),
      );
      final e = r.report.expanded.single;
      expect(e.address, 'google_pubsub_topic.t');
      expect(e.isForEach, isFalse);
      expect(
        [for (final i in e.instances) (i.key, i.from, i.to)],
        [
          (0, 'google_pubsub_topic.t[0]', 'google_pubsub_topic.t_0'),
          (1, 'google_pubsub_topic.t[1]', 'google_pubsub_topic.t_1'),
        ],
      );
      final src = r.stackSource;
      expect(
        src,
        contains(
          "GooglePubsubTopic('t_0', name: .literal('t-0'), "
          "labels: .literal({'index': '0'}))",
        ),
      );
      expect(src, contains("'t_1', name: .literal('t-1')"));
      expect(src, contains("topic: t1.ref.pinned('name')"));
      expect(src, contains('dependsOn: [t0, t1]'));
      expect(
        src,
        contains(
          "addMoved('google_pubsub_topic.t[0]', 'google_pubsub_topic.t_0');",
        ),
      );
      expect(
        src,
        contains(
          "addMoved('google_pubsub_topic.t[1]', 'google_pubsub_topic.t_1');",
        ),
      );
      expect(src, contains("addOutput('first', t0.id);"));
      expect(r.report.renderText(), contains('Unrolled (1):'));
    });

    test('a literal for_each substitutes each.key and each.value', () {
      final r = _migrateJson({
        'terraform': _google,
        'resource': {
          'google_pubsub_topic': {
            't': {
              'for_each': {
                'eu': {'region': 'europe-west1', 'tier': 1},
                'us-east': {'region': 'us-east1', 'tier': 2},
              },
              'name': r'${each.key}-topic',
              'labels': {'region': r'${each.value.region}'},
              'message_retention_duration': r'${each.value.tier * 60}s',
            },
            'plain': {
              'for_each': r'${toset(["a", "b"])}',
              'name': r'${each.value}',
            },
          },
        },
      });
      expect(r.report.isComplete, isTrue, reason: r.report.renderText());
      final src = r.stackSource;
      expect(
        src,
        contains(
          "GooglePubsubTopic('t_eu', name: .literal('eu-topic'), "
          "labels: .literal({'region': 'europe-west1'}), "
          "messageRetentionDuration: .expression(r'\${1 * 60}s'))",
        ),
      );
      expect(src, contains("'t_us-east', name: .literal('us-east-topic')"));
      expect(
        src,
        contains(
          'addMoved(\'google_pubsub_topic.t["eu"]\', \'google_pubsub_topic.t_eu\');',
        ),
      );
      expect(
        src,
        contains("GooglePubsubTopic('plain_a', name: .literal('a'))"),
      );
      expect(
        src,
        contains(
          'addMoved(\'google_pubsub_topic.plain["b"]\', \'google_pubsub_topic.plain_b\');',
        ),
      );
      final keys = {
        for (final e in r.report.expanded)
          e.address: [for (final i in e.instances) i.key],
      };
      expect(keys, {
        'google_pubsub_topic.t': ['eu', 'us-east'],
        'google_pubsub_topic.plain': ['a', 'b'],
      });
    });

    test('splats and bare references become the instance collection', () {
      final r = _migrateHcl('''
terraform {
  required_providers {
    google = { source = "hashicorp/google", version = "~> 8.0" }
  }
}

resource "google_pubsub_topic" "t" {
  count = 2
  name  = "t-\${count.index}"
}

resource "google_pubsub_topic" "mirror" {
  name = "mirror"
  message_storage_policy {
    allowed_persistence_regions = google_pubsub_topic.t[*].name
  }
}

output "ids" {
  value = google_pubsub_topic.t[*].id
}

output "count" {
  value = length(google_pubsub_topic.t)
}
''');
      final src = r.stackSource;
      expect(
        src,
        contains(
          r"messageStoragePolicy: PubsubTopicMessageStoragePolicy(allowedPersistenceRegions: .expression(r'${[google_pubsub_topic.t_0, google_pubsub_topic.t_1][*].name}'))",
        ),
      );
      final outputs = r.sidecar.files[outputsFileName]!;
      expect(
        outputs,
        contains(
          'value = [google_pubsub_topic.t_0, google_pubsub_topic.t_1][*].id',
        ),
      );
      expect(
        outputs,
        contains(
          'value = length([google_pubsub_topic.t_0, google_pubsub_topic.t_1])',
        ),
      );
      expect(outputs, contains('point at the new addresses'));
    });

    test('a data source with count is unrolled without moved entries', () {
      final r = _migrateJson({
        'terraform': _google,
        'data': {
          'google_project': {
            'p': {'count': 2, 'project_id': r'proj-${count.index}'},
          },
        },
        'resource': {
          'google_pubsub_topic': {
            't': {
              'name': 't',
              'project': r'${data.google_project.p[1].project_id}',
            },
          },
        },
      });
      expect(r.report.isComplete, isTrue, reason: r.report.renderText());
      final src = r.stackSource;
      expect(
        src,
        contains(
          "add(DataGoogleProject('p_0', projectId: .literal('proj-0')))",
        ),
      );
      expect(src, contains('project: p1.projectId'));
      expect(src, isNot(contains('addMoved')));
    });

    test('a data source comes from its service barrel unless data.dart is '
        'imported anyway', () {
      Map<String, Object?> module({required bool clientConfig}) => {
        'terraform': _google,
        'data': {
          'google_project': {
            'p': {'project_id': 'proj'},
          },
          if (clientConfig)
            'google_client_config': {'current': <String, Object?>{}},
        },
        'resource': {
          'google_pubsub_topic': {
            't': {'name': 't'},
          },
        },
      };
      final service = _migrateJson(module(clientConfig: false)).stackSource;
      expect(
        service,
        contains("import 'package:terradart_google/project.dart';"),
      );
      expect(service, isNot(contains('terradart_google/data.dart')));

      final data = _migrateJson(module(clientConfig: true)).stackSource;
      expect(data, contains("import 'package:terradart_google/data.dart';"));
      expect(data, contains("import 'package:terradart_google/pubsub.dart';"));
      expect(data, isNot(contains('terradart_google/project.dart')));
    });

    test("the module's own moved blocks follow their targets", () {
      final r = _migrateHcl('''
terraform {
  required_providers {
    google = { source = "hashicorp/google", version = "~> 8.0" }
  }
}

resource "google_pubsub_topic" "t" {
  name = "t"
}

resource "google_pubsub_topic" "many" {
  count = 2
  name  = "many-\${count.index}"
}

moved {
  from = google_pubsub_topic.old
  to   = google_pubsub_topic.t
}

moved {
  from = google_pubsub_topic.legacy
  to   = google_pubsub_topic.many
}

moved {
  from = google_pubsub_topic.elsewhere
  to   = google_pubsub_topic.kept
}

resource "google_pubsub_topic" "kept" {
  name        = "kept"
  no_such_arg = 1
}
''');
      final src = r.stackSource;
      expect(
        src,
        contains(
          "addMoved('google_pubsub_topic.old', 'google_pubsub_topic.t');",
        ),
      );
      expect(
        src,
        contains(
          "addMoved('google_pubsub_topic.legacy[0]', 'google_pubsub_topic.many_0');",
        ),
      );
      expect(
        src,
        contains(
          "addMoved('google_pubsub_topic.legacy[1]', 'google_pubsub_topic.many_1');",
        ),
      );
      expect(
        r.report.migratedAddresses,
        containsAll([
          'moved.google_pubsub_topic.old',
          'moved.google_pubsub_topic.legacy[0]',
        ]),
      );
      expect(
        r.report.kept.map((k) => k.address),
        unorderedEquals(['google_pubsub_topic.kept', 'moved']),
      );
      expect(
        r.report.kept.singleWhere((k) => k.address == 'moved').reason,
        contains('"google_pubsub_topic.kept" stays in Terraform'),
      );
      expect(
        r.sidecar.files[leftoverFileName],
        contains('moved {\n  from = google_pubsub_topic.elsewhere'),
      );
    });

    test('blockers: no instance, a tuple, a name collision, a bad index', () {
      String reason(Map<String, Object?> resources, String address) {
        final r = _migrateJson({'terraform': _google, 'resource': resources});
        return r.report.kept.singleWhere((k) => k.address == address).reason;
      }

      expect(
        reason({
          'google_pubsub_topic': {
            'x': {'name': 'x', 'count': 0},
          },
        }, 'google_pubsub_topic.x'),
        contains('count = 0 declares no instance'),
      );
      expect(
        reason({
          'google_pubsub_topic': {
            'x': {
              'name': 'x',
              'for_each': ['a'],
            },
          },
        }, 'google_pubsub_topic.x'),
        contains('is not a literal map or toset([...])'),
      );
      expect(
        reason({
          'google_pubsub_topic': {
            'x': {'name': 'x', 'count': 1},
            'x_0': {'name': 'x0'},
          },
        }, 'google_pubsub_topic.x'),
        contains('collides with another resource'),
      );
      expect(
        reason({
          'google_pubsub_topic': {
            'x': {'name': 'x', 'count': 2},
            'y': {'name': r'${google_pubsub_topic.x[5].name}'},
          },
        }, 'google_pubsub_topic.y'),
        contains(
          'refers to an instance "google_pubsub_topic.x" does not declare',
        ),
      );
      final crossBlock = _migrateJson({
        'terraform': _google,
        'resource': {
          'google_pubsub_topic': {
            'svc': {'for_each': r'${toset(["api/0"])}', 'name': 'svc'},
            'svc_api': {'count': 1, 'name': 'svc-api'},
          },
        },
      });
      expect(crossBlock.report.kept.map((k) => k.address), [
        'google_pubsub_topic.svc_api',
      ]);
      expect(
        crossBlock.report.kept.single.reason,
        contains('"svc_api_0", which collides'),
      );
      expect(
        crossBlock.report.migratedAddresses,
        contains('google_pubsub_topic.svc_api_0'),
      );
    });

    test('a resource named like a Stack member does not shadow addMoved', () {
      final r = _migrateJson({
        'terraform': _google,
        'resource': {
          'google_pubsub_topic': {
            'add_moved': {'name': 'am'},
            't': {'count': 1, 'name': 't'},
          },
          'google_pubsub_subscription': {
            's': {
              'name': 's',
              'topic': r'${google_pubsub_topic.add_moved.name}',
            },
          },
        },
      });
      expect(r.report.isComplete, isTrue, reason: r.report.renderText());
      expect(r.stackSource, contains('final addMovedPubsubTopic = add('));
      expect(
        r.stackSource,
        contains(
          "addMoved('google_pubsub_topic.t[0]', 'google_pubsub_topic.t_0');",
        ),
      );
    });

    test('an instance that cannot become Dart rolls the block back', () {
      final r = _migrateHcl('''
terraform {
  required_providers {
    google = { source = "hashicorp/google", version = "~> 8.0" }
  }
}

resource "google_pubsub_topic" "t" {
  count       = 2
  name        = "t-\${count.index}"
  no_such_arg = count.index
}

resource "google_pubsub_subscription" "s" {
  name  = "s"
  topic = google_pubsub_topic.t[0].name
}
''');
      final kept = {for (final k in r.report.kept) k.address: k.reason};
      expect(kept.keys, unorderedEquals(['google_pubsub_topic.t']));
      expect(
        kept['google_pubsub_topic.t'],
        allOf(
          contains('instance google_pubsub_topic.t[0]:'),
          contains('"no_such_arg"'),
        ),
      );
      expect(r.report.expanded, isEmpty);
      expect(
        r.stackSource,
        contains(r"topic: .expression(r'${google_pubsub_topic.t[0].name}')"),
      );
      expect(
        r.sidecar.files[leftoverFileName],
        contains('resource "google_pubsub_topic" "t" {\n  count       = 2'),
      );
    });
  });

  group('HCL input', () {
    test('nested blocks, repeated blocks, depends_on and lifecycle', () {
      final r = _migrateHcl('''
terraform {
  required_providers {
    google = { source = "hashicorp/google", version = "~> 8.0" }
  }
}

provider "google" {
  project = "p"
}

resource "google_pubsub_topic" "t" {
  name = "t"
  lifecycle {
    prevent_destroy = true
    ignore_changes  = [labels]
  }
}

resource "google_pubsub_subscription" "s" {
  name  = "s"
  topic = google_pubsub_topic.t.id
  push_config {
    push_endpoint = "https://x"
    oidc_token {
      service_account_email = "sa@x"
    }
  }
  depends_on = [google_pubsub_topic.t]
}
''');
      expect(r.report.isComplete, isTrue, reason: r.report.renderText());
      final src = r.stackSource;
      expect(
        src,
        contains(
          "lifecycle: .new(preventDestroy: true, ignoreChanges: .of(['labels']))",
        ),
      );
      expect(src, contains('topic: t.ref'));
      expect(
        src,
        contains(
          "delivery: .pushConfig(.new(pushEndpoint: .literal('https://x'), "
          "oidcToken: .new(serviceAccountEmail: .literal('sa@x'))))",
        ),
      );
      expect(src, contains('dependsOn: [t]'));
    });

    test('a literal containing an escape survives', () {
      final r = _migrateHcl('''
terraform {
  required_providers {
    google = { source = "hashicorp/google", version = "~> 8.0" }
  }
}
resource "google_pubsub_topic" "t" {
  name = "a-\$\${b}-%%{c}"
}
''');
      expect(r.stackSource, contains(r"name: .literal(r'a-$${b}-%%{c}')"));
    });
  });

  group('ordering and providers', () {
    test('a depends_on reference declares its target first', () {
      final r = _migrateHcl('''
terraform {
  required_providers {
    google = { source = "hashicorp/google", version = "~> 8.0" }
  }
}

resource "google_pubsub_subscription" "s" {
  name       = "s"
  topic      = "t"
  depends_on = [google_pubsub_topic.t]
}

resource "google_pubsub_topic" "t" {
  name = "t"
}
''');
      expect(r.report.isComplete, isTrue, reason: r.report.renderText());
      final src = r.stackSource;
      expect(src, contains('dependsOn: [t]'));
      expect(src, contains('final t = add('));
      expect(src.indexOf('final t = add('), lessThan(src.indexOf("'s',")));
    });

    test('a replace_triggered_by address declares its target first', () {
      final r = _migrateJson({
        'terraform': _google,
        'resource': {
          'google_pubsub_subscription': {
            's': {
              'name': 's',
              'topic': 't',
              'lifecycle': {
                'replace_triggered_by': ['google_pubsub_topic.t'],
              },
            },
          },
          'google_pubsub_topic': {
            't': {'name': 't'},
          },
        },
      });
      expect(r.report.isComplete, isTrue, reason: r.report.renderText());
      final src = r.stackSource;
      expect(src, contains('replaceTriggeredBy: [t]'));
      expect(src, contains('final t = add('));
      expect(src.indexOf('final t = add('), lessThan(src.indexOf("'s',")));
    });

    test('ignore_changes = all and conditions are migrated', () {
      final r = _migrateJson({
        'terraform': _google,
        'variable': {
          'min': {'type': 'number'},
        },
        'resource': {
          'google_pubsub_topic': {
            't': {
              'name': 't',
              'lifecycle': {
                'ignore_changes': 'all',
                'create_before_destroy': false,
                'precondition': [
                  {
                    'condition': r'${var.min > 0}',
                    'error_message': 'min must be positive',
                  },
                ],
                'postcondition': [
                  {
                    'condition': r'${self.name == "t"}',
                    'error_message': 'renamed',
                  },
                ],
              },
            },
          },
        },
      });
      expect(r.report.isComplete, isTrue, reason: r.report.renderText());
      final src = r.stackSource;
      expect(src, contains('ignoreChanges: .all'));
      expect(src, contains('createBeforeDestroy: false'));
      expect(
        src,
        contains(
          "conditions: [.pre(.expression(r'\${var.min > 0}'), "
          "'min must be positive'), "
          ".post(.expression(r'\${self.name == \"t\"}'), 'renamed')]",
        ),
      );
      expect(src, contains("variable<num>('min')"));
    });

    test('provider = <the default provider> is migrated', () {
      final r = _migrateJson({
        'terraform': _google,
        'resource': {
          'google_pubsub_topic': {
            'x': {'name': 'x', 'provider': 'google'},
          },
        },
      });
      expect(r.report.isComplete, isTrue, reason: r.report.renderText());
    });

    test('a provider alias is registered and selected', () {
      final r = _migrateHcl('''
terraform {
  required_providers {
    google = { source = "hashicorp/google", version = "~> 8.0" }
  }
}

provider "google" {
  project = "p"
}

provider "google" {
  alias  = "west"
  region = "us-west1"
}

resource "google_pubsub_topic" "x" {
  name     = "x"
  provider = google.west
}

resource "google_pubsub_topic" "y" {
  name = "y"
}
''');
      expect(r.report.isComplete, isTrue, reason: r.report.renderText());
      expect(
        r.report.migratedAddresses,
        unorderedEquals([
          'provider.google',
          'provider.google.west',
          'google_pubsub_topic.x',
          'google_pubsub_topic.y',
        ]),
      );
      expect(r.report.providers, ['google']);
      final src = r.stackSource;
      expect(src, contains("providers: [const GoogleProvider(project: 'p')]"));
      expect(
        src,
        contains(
          'final googleWestProvider = addProvider('
          "const GoogleProvider(alias: 'west', region: 'us-west1'));",
        ),
      );
      expect(src, contains('provider: googleWestProvider'));
      expect(src, contains("GooglePubsubTopic('y', name: .literal('y'))"));
    });

    test('an alias only the provider declares is registered too', () {
      final r = _migrateHcl('''
terraform {
  required_providers {
    google = { source = "hashicorp/google", version = "~> 8.0" }
  }
}

provider "google" {
  alias  = "west"
  region = "us-west1"
}

resource "google_pubsub_topic" "x" {
  name = "x"
}
''');
      expect(r.report.isComplete, isTrue, reason: r.report.renderText());
      expect(
        r.stackSource,
        contains(
          "providers: [const GoogleProvider(), "
          "const GoogleProvider(alias: 'west', region: 'us-west1')]",
        ),
      );
    });

    test('a data source selects an alias too', () {
      final r = _migrateJson({
        'terraform': _google,
        'provider': {
          'google': [
            {'project': 'p'},
            {'alias': 'eu', 'region': 'europe-west1'},
          ],
        },
        'data': {
          'google_project': {
            'current': {'provider': 'google.eu'},
          },
        },
      });
      expect(r.report.isComplete, isTrue, reason: r.report.renderText());
      expect(
        r.stackSource,
        contains(
          "add(DataGoogleProject('current', provider: googleEuProvider))",
        ),
      );
      expect(
        r.stackSource,
        contains(
          'final googleEuProvider = addProvider('
          "const GoogleProvider(alias: 'eu', region: 'europe-west1'));",
        ),
      );
    });

    test('provider = google-beta on a GA type registers the beta provider', () {
      final r = _migrateJson({
        'terraform': _google,
        'resource': {
          'google_pubsub_topic': {
            'x': {'name': 'x', 'provider': 'google-beta'},
          },
        },
      });
      expect(r.report.isComplete, isTrue, reason: r.report.renderText());
      expect(r.report.providers, ['google', 'google-beta']);
      expect(
        r.report.packages,
        unorderedEquals(['terradart_google', 'terradart_google_beta']),
      );
      final src = r.stackSource;
      expect(src, contains('providers: [const GoogleProvider()]'));
      expect(
        src,
        contains(
          'final googleBetaProvider = addProvider(const GoogleBetaProvider());',
        ),
      );
      expect(src, contains('provider: googleBetaProvider'));
    });

    test('labels that camel-case alike get distinct handles', () {
      final r = _migrateJson({
        'terraform': _google,
        'provider': {
          'google': [
            {'project': 'p'},
            {'alias': 'beta', 'region': 'europe-west1'},
          ],
        },
        'resource': {
          'google_pubsub_topic': {
            'a': {'name': 'a', 'provider': 'google-beta'},
            'b': {'name': 'b', 'provider': 'google.beta'},
          },
        },
      });
      expect(r.report.isComplete, isTrue, reason: r.report.renderText());
      final src = r.stackSource;
      expect(
        src,
        contains(
          'final googleBetaProvider = addProvider(const GoogleBetaProvider());',
        ),
      );
      expect(
        src,
        contains(
          'final googleBetaProvider2 = addProvider('
          "const GoogleProvider(alias: 'beta', region: 'europe-west1'));",
        ),
      );
      expect(src, contains('provider: googleBetaProvider2'));
    });

    test('a beta resource selects google-beta, not google', () {
      final r = _migrateJson({
        'terraform': {
          'required_providers': {
            'google-beta': {
              'source': 'hashicorp/google-beta',
              'version': '~> 8.0',
            },
          },
        },
        'provider': {
          'google-beta': {'project': 'p'},
        },
        'resource': {
          'google_api_gateway_api': {
            'api': {'api_id': 'api', 'provider': 'google-beta'},
          },
        },
      });
      expect(r.report.isComplete, isTrue, reason: r.report.renderText());
      expect(r.report.packages, ['terradart_google_beta']);
      final src = r.stackSource;
      expect(
        src,
        contains("providers: [const GoogleBetaProvider(project: 'p')]"),
      );
      expect(src, isNot(contains('GoogleProvider(')));
      expect(
        src,
        contains("GoogleApiGatewayApi('api', apiId: .literal('api'))"),
      );
    });

    test('time_sleep implies the time provider, not google', () {
      final r = _migrateJson({
        'terraform': {
          'required_providers': {
            'time': {'source': 'hashicorp/time', 'version': '~> 0.12'},
          },
        },
        'resource': {
          'time_sleep': {
            'wait': {'create_duration': '30s'},
          },
        },
      });
      expect(r.report.isComplete, isTrue, reason: r.report.renderText());
      expect(r.report.packages, ['terradart_time']);
      final src = r.stackSource;
      expect(src, contains('providers: [const TimeProvider()]'));
      expect(src, isNot(contains('GoogleProvider(')));
      expect(
        src,
        contains("import 'package:terradart_time/terradart_time.dart';"),
      );
      expect(
        src,
        contains("TimeSleep('wait', createDuration: .literal('30s'))"),
      );
    });

    test('a time alias re-synthesizes as time.<alias>', () {
      final r = _migrateHcl('''
terraform {
  required_providers {
    time = { source = "hashicorp/time", version = "~> 0.12" }
  }
}
provider "time" {
  alias = "slow"
}
resource "time_sleep" "wait" {
  create_duration = "60s"
  provider        = time.slow
}
''');
      expect(r.report.isComplete, isTrue, reason: r.report.renderText());
      final src = r.stackSource;
      expect(
        src,
        contains(
          'final timeSlowProvider = addProvider('
          "const TimeProvider(alias: 'slow'));",
        ),
      );
      expect(
        src,
        contains(
          "TimeSleep('wait', createDuration: .literal('60s'), "
          'provider: timeSlowProvider)',
        ),
      );
    });
  });

  group('module calls (#665)', () {
    test('a call with no local directory becomes a bare ModuleCall', () {
      final r = _migrateJson({
        'terraform': _google,
        'module': {
          'network': {
            'source': 'terraform-google-modules/network/google',
            'version': '~> 9.0',
            'project_id': 'demo',
            'subnets': ['a', 'b'],
          },
        },
        'resource': {
          'google_pubsub_topic': {
            't': {'name': 'orders'},
          },
        },
      });
      expect(r.report.isComplete, isTrue, reason: r.report.renderText());
      expect(
        r.stackSource,
        contains(
          "addModule(ModuleCall('network', "
          "source: 'terraform-google-modules/network/google', "
          "version: '~> 9.0', inputs: {'project_id': "
          "TfArg.literal('demo'), 'subnets': "
          "TfArg.literal(['a', 'b'])}))",
        ),
      );
      expect(
        r.report.migrated.map((m) => m.address),
        contains('module.network'),
      );
    });

    test('a resource reads a module output, and is emitted after it', () {
      final r = _migrateHcl(
        _hcl([
          'resource "google_pubsub_topic" "t" {',
          '  name = module.naming.topic',
          '}',
          '',
          'module "naming" {',
          '  source = "./modules/naming"',
          '  env    = "dev"',
          '}',
        ]),
      );
      final src = r.stackSource;
      expect(r.report.isComplete, isTrue, reason: r.report.renderText());
      expect(src, contains("name: TfRef.attribute<String>(naming, 'topic')"));
      expect(
        src.indexOf('addModule('),
        lessThan(src.indexOf('GooglePubsubTopic(')),
      );
    });

    test('depends_on and an output may name the call', () {
      final r = _migrateHcl(
        _hcl([
          'module "naming" {',
          '  source = "./modules/naming"',
          '}',
          '',
          'resource "google_pubsub_topic" "t" {',
          '  name       = "orders"',
          '  depends_on = [module.naming]',
          '}',
          '',
          'output "topic_prefix" {',
          '  value = module.naming.prefix',
          '}',
        ]),
      );
      final src = r.stackSource;
      expect(r.report.isComplete, isTrue, reason: r.report.renderText());
      expect(src, contains('dependsOn: [naming]'));
      expect(
        src,
        contains(
          "addOutput('topic_prefix', "
          "TfRef.attribute<Object?>(naming, 'prefix'))",
        ),
      );
    });

    test('providers = { ... } hands a registered alias down', () {
      final r = _migrateHcl(
        _hcl([
          'provider "google" {',
          '  project = "p"',
          '}',
          '',
          'provider "google" {',
          '  alias   = "eu"',
          '  project = "p"',
          '  region  = "europe-west1"',
          '}',
          '',
          'module "eu_bucket" {',
          '  source    = "./modules/bucket"',
          '  providers = { google = google.eu }',
          '}',
        ]),
      );
      expect(r.report.isComplete, isTrue, reason: r.report.renderText());
      expect(
        r.stackSource,
        contains("providers: {'google': googleEuProvider}"),
      );
      expect(
        r.stackSource,
        contains('final googleEuProvider = addProvider(const GoogleProvider('),
      );
      expect(r.report.providers, ['google']);
    });

    test('an alias the module does not configure keeps the call', () {
      final r = _migrateHcl(
        _hcl([
          'provider "google" {',
          '  project = "p"',
          '}',
          '',
          'resource "google_pubsub_topic" "t" {',
          '  name = "orders"',
          '}',
          '',
          'module "eu_bucket" {',
          '  source    = "./modules/bucket"',
          '  providers = { google = google.eu }',
          '}',
        ]),
      );
      expect(
        r.report.kept
            .singleWhere((k) => k.address == 'module.eu_bucket')
            .reason,
        contains('no provider "google" block with alias = "eu"'),
      );
    });

    test('"provider" on a module call is an input, not a meta-argument', () {
      final r = _migrateJson({
        'terraform': _google,
        'resource': {
          'google_pubsub_topic': {
            't': {'name': 'orders'},
          },
        },
        'module': {
          'm': {'source': './m', 'provider': 'edge'},
        },
      });
      expect(r.report.isComplete, isTrue, reason: r.report.renderText());
      expect(
        r.stackSource,
        contains(
          "addModule(ModuleCall('m', source: './m', "
          "inputs: {'provider': TfArg.literal('edge')}))",
        ),
      );
    });

    test('a reference to an instance the unroll does not declare keeps the '
        'call', () {
      final r = _migrateHcl(
        _hcl([
          'resource "google_pubsub_topic" "t" {',
          '  count = 2',
          '  name  = "t-\${count.index}"',
          '}',
          '',
          'module "m" {',
          '  source = "./modules/m"',
          '  topic  = google_pubsub_topic.t[5].name',
          '}',
        ]),
      );
      final kept = r.report.kept.singleWhere((k) => k.address == 'module.m');
      expect(kept.reason, contains('does not declare'));
      expect(r.stackSource, isNot(contains('addModule(')));
    });

    for (final probe in _moduleBlockers) {
      test('${probe.label} keeps the call in Terraform', () {
        final r = _migrateJson({
          'terraform': _google,
          'resource': {
            'google_pubsub_topic': {
              't': {'name': 'orders'},
            },
          },
          'module': {'m': probe.body},
        });
        expect(
          r.report.kept.singleWhere((k) => k.address == 'module.m').reason,
          contains(probe.reason),
        );
      });
    }
  });

  group('local module wrappers (#665)', () {
    late Directory tmp;

    setUp(() => tmp = Directory.systemTemp.createTempSync('tdmw'));
    tearDown(() => tmp.deleteSync(recursive: true));

    MigratedProject build(Map<String, String> files) {
      for (final e in files.entries) {
        final f = File('${tmp.path}/${e.key}');
        f.parent.createSync(recursive: true);
        f.writeAsStringSync(e.value);
      }
      return migrateTree(scanModuleTree(tmp), name: 'infra', format: false);
    }

    test('variables become parameters and outputs become TfRef getters', () {
      final project = build({
        'main.tf': _hcl([
          'resource "google_pubsub_topic" "t" {',
          '  name = module.sa.member',
          '}',
          '',
          'module "sa" {',
          '  source     = "./modules/service_account"',
          '  account_id = "app-bff"',
          '}',
        ]),
        'modules/service_account/main.tf': _lines([
          'variable "account_id" {',
          '  type        = string',
          '  description = "The account id."',
          '}',
          '',
          'variable "disabled" {',
          '  type    = bool',
          '  default = false',
          '}',
          '',
          'resource "google_service_account" "this" {',
          '  account_id = var.account_id',
          '}',
          '',
          'output "member" {',
          '  value = google_service_account.this.member',
          '}',
        ]),
      });
      final wrapper = project.files['lib/service_account_module.dart']!;
      expect(
        wrapper,
        contains('final class ServiceAccountModule extends ModuleCall {'),
      );
      expect(wrapper, contains('required TfArg<String> accountId,'));
      expect(wrapper, contains('TfArg<bool>? disabled,'));
      expect(wrapper, contains('/// The account id.'));
      expect(
        wrapper,
        contains(
          'TfRef<String> get member => '
          "TfRef.attribute<String>(this, 'member');",
        ),
      );
      final root = project.files['lib/infra_stack.dart']!;
      expect(root, contains("import 'service_account_module.dart';"));
      expect(
        root,
        contains(
          "addModule(ServiceAccountModule('sa', "
          "source: './modules/service_account', "
          "accountId: .literal('app-bff')))",
        ),
      );
      expect(root, contains('name: sa.member'));
      expect(project.keptCount, 0, reason: project.renderMarkdown());
    });

    test('an input the module does not declare keeps the call', () {
      final project = build({
        'main.tf': _hcl([
          'resource "google_pubsub_topic" "t" {',
          '  name = "orders"',
          '}',
          '',
          'module "sa" {',
          '  source     = "./modules/service_account"',
          '  account_id = "app-bff"',
          '  typo       = true',
          '}',
        ]),
        'modules/service_account/main.tf':
            'variable "account_id" { type = string }\n',
      });
      final kept = project.modules
          .expand((m) => m.report.kept)
          .singleWhere((k) => k.address == 'module.sa');
      expect(kept.reason, contains('"typo"'));
    });

    test('a root that only calls modules still gets a Stack', () {
      final project = build({
        'main.tf': _lines([
          'module "sa" {',
          '  source     = "./modules/sa"',
          '  account_id = "app-bff"',
          '}',
        ]),
        'modules/sa/main.tf': _lines([
          'variable "account_id" { type = string }',
          '',
          'resource "google_service_account" "this" {',
          '  account_id = var.account_id',
          '}',
        ]),
      });
      expect(
        project.files['lib/infra_stack.dart'],
        contains('InfraStack() : super(providers: []) {'),
      );
      expect(project.keptCount, 0, reason: project.renderMarkdown());
    });

    test('a module with no variables and no outputs gets no wrapper', () {
      final project = build({
        'main.tf': _hcl([
          'resource "google_pubsub_topic" "t" {',
          '  name = "orders"',
          '}',
          '',
          'module "bare" {',
          '  source = "./modules/bare"',
          '}',
        ]),
        'modules/bare/main.tf':
            'resource "google_pubsub_topic" "inner" { name = "inner" }\n',
      });
      expect(project.files.containsKey('lib/bare_module.dart'), isFalse);
      expect(
        project.files['lib/infra_stack.dart'],
        contains(
          "addModule(ModuleCall('bare', "
          "source: './modules/bare'))",
        ),
      );
    });
  });

  group('workspace, timeouts and partial backends (#671)', () {
    test('timeouts becomes a const TfTimeouts', () {
      final r = _migrateJson(
        _resource({
          'name': 'x',
          'timeouts': {'create': '30m', 'update': '1h30m', 'delete': '30m'},
        }),
      );
      expect(r.report.isComplete, isTrue, reason: r.report.renderText());
      expect(r.stackSource, contains('timeouts: const TfTimeouts('));
      for (final arg in [
        'create: Duration(minutes: 30)',
        'update: Duration(hours: 1, minutes: 30)',
        'delete: Duration(minutes: 30)',
      ]) {
        expect(r.stackSource, contains(arg));
      }
    });

    test('a data source may carry timeouts too', () {
      final r = _migrateJson({
        'terraform': _google,
        'data': {
          'google_project': {
            'current': {
              'project_id': 'demo',
              'timeouts': {'read': '5m'},
            },
          },
        },
      });
      expect(r.report.isComplete, isTrue, reason: r.report.renderText());
      expect(
        r.stackSource,
        contains('timeouts: const TfTimeouts(read: Duration(minutes: 5))'),
      );
    });

    for (final probe in _timeoutBlockers) {
      test('${probe.label} keeps the resource in Terraform', () {
        final r = _migrateJson(
          _resource({'name': 'x', 'timeouts': probe.body}),
        );
        expect(r.report.kept.single.reason, contains(probe.reason));
      });
    }

    test('terraform.workspace becomes the .workspace() shorthand', () {
      final r = _migrateJson(_resource({'name': r'${terraform.workspace}'}));
      expect(r.report.isComplete, isTrue, reason: r.report.renderText());
      expect(r.stackSource, contains('name: .workspace()'));
    });

    test('workspace inside a larger template stays an expression', () {
      final r = _migrateJson(
        _resource({'name': r'app-${terraform.workspace}'}),
      );
      expect(
        r.stackSource,
        contains(r"name: .expression(r'app-${terraform.workspace}')"),
      );
    });
  });

  group('localModuleOf', () {
    LocalModule of(String hcl) =>
        localModuleOf(TfModule.fromHcl(hcl, fileName: 'main.tf'), name: 'm');

    test('maps the scalar type constraints and leaves the rest untyped', () {
      final m = of(
        _lines([
          'variable "a" { type = string }',
          'variable "b" { type = number }',
          'variable "c" { type = bool }',
          'variable "d" { type = list(string) }',
          'variable "e" {}',
        ]),
      );
      expect(
        {for (final i in m.inputs) i.tfName: i.dartType},
        equals({
          'a': 'String',
          'b': 'num',
          'c': 'bool',
          'd': 'Object?',
          'e': 'Object?',
        }),
      );
      expect(m.inputs.every((i) => i.required), isTrue);
      expect(m.className, 'MModule');
      expect(m.fileStem, 'm_module');
    });

    test('a variable or output named like a member is renamed', () {
      final m = of(
        _lines([
          'variable "source" { type = string }',
          'variable "local_name" { type = string }',
          'output "tf_address" { value = "x" }',
        ]),
      );
      expect(m.input('source')!.dartName, 'sourceInput');
      expect(m.input('local_name')!.dartName, 'localNameInput');
      expect(m.output('tf_address')!.dartName, 'tfAddressOutput');
    });

    test('a module with neither variables nor outputs is empty', () {
      expect(of('resource "google_pubsub_topic" "t" {}\n').isEmpty, isTrue);
    });
  });

  group('lift-workspace (#668)', () {
    MigrationResult lift(String body, {bool liftWorkspace = true}) =>
        migrateModule(
          TfModule.fromHcl(_hcl([body]), fileName: 'main.tf'),
          name: 'demo',
          format: false,
          liftWorkspace: liftWorkspace,
        );

    test('terraform.workspace becomes the Stack parameter', () {
      final r = lift(
        'resource "google_pubsub_topic" "t" {\n'
        '  name = terraform.workspace\n'
        '}\n',
      );
      expect(r.report.isComplete, isTrue, reason: r.report.renderText());
      expect(r.stackSource, contains('DemoStack({required String workspace})'));
      expect(r.stackSource, contains('name: .literal(workspace)'));
      expect(r.stackSource, isNot(contains('.workspace()')));
    });

    test('without the flag it stays a Terraform expression', () {
      final r = lift(
        'resource "google_pubsub_topic" "t" {\n'
        '  name = terraform.workspace\n'
        '}\n',
        liftWorkspace: false,
      );
      expect(r.stackSource, contains('name: .workspace()'));
      expect(r.stackSource, contains('DemoStack() :'));
    });

    test('a template around it becomes Dart interpolation', () {
      final r = lift(
        'resource "google_pubsub_topic" "t" {\n'
        '  name = "orders-\${terraform.workspace}"\n'
        '}\n',
      );
      expect(r.report.isComplete, isTrue, reason: r.report.renderText());
      expect(r.stackSource, contains(r"name: .literal('orders-$workspace')"));
    });

    test('a name running on from the workspace is braced', () {
      final r = lift(
        'resource "google_pubsub_topic" "t" {\n'
        '  name = "t-\${terraform.workspace}_v2"\n'
        '}\n',
      );
      expect(r.report.isComplete, isTrue, reason: r.report.renderText());
      expect(r.stackSource, contains(r"name: .literal('t-${workspace}_v2')"));
    });

    test('a workspace reference inside a map lifts too', () {
      final r = lift(
        'resource "google_pubsub_topic" "t" {\n'
        '  name   = "t"\n'
        '  labels = { env = terraform.workspace }\n'
        '}\n',
      );
      expect(r.stackSource, contains("labels: .literal({'env': workspace})"));
    });

    test(
      'a template holding another reference is left alone, with a warning',
      () {
        final r = lift(
          'variable "suffix" {\n'
          '  type = string\n'
          '}\n'
          '\n'
          'resource "google_pubsub_topic" "t" {\n'
          '  name = "t-\${terraform.workspace}-\${var.suffix}"\n'
          '}\n',
        );
        expect(
          r.stackSource,
          contains(r".expression(r't-${terraform.workspace}-${var.suffix}')"),
        );
        expect(
          r.report.warnings.join('\n'),
          contains('mixes `terraform.workspace` with other references'),
        );
        expect(r.stackSource, isNot(contains('required String workspace')));
      },
    );

    test('bin/infra.dart takes --workspace', () {
      final r = lift(
        'resource "google_pubsub_topic" "t" {\n'
        '  name = terraform.workspace\n'
        '}\n',
      );
      final infra = r.files['bin/infra.dart']!;
      expect(
        infra,
        contains("final workspace = _option(args, '--workspace') ?? 'default'"),
      );
      expect(infra, contains('DemoStack(workspace: workspace)'));
      expect(infra, contains("if (args[i] == flag && i + 1 < args.length)"));
    });
  });

  group('Google APIs', () {
    MigrationResult migrate(String service) => _migrateHcl('''
terraform {
  required_providers {
    google = { source = "hashicorp/google", version = "~> 8.0" }
  }
}
variable "api" {
  type = string
}
resource "google_endpoints_service" "orders" {
  service_name   = "orders.endpoints.my-project.cloud.goog"
  openapi_config = "{}"
}
resource "google_project_service" "api" {
  service = $service
}
''');

    String serviceOf(MigrationResult r) {
      expect(r.report.isComplete, isTrue, reason: r.report.renderText());
      return RegExp(
        r"GoogleProjectService\('api', service: (.*)\)\);",
      ).firstMatch(r.stackSource)!.group(1)!;
    }

    test('an API with a constant becomes that constant', () {
      final r = migrate('"compute.googleapis.com"');
      expect(serviceOf(r), '.compute');
      expect(r.report.shapes, contains(MigratedShape.enumMember));
    });

    test('a Google API without a constant becomes GoogleApi.custom', () {
      final r = migrate('"generativelanguage.googleapis.com"');
      expect(serviceOf(r), ".custom('generativelanguage.googleapis.com')");
      expect(r.report.shapes, contains(MigratedShape.googleApiCustom));
      expect(r.report.warnings, isEmpty);
    });

    test('a service outside googleapis.com stays an unchecked arg', () {
      final r = migrate('"orders.endpoints.my-project.cloud.goog"');
      expect(
        serviceOf(r),
        ".arg(.literal('orders.endpoints.my-project.cloud.goog'))",
      );
      expect(r.report.shapes, contains(MigratedShape.enumUnlisted));
      expect(r.report.warnings.single, contains('not a member of GoogleApi'));
    });

    test('a variable and an attribute stay what they read', () {
      expect(serviceOf(migrate('var.api')), ".variable('api')");
      expect(
        serviceOf(migrate('google_endpoints_service.orders.service_name')),
        '.arg(orders.serviceName)',
      );
    });
  });

  group('provider enums', () {
    const azurerm =
        '''
terraform {
  required_providers {
    azurerm = { source = "hashicorp/azurerm", version = "$kAzureProviderVersionConstraint" }
  }
}
resource "azurerm_resource_group" "app" {
  name     = "app"
  location = "eastus"
}
''';

    test('aws retry_mode becomes an AwsRetryMode member', () {
      final r = _migrateHcl('''
terraform {
  required_providers {
    aws = { source = "hashicorp/aws", version = "$kAwsProviderVersionConstraint" }
  }
}
provider "aws" {
  retry_mode = "adaptive"
}
resource "aws_cloudwatch_log_group" "fn" {
  name = "/aws/lambda/hello"
}
''');
      expect(r.report.isComplete, isTrue, reason: r.report.renderText());
      expect(
        r.stackSource,
        contains('const AwsProvider(retryMode: .adaptive)'),
      );
    });

    test('azurerm environment and registrations become enum members', () {
      final r = _migrateHcl('''
$azurerm
provider "azurerm" {
  environment                     = "usgovernment"
  resource_provider_registrations = "none"
  features {}
}
''');
      expect(r.report.isComplete, isTrue, reason: r.report.renderText());
      expect(
        r.stackSource,
        contains(
          'const AzureProvider(environment: .usgovernment, '
          'resourceProviderRegistrations: .none, features: AzureFeatures())',
        ),
      );
    });

    test('a value the enum does not list keeps the provider in Terraform', () {
      final r = _migrateHcl('''
$azurerm
provider "azurerm" {
  environment = "AzureCloud"
  features {}
}
''');
      final kept = r.report.kept.singleWhere(
        (k) => k.address == 'provider.azurerm',
      );
      expect(kept.reason, contains('environment = "AzureCloud"'));
      expect(kept.reason, contains('AzureEnvironment'));
      expect(
        r.stackSource,
        contains('addExternalProvider(const AzureProvider());'),
      );
      expect(r.stackSource, isNot(contains('AzureCloud')));
      expect(r.sidecar.files.values.join('\n'), contains('AzureCloud'));
    });
  });

  group('azurerm in a child module', () {
    late Directory tmp;

    setUp(() => tmp = Directory.systemTemp.createTempSync('tdaz'));
    tearDown(() => tmp.deleteSync(recursive: true));

    const required =
        '''
terraform {
  required_providers {
    azurerm = { source = "hashicorp/azurerm", version = "$kAzureProviderVersionConstraint" }
  }
}
''';

    test('a child called with count registers the provider unconfigured', () {
      for (final e in {
        'main.tf':
            '''
$required
provider "azurerm" {
  features {}
}
module "c" {
  count  = 2
  source = "./child"
}
''',
        'child/main.tf':
            '''
$required
resource "azurerm_resource_group" "app" {
  name     = "app"
  location = "eastus"
}
''',
      }.entries) {
        File('${tmp.path}/${e.key}')
          ..parent.createSync(recursive: true)
          ..writeAsStringSync(e.value);
      }
      final project = migrateTree(
        scanModuleTree(tmp),
        name: 'infra',
        format: false,
      );
      final child = project.files['lib/child_stack.dart']!;
      expect(
        child,
        contains('providers: [const AzureProvider.unconfigured()]'),
      );
      expect(child, isNot(contains('const AzureProvider()')));
      expect(
        project.files['lib/infra_stack.dart'],
        contains('providers: [const AzureProvider(features: AzureFeatures())]'),
      );
    });

    test('a configuration alias registers unconfigured', () {
      final r = migrateModule(
        TfModule.fromHcl('''
terraform {
  required_providers {
    azurerm = {
      source                = "hashicorp/azurerm"
      version               = "$kAzureProviderVersionConstraint"
      configuration_aliases = [azurerm.eu]
    }
  }
}
resource "azurerm_resource_group" "eu" {
  name     = "eu"
  location = "westeurope"
  provider = azurerm.eu
}
''', fileName: 'main.tf'),
        name: 'demo',
        format: false,
        childModule: true,
      );
      expect(r.report.isComplete, isTrue, reason: r.report.renderText());
      expect(
        r.stackSource,
        contains(
          'final azurermEuProvider = addConfigurationAlias('
          "const AzureProvider.unconfigured(alias: 'eu'));",
        ),
      );
      expect(r.stackSource, contains('provider: azurermEuProvider'));
    });
  });

  test('a destroy-only time_sleep translates, and so do its getters', () {
    final r = _migrateHcl('''
terraform {
  required_providers {
    time = { source = "hashicorp/time", version = "~> 0.12" }
  }
}
resource "time_sleep" "first" {
  destroy_duration = "10s"
}
resource "time_sleep" "second" {
  create_duration = "30s"
  triggers = {
    after = time_sleep.first.destroy_duration
  }
}
''');
    expect(r.report.isComplete, isTrue, reason: r.report.renderText());
    expect(
      r.stackSource,
      contains("TimeSleep('first', destroyDuration: .literal('10s'))"),
    );
    expect(
      r.stackSource,
      contains(
        "triggers: .literal({'after': first.destroyDuration.interpolation})",
      ),
    );
  });
}

String _lines(List<String> lines) => '${lines.join('\n')}\n';

String _hcl(List<String> lines) => _lines([
  'terraform {',
  '  required_providers {',
  '    google = { source = "hashicorp/google", version = "~> 8.0" }',
  '  }',
  '}',
  '',
  ...lines,
]);

const _moduleBlockers =
    <({String label, Map<String, Object?> body, String reason})>[
      (
        label: 'count',
        body: {'source': './m', 'count': 2},
        reason: 'count on a module call',
      ),
      (
        label: 'for_each',
        body: {'source': './m', 'for_each': r'${toset(["a"])}'},
        reason: 'for_each on a module call',
      ),
      (
        label: 'a computed source',
        body: {'source': r'${var.module_source}'},
        reason: 'is not a literal',
      ),
      (
        label: 'no source',
        body: {'depends_on': <String>[]},
        reason: 'no "source"',
      ),
    ];

Map<String, Object?> _resource(
  Map<String, Object?> body, {
  String type = 'google_pubsub_topic',
}) => {
  'terraform': _google,
  'resource': {
    type: {'x': body},
  },
};

const _timeoutBlockers =
    <({String label, Map<String, Object?> body, String reason})>[
      (
        label: 'an unknown operation',
        body: {'plan': '30m'},
        reason: 'not a Terraform operation',
      ),
      (
        label: 'a value that is not a duration',
        body: {'create': '30 minutes'},
        reason: 'is not a Terraform duration string',
      ),
      (
        label: 'a reference',
        body: {'create': r'${var.t}'},
        reason: 'is not a duration string',
      ),
      (label: 'no operation', body: {}, reason: 'sets no operation'),
    ];
