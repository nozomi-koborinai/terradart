import 'dart:convert';
import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:terradart_codegen/src/codegen/provider_enums.dart';
import 'package:terradart_codegen/src/codegen/wrapper_overrides/wrapper_override.dart';
import 'package:terradart_codegen/src/parser/mm_yaml_parser.dart';
import 'package:test/test.dart';
import 'package:yaml/yaml.dart';

import 'extract_provider_hints.dart';
import 'provider_hints_aws.dart';

const _fixtures = [
  'packages/terradart_codegen/test/fixtures/wrap/source_cloudflare',
  'packages/terradart_codegen/test/fixtures/wrap/source_appwrite',
  'packages/terradart_codegen/test/fixtures/wrap/source_aws',
];

void main() {
  group('scanSchemaGo', () {
    test('records OneOf validators under their attribute path', () {
      const src = '''
func ResourceSchema(ctx context.Context) schema.Schema {
  return schema.Schema{
    Attributes: map[string]schema.Attribute{
      "mode": schema.StringAttribute{
        // "ignored", "in", "comments"
        Optional: true,
        Validators: []validator.String{
          stringvalidator.OneOfCaseInsensitive("fast", "slow"),
        },
      },
      "settings": schema.SingleNestedAttribute{
        Attributes: map[string]schema.Attribute{
          "level": schema.StringAttribute{
            Validators: []validator.String{
              stringvalidator.OneOf("low", "high"),
            },
          },
          "size": schema.Int64Attribute{Optional: true},
        },
      },
      "tags": schema.ListAttribute{
        ElementType: types.StringType,
        Validators: []validator.List{
          listvalidator.ValueStringsAre(stringvalidator.OneOfCaseInsensitive("a", "b")),
        },
      },
    },
  }
}
''';
      final hints = {for (final h in scanSchemaGo(src)) h.dotted: h};
      expect(hints.keys, unorderedEquals(['mode', 'settings.level', 'tags']));
      expect(hints['mode']!.values, ['fast', 'slow']);
      expect(hints['mode']!.caseInsensitive, isTrue);
      expect(hints['settings.level']!.values, ['low', 'high']);
      expect(hints['settings.level']!.caseInsensitive, isFalse);
      expect(hints['tags']!.values, ['a', 'b']);
    });
  });

  group('scanFrameworkSchema', () {
    test('derives exactly-one groups from framework relation validators', () {
      const src = '''
func ResourceSchema(ctx context.Context) schema.Schema {
  return schema.Schema{
    Attributes: map[string]schema.Attribute{
      "account_id": schema.StringAttribute{
        Optional: true,
        Validators: []validator.String{
          stringvalidator.ExactlyOneOf(path.MatchRoot("zone_id")),
        },
      },
      "zone_id": schema.StringAttribute{
        Optional: true,
        Validators: []validator.String{
          stringvalidator.ExactlyOneOf(path.MatchRoot("account_id")),
        },
      },
      "content": schema.StringAttribute{
        Validators: []validator.String{
          stringvalidator.ConflictsWith(path.Expressions{
            path.MatchRoot("data"),
          }...),
        },
      },
      "modules": schema.ListNestedAttribute{
        NestedObject: schema.NestedAttributeObject{
          Attributes: map[string]schema.Attribute{
            "content_base64": schema.StringAttribute{
              Validators: []validator.String{
                stringvalidator.ConflictsWith(path.MatchRelative().AtParent().AtName("content_file")),
                stringvalidator.AtLeastOneOf(path.MatchRelative().AtParent().AtName("content_file")),
              },
            },
            "content_file": schema.StringAttribute{
              Validators: []validator.String{
                stringvalidator.ConflictsWith(path.MatchRelative().AtParent().AtName("content_base64")),
                stringvalidator.AtLeastOneOf(path.MatchRelative().AtParent().AtName("content_base64")),
                stringvalidator.OneOf("a", "b"),
              },
            },
          },
        },
      },
    },
  }
}

func (r *R) ConfigValidators(_ context.Context) []resource.ConfigValidator {
  return []resource.ConfigValidator{
    resourcevalidator.ExactlyOneOf(
      path.MatchRoot("roles"),
      path.MatchRoot("policies"),
    ),
    resourcevalidator.AtLeastOneOf(
      path.MatchRoot("script"),
      path.MatchRoot("script_file"),
      path.MatchRoot("assets"),
    ),
    resourcevalidator.Conflicting(
      path.MatchRoot("script"),
      path.MatchRoot("script_file"),
    ),
    resourcevalidator.ExactlyOneOf(path.MatchRoot(names.AttrName)),
  }
}
''';
      final scan = scanFrameworkSchema(src);
      String dotted(List<List<String>> g) =>
          [for (final m in g) m.join('.')].join(',');
      final groups = scan.groups.map(dotted).toList();
      final atMostOne = scan.atMostOne.map(dotted).toList();
      expect(groups, [
        'account_id,zone_id',
        'roles,policies',
        'modules.content_base64,modules.content_file',
      ]);
      expect(atMostOne, ['content,data', 'script,script_file']);
      expect(scan.unsealed, isEmpty);
      expect(scan.unresolved, 1);
      expect([for (final h in scan.hints) h.dotted], ['modules.content_file']);
    });

    test('parseFrameworkPaths rejects a path it cannot evaluate', () {
      List<List<String>>? parse(String src) {
        final t = tokenizeGo('($src)');
        return parseFrameworkPaths(t, 1, t.length - 1, ['a', 'b']);
      }

      expect(parse('path.MatchRelative().AtParent().AtName("c")'), [
        ['a', 'c'],
      ]);
      expect(parse('path.MatchRoot("x").AtListIndex(0).AtName("y")'), [
        ['x', 'y'],
      ]);
      expect(parse('path.MatchRoot(key)'), isNull);
      expect(parse('otherPaths()'), isNull);
    });
  });

  test('scanSchemaGo skips rune literals in hand-written resource code', () {
    const src = '''
func (r *thing) Schema(_ context.Context, _ resource.SchemaRequest, resp *resource.SchemaResponse) {
  resp.Schema = schema.Schema{
    Attributes: map[string]schema.Attribute{
      "mode": schema.StringAttribute{
        Validators: []validator.String{stringvalidator.OneOf("a", "b")},
      },
    },
  }
}

func split(s string) []string { return strings.FieldsFunc(s, func(r rune) bool { return r == '{' || r == '\\'' }) }
''';
    expect([for (final h in scanSchemaGo(src)) h.dotted], ['mode']);
  });

  test('resourceTypeNames expands a fmt.Sprintf variant pattern', () {
    const go =
        'resp.TypeName = fmt.Sprintf("%s_%s_database", '
        'req.ProviderTypeName, r.engine)';
    expect(
      resourceTypeNames(
        go,
        provider: 'appwrite',
        knownTypes: const [
          'appwrite_mysql_database',
          'appwrite_mongo_database',
          'appwrite_mongo_database_status',
          'appwrite_tablesdb',
        ],
      ),
      ['appwrite_mongo_database', 'appwrite_mysql_database'],
    );
    expect(
      resourceTypeNames(
        'resp.TypeName = req.ProviderTypeName + "_proxy_rule"',
        provider: 'appwrite',
        knownTypes: const [],
      ),
      ['appwrite_proxy_rule'],
    );
  });

  group('resourceSources', () {
    late Directory dir;
    setUp(() => dir = Directory.systemTemp.createTempSync('hints_src_'));
    tearDown(() => dir.deleteSync(recursive: true));

    void touch(String name) => File(p.join(dir.path, name)).createSync();

    test('pairs a Stainless schema.go with its resource.go', () {
      for (final f in ['schema.go', 'resource.go', 'x_resource.go']) {
        touch(f);
      }
      final sources = resourceSources(dir);
      expect(sources, hasLength(1));
      expect(p.basename(sources.single.schema.path), 'schema.go');
      expect(p.basename(sources.single.typeName.path), 'resource.go');
    });

    test('reads every hand-written resource file otherwise', () {
      for (final f in [
        'resource.go',
        'pooler_resource.go',
        'pooler_ephemeral_resource.go',
        'resource_test.go',
        'data_source.go',
        'helpers.go',
      ]) {
        touch(f);
      }
      expect(
        [for (final s in resourceSources(dir)) p.basename(s.schema.path)],
        ['pooler_resource.go', 'resource.go'],
      );
    });
  });

  group('scanFrameworkProvider', () {
    late Directory root;
    setUp(() => root = Directory.systemTemp.createTempSync('hints_fw_'));
    tearDown(() => root.deleteSync(recursive: true));

    void write(String path, String src) => File(p.join(root.path, path))
      ..parent.createSync(recursive: true)
      ..writeAsStringSync(src);

    test('evaluates non-literal OneOf sets and records unreadable ones', () {
      write('go.mod', 'module example.com/terraform-provider-demo\n');
      write('internal/shared/values.go', '''
package shared

const (
	KindSite     = "site"
	KindFunction = "function"
)
''');
      write('internal/services/proxy/values.go', '''
package proxy

import "example.com/terraform-provider-demo/internal/shared"

var ruleTypes = []string{shared.KindSite, shared.KindFunction}
''');
      write('internal/services/proxy/resource.go', '''
package proxy

import (
	"github.com/hashicorp/terraform-plugin-framework-validators/stringvalidator"
	"github.com/hashicorp/terraform-plugin-framework/resource"
	"github.com/hashicorp/terraform-plugin-framework/resource/schema"
	"github.com/hashicorp/terraform-plugin-framework/schema/validator"
)

func (r *rule) Metadata(_ context.Context, req resource.MetadataRequest, resp *resource.MetadataResponse) {
	resp.TypeName = req.ProviderTypeName + "_proxy_rule"
}

func (r *rule) Schema(_ context.Context, _ resource.SchemaRequest, resp *resource.SchemaResponse) {
	resp.Schema = schema.Schema{
		Attributes: map[string]schema.Attribute{
			"type": schema.StringAttribute{
				Validators: []validator.String{
					stringvalidator.OneOf(ruleTypes...),
				},
			},
			"dynamic": schema.StringAttribute{
				Validators: []validator.String{
					stringvalidator.OneOf(runtimeValues()...),
				},
			},
		},
	}
}
''');

      final scan = scanFrameworkProvider(
        root,
        provider: 'demo',
        knownTypes: const ['demo_proxy_rule'],
      );
      expect(scan.byType.keys, {'demo_proxy_rule'});
      final byPath = {
        for (final h in scan.byType['demo_proxy_rule']!.hints)
          h.dotted: h.values,
      };
      expect(byPath, {
        'type': ['site', 'function'],
      });
      expect(scan.unresolvedSites, ['demo_proxy_rule dynamic']);
      expect(unresolvedSiteErrors(scan.unresolvedSites, const {}), [
        contains('unresolved validator: demo_proxy_rule dynamic'),
      ]);
      expect(
        unresolvedSiteErrors(scan.unresolvedSites, {
          'demo_proxy_rule dynamic': 'returned by the API at run time',
        }),
        isEmpty,
      );
    });

    test('computed TypeName skips types claimed by literal resources', () {
      write('go.mod', 'module example.com/terraform-provider-demo\n');
      write('internal/services/app/app_resource.go', '''
package app

import (
	"github.com/hashicorp/terraform-plugin-framework-validators/stringvalidator"
	"github.com/hashicorp/terraform-plugin-framework/resource"
	"github.com/hashicorp/terraform-plugin-framework/resource/schema"
	"github.com/hashicorp/terraform-plugin-framework/schema/validator"
)

func (r *app) Metadata(_ context.Context, req resource.MetadataRequest, resp *resource.MetadataResponse) {
	resp.TypeName = req.ProviderTypeName + "_app"
}

func (r *app) Schema(_ context.Context, _ resource.SchemaRequest, resp *resource.SchemaResponse) {
	resp.Schema = schema.Schema{
		Attributes: map[string]schema.Attribute{
			"type": schema.StringAttribute{
				Validators: []validator.String{
					stringvalidator.OneOf("confidential", "public"),
				},
			},
		},
	}
}
''');
      write('internal/services/docdb/resource.go', '''
package docdb

import (
	"fmt"

	"github.com/hashicorp/terraform-plugin-framework-validators/stringvalidator"
	"github.com/hashicorp/terraform-plugin-framework/resource"
	"github.com/hashicorp/terraform-plugin-framework/resource/schema"
	"github.com/hashicorp/terraform-plugin-framework/schema/validator"
)

func (r *docdb) Metadata(_ context.Context, req resource.MetadataRequest, resp *resource.MetadataResponse) {
	resp.TypeName = fmt.Sprintf("%s_%s", req.ProviderTypeName, r.prefix)
}

func (r *docdb) Schema(_ context.Context, _ resource.SchemaRequest, resp *resource.SchemaResponse) {
	resp.Schema = schema.Schema{
		Attributes: map[string]schema.Attribute{
			"sync_mode": schema.StringAttribute{
				Validators: []validator.String{
					stringvalidator.OneOf("async", "quorum"),
				},
			},
		},
	}
}
''');
      write('internal/services/monitor/resource.go', '''
package monitor

import (
	"github.com/hashicorp/terraform-plugin-framework-validators/stringvalidator"
	"github.com/hashicorp/terraform-plugin-framework/resource"
	"github.com/hashicorp/terraform-plugin-framework/resource/schema"
	"github.com/hashicorp/terraform-plugin-framework/schema/validator"
)

func (r *monitor) Metadata(_ context.Context, req resource.MetadataRequest, resp *resource.MetadataResponse) {
	resp.TypeName = req.ProviderTypeName + "_monitor"
}

func (r *monitor) Schema(_ context.Context, _ resource.SchemaRequest, resp *resource.SchemaResponse) {
	resp.Schema = schema.Schema{
		Attributes: map[string]schema.Attribute{
			"type": schema.StringAttribute{
				Validators: []validator.String{
					stringvalidator.OneOf("http", "dns"),
				},
			},
		},
	}
}
''');

      final scan = scanFrameworkProvider(
        root,
        provider: 'demo',
        knownTypes: const [
          'demo_app',
          'demo_documentsdb',
          'demo_monitor',
          'demo_vectorsdb',
        ],
      );
      Map<String, List<String>> hintsOf(String type) => {
        for (final h in scan.byType[type]!.hints) h.dotted: h.values,
      };
      expect(scan.byType.keys, {
        'demo_app',
        'demo_documentsdb',
        'demo_monitor',
        'demo_vectorsdb',
      });
      expect(hintsOf('demo_app'), {
        'type': ['confidential', 'public'],
      });
      expect(hintsOf('demo_monitor'), {
        'type': ['http', 'dns'],
      });
      expect(hintsOf('demo_documentsdb'), {
        'sync_mode': ['async', 'quorum'],
      });
      expect(hintsOf('demo_vectorsdb'), {
        'sync_mode': ['async', 'quorum'],
      });
    });
  });

  group('scanAwsProvider', () {
    late Directory root;
    late String sdkDir;
    setUp(() {
      root = Directory.systemTemp.createTempSync('hints_aws_');
      sdkDir = p.join(root.path, 'sdk');
    });
    tearDown(() => root.deleteSync(recursive: true));

    void write(String path, String src) => File(p.join(root.path, path))
      ..parent.createSync(recursive: true)
      ..writeAsStringSync(src);

    void writeProvider() {
      write('go.mod', '''
module github.com/hashicorp/terraform-provider-aws

require (
	github.com/aws/aws-sdk-go-v2/service/widget v1.2.3
)
''');
      write('names/attr.go', '''
package names

const (
	AttrName = "name"
	AttrType = "type"
)
''');
      write('sdk/service/widget/types/enums.go', '''
package types

type Mode string

const (
	ModeFast Mode = "FAST"
	ModeSlow Mode = "SLOW"
)

func (Mode) Values() []Mode {
	return []Mode{
		"FAST",
		"SLOW",
	}
}
''');
      write('internal/service/widget/widget.go', '''
package widget

import (
	awstypes "github.com/aws/aws-sdk-go-v2/service/widget/types"
	"github.com/hashicorp/terraform-provider-aws/internal/enum"
	"github.com/hashicorp/terraform-provider-aws/names"
)

const (
	colorRed  = "red"
	colorBlue = "blue"
)

func color_Values() []string {
	return []string{colorRed, colorBlue}
}

// @SDKResource("aws_widget", name="Widget")
func resourceWidget() *schema.Resource {
	return &schema.Resource{
		Schema: map[string]*schema.Schema{
			names.AttrType: {
				Type:             schema.TypeString,
				ValidateDiagFunc: enum.Validate[awstypes.Mode](),
				ExactlyOneOf:     []string{"color", names.AttrType},
			},
			"color": {
				Type:         schema.TypeString,
				ValidateFunc: validation.StringInSlice(color_Values(), true),
				ExactlyOneOf: []string{"color", names.AttrType},
			},
			"settings": {
				Type: schema.TypeList,
				Elem: settingsSchema(),
			},
			"opaque": {
				Type:         schema.TypeString,
				ValidateFunc: validation.StringInSlice(unknownValues(), false),
				ExactlyOneOf: unknownKeys(),
			},
			"name": {
				Type:          schema.TypeString,
				ConflictsWith: []string{"name_prefix"},
			},
			"name_prefix": {
				Type:          schema.TypeString,
				ConflictsWith: []string{"name"},
			},
			"role_arn": {
				Type: schema.TypeString,
				ValidateFunc: validation.Any(
					validation.StringInSlice([]string{""}, false),
					verify.ValidARN,
				),
			},
		},
	}
}

func settingsSchema() *schema.Resource {
	return &schema.Resource{
		Schema: map[string]*schema.Schema{
			"level": {
				Type:         schema.TypeString,
				ValidateFunc: validation.StringInSlice([]string{"low", "high"}, false),
				ExactlyOneOf: []string{"settings.0.level", "settings.0.depth"},
			},
		},
	}
}
''');
      write('internal/service/widget/gadget.go', '''
package widget

import (
	awstypes "github.com/aws/aws-sdk-go-v2/service/widget/types"
	fwtypes "github.com/hashicorp/terraform-provider-aws/internal/framework/types"
	"github.com/hashicorp/terraform-provider-aws/names"
)

// @FrameworkResource("aws_widget_gadget", name="Gadget")
func newGadgetResource(context.Context) (resource.ResourceWithConfigure, error) {
	return &gadgetResource{}, nil
}

func (r *gadgetResource) Schema(ctx context.Context, req resource.SchemaRequest, resp *resource.SchemaResponse) {
	resp.Schema = schema.Schema{
		Attributes: map[string]schema.Attribute{
			"mode": schema.StringAttribute{
				CustomType: fwtypes.StringEnumType[awstypes.Mode](),
			},
			names.AttrName: schema.StringAttribute{
				Validators: []validator.String{
					stringvalidator.OneOf("a", "b"),
					stringvalidator.ExactlyOneOf(path.MatchRelative().AtParent().AtName("mode")),
				},
			},
			"weight": schema.Float64Attribute{
				Validators: []validator.Float64{
					float64validator.ConflictsWith(path.Expressions{
						path.MatchRoot("ratio"),
					}...),
				},
			},
		},
	}
}

func (r *gadgetResource) ConfigValidators(context.Context) []resource.ConfigValidator {
	return []resource.ConfigValidator{
		resourcevalidator.ExactlyOneOf(
			path.MatchRoot("left"),
			path.MatchRoot("right"),
		),
		resourcevalidator.AtLeastOneOf(
			path.MatchRoot("north"),
			path.MatchRoot("south"),
		),
		resourcevalidator.Conflicting(
			path.MatchRoot("north"),
			path.MatchRoot("south"),
		),
		resourcevalidator.Conflicting(
			path.MatchRoot("up"),
			path.MatchRoot("down"),
		),
	}
}
''');
    }

    test('reads the SDK types modules the provider imports', () {
      writeProvider();
      expect(awsSdkTypesModules(root), {
        'github.com/aws/aws-sdk-go-v2/service/widget/types': (
          module: 'github.com/aws/aws-sdk-go-v2/service/widget',
          version: 'v1.2.3',
        ),
      });
      expect(
        sdkEnumsFile(
          sdkDir,
          'github.com/aws/aws-sdk-go-v2/service/widget/types',
        ),
        p.join(sdkDir, 'service', 'widget', 'types', 'enums.go'),
      );
    });

    test('resolves SDK enums, constants, helpers and nested schemas', () {
      writeProvider();
      final scan = scanAwsProvider(root, sdkDir: sdkDir);
      expect(scan.byType.keys, {'aws_widget', 'aws_widget_gadget'});
      Map<String, String> hints(String type) => {
        for (final h in scan.byType[type]!.hints)
          h.path.join('.'):
              '${h.values.join('|')}${h.caseInsensitive ? ' (ci)' : ''}',
      };
      expect(
        scan.byType['aws_widget']!.sourcePath,
        p.join('internal', 'service', 'widget', 'widget.go'),
      );
      expect(hints('aws_widget'), {
        'type': 'FAST|SLOW',
        'color': 'red|blue (ci)',
        'settings.level': 'low|high',
      });
      expect(hints('aws_widget_gadget'), {'mode': 'FAST|SLOW', 'name': 'a|b'});
      expect(scan.validators, 6);
      expect(scan.unresolved, 1, reason: 'unknownValues() is not evaluable');
      expect(scan.openSets, 1, reason: '"" is one alternative beside an ARN');
    });

    test('reads SDKv2 and framework exactly-one and at-most-one groups', () {
      writeProvider();
      final scan = scanAwsProvider(root, sdkDir: sdkDir);
      Set<String> groups(String type) => {
        for (final g in scan.byType[type]!.groups)
          g.map((m) => m.join('.')).join(','),
      };
      expect(groups('aws_widget'), {
        'color,type',
        'settings.depth,settings.level',
      });
      expect(groups('aws_widget_gadget'), {
        'mode,name',
        'left,right',
        'north,south',
      });
      Set<String> atMostOne(String type) => {
        for (final g in scan.byType[type]!.atMostOne)
          g.map((m) => m.join('.')).join(','),
      };
      expect(atMostOne('aws_widget'), {'name,name_prefix'});
      expect(atMostOne('aws_widget_gadget'), {'down,up', 'ratio,weight'});
      expect(scan.unsealed, isEmpty);
      expect(scan.groupValidators, 6);
      expect(
        scan.unresolvedGroups,
        1,
        reason: 'unknownKeys() is not evaluable',
      );
    });

    test(
      'inlines local variables and no-arg closures in framework schemas',
      () {
        writeProvider();
        write('internal/service/widget/inlined.go', '''
package widget

import (
	awstypes "github.com/aws/aws-sdk-go-v2/service/widget/types"
	fwtypes "github.com/hashicorp/terraform-provider-aws/internal/framework/types"
)

// @FrameworkResource("aws_widget_inlined", name="Inlined")
func newInlinedResource(context.Context) (resource.ResourceWithConfigure, error) {
	return &inlinedResource{}, nil
}

func (r *inlinedResource) Schema(ctx context.Context, req resource.SchemaRequest, resp *resource.SchemaResponse) {
	modeType := fwtypes.StringEnumType[awstypes.Mode]()
	peerPath := path.MatchRelative().AtParent().AtName("secondary")
	exclusive := stringvalidator.ExactlyOneOf(peerPath)
	tierValidator := func() validator.String {
		return stringvalidator.OneOf("gold", "silver")
	}
	nestedExclusive := func() validator.List {
		return listvalidator.ConflictsWith(path.MatchRelative().AtParent().AtName("alt"))
	}
	resp.Schema = schema.Schema{
		Attributes: map[string]schema.Attribute{
			"mode": schema.StringAttribute{
				CustomType: modeType,
			},
			"primary": schema.StringAttribute{
				Validators: []validator.String{exclusive},
			},
			"secondary": schema.StringAttribute{
				Optional: true,
			},
			"tier": schema.StringAttribute{
				Validators: []validator.String{tierValidator()},
			},
		},
		Blocks: map[string]schema.Block{
			"main": schema.ListNestedBlock{
				Validators: []validator.List{nestedExclusive()},
			},
			"alt": schema.ListNestedBlock{},
		},
	}
}
''');
        final scan = scanAwsProvider(root, sdkDir: sdkDir);
        final hints = {
          for (final h in scan.byType['aws_widget_inlined']!.hints)
            h.path.join('.'): h.values.join('|'),
        };
        expect(hints, {'mode': 'FAST|SLOW', 'tier': 'gold|silver'});
        expect(
          {
            for (final g in scan.byType['aws_widget_inlined']!.groups)
              g.map((m) => m.join('.')).join(','),
          },
          {'primary,secondary'},
        );
        expect(
          {
            for (final g in scan.byType['aws_widget_inlined']!.atMostOne)
              g.map((m) => m.join('.')).join(','),
          },
          {'alt,main'},
        );
      },
    );

    test('reads tfobjectvalidator child relation validators', () {
      writeProvider();
      write('internal/service/widget/children.go', '''
package widget

// @FrameworkResource("aws_widget_children", name="Children")
func newChildrenResource(context.Context) (resource.ResourceWithConfigure, error) {
	return &childrenResource{}, nil
}

func (r *childrenResource) Schema(ctx context.Context, req resource.SchemaRequest, resp *resource.SchemaResponse) {
	resp.Schema = schema.Schema{
		Blocks: map[string]schema.Block{
			"provider_configuration": schema.ListNestedBlock{
				NestedObject: schema.NestedBlockObject{
					Validators: []validator.Object{
						tfobjectvalidator.ExactlyOneOfChildren(
							path.MatchRelative().AtName("github"),
							path.MatchRelative().AtName("gitlab"),
							path.MatchRelative().AtName("s3"),
						),
					},
					Blocks: map[string]schema.Block{
						"github": schema.ListNestedBlock{},
						"gitlab": schema.ListNestedBlock{},
						"s3":     schema.ListNestedBlock{},
					},
				},
			},
			"pair": schema.ListNestedBlock{
				NestedObject: schema.NestedBlockObject{
					Validators: []validator.Object{
						tfobjectvalidator.AtLeastOneOfChildren(
							path.MatchRelative().AtName("left"),
							path.MatchRelative().AtName("right"),
						),
						tfobjectvalidator.AtMostOneOfChildren(
							path.MatchRelative().AtName("left"),
							path.MatchRelative().AtName("right"),
						),
					},
					Blocks: map[string]schema.Block{
						"left":  schema.ListNestedBlock{},
						"right": schema.ListNestedBlock{},
					},
				},
			},
			"optional_choice": schema.ListNestedBlock{
				NestedObject: schema.NestedBlockObject{
					Validators: []validator.Object{
						tfobjectvalidator.AtMostOneOfChildren(
							path.MatchRelative().AtName("alpha"),
							path.MatchRelative().AtName("beta"),
						),
					},
					Blocks: map[string]schema.Block{
						"alpha": schema.ListNestedBlock{},
						"beta":  schema.ListNestedBlock{},
					},
				},
			},
		},
	}
}
''');
      final scan = scanAwsProvider(root, sdkDir: sdkDir);
      final found = scan.byType['aws_widget_children']!;
      expect(
        {for (final g in found.groups) g.map((m) => m.join('.')).join(',')},
        {
          'provider_configuration.github,provider_configuration.gitlab,provider_configuration.s3',
          'pair.left,pair.right',
        },
      );
      expect(
        {for (final g in found.atMostOne) g.map((m) => m.join('.')).join(',')},
        {'optional_choice.alpha,optional_choice.beta'},
      );
    });

    test(
      'evaluates method expressions, slice ops, const refs, loops, local slices, package vars and reports unresolved sites',
      () {
        final root = Directory.systemTemp.createTempSync('aws_hints_vals_');
        final sdk = Directory.systemTemp.createTempSync('aws_sdk_vals_');
        addTearDown(() {
          root.deleteSync(recursive: true);
          sdk.deleteSync(recursive: true);
        });
        void write(Directory base, String rel, String content) {
          final file = File(p.join(base.path, rel))
            ..parent.createSync(recursive: true);
          file.writeAsStringSync(content);
        }

        write(root, 'go.mod', 'module github.com/example/provider\n');
        write(root, 'names/names.go', '''
package names
const (
	AttrAction = "action"
	AttrJSON = "json"
	AttrName = "name"
	AttrStatus = "status"
	AttrTags = "tags"
)
''');
        write(sdk, 'service/demo/types/enums.go', '''
package types
type Mode string
const (
	ModeA Mode = "a"
	ModeB Mode = "b"
	ModeC Mode = "c"
)
func (Mode) Values() []Mode {
	return []Mode{"a", "b", "c"}
}
''');
        write(root, 'internal/service/demo/consts.go', '''
package demo
import "github.com/example/provider/names"
const (
	fmtJSON = names.AttrJSON
	fmtText = "text"
	modeExtra = "d"
)
''');
        write(root, 'internal/service/demo/widget.go', '''
package demo
import (
	awstypes "github.com/aws/aws-sdk-go-v2/service/demo/types"
	"github.com/example/provider/internal/enum"
	tfslices "github.com/example/provider/internal/slices"
	"github.com/example/provider/names"
	"github.com/hashicorp/terraform-plugin-sdk/v2/helper/schema"
	"github.com/hashicorp/terraform-plugin-sdk/v2/helper/validation"
	"github.com/external/endpoints"
)

var (
	allModes = enum.EnumValues[awstypes.Mode]()
	subsetModes = enum.EnumSlice(awstypes.ModeA, awstypes.ModeB)
)

func flattenModes(in []awstypes.Mode) []string {
	var out []string
	for _, v := range in {
		out = append(out, string(v))
	}
	return out
}

func validLocalSlice() schema.SchemaValidateFunc {
	allowed := []string{"x", "y"}
	return validation.StringInSlice(allowed, false)
}

func modeAttr(modes ...awstypes.Mode) *schema.Schema {
	return &schema.Schema{
		Type: schema.TypeString,
		ValidateFunc: validation.StringInSlice(enum.Slice(modes...), false),
	}
}

func nestedRule() *schema.Resource {
	return &schema.Resource{
		Schema: map[string]*schema.Schema{
			names.AttrAction: {
				Type: schema.TypeString,
				ValidateFunc: validation.StringInSlice(enum.Slice(awstypes.Mode.Values("")...), true),
			},
		},
	}
}

// @SDKResource("aws_demo_widget")
func resourceDemoWidget() *schema.Resource {
	ruleBlock := func() *schema.Schema {
		return &schema.Schema{Elem: nestedRule()}
	}
	return &schema.Resource{
		Schema: map[string]*schema.Schema{
			"egress": ruleBlock(),
			"appended": {
				ValidateFunc: validation.StringInSlice(tfslices.AppendUnique(enum.Values[awstypes.Mode](), modeExtra), false),
			},
			"filtered": {
				ValidateFunc: validation.StringInSlice(append(tfslices.RemoveAll(enum.Values[awstypes.Mode](), string(awstypes.ModeC)), modeExtra), false),
			},
			"fmt": {
				ValidateFunc: validation.StringInSlice([]string{fmtJSON, fmtText}, false),
			},
			"looped": {
				ValidateFunc: validation.StringInSlice(flattenModes(awstypes.Mode("").Values()), false),
			},
			"local_slice": {
				ValidateFunc: validLocalSlice(),
			},
			"var_all": modeAttr(allModes...),
			"var_sub": modeAttr(subsetModes...),
			"external": {
				ValidateFunc: validation.StringInSlice(tfslices.AppendUnique(enum.Values[awstypes.Mode](), endpoints.RegionID), false),
			},
		},
	}
}
''');
        final scan = scanAwsProvider(root, sdkDir: sdk.path);
        final found = scan.byType['aws_demo_widget']!;
        final byPath = {for (final h in found.hints) h.dotted: h.values};
        expect(byPath, {
          'egress.action': ['a', 'b', 'c'],
          'appended': ['a', 'b', 'c', 'd'],
          'filtered': ['a', 'b', 'd'],
          'fmt': ['json', 'text'],
          'looped': ['a', 'b', 'c'],
          'local_slice': ['x', 'y'],
          'var_all': ['a', 'b', 'c'],
          'var_sub': ['a', 'b'],
        });
        expect(scan.unresolvedSites, ['aws_demo_widget external']);
      },
    );
    test('reads block limits, also when the annotation has no quotes', () {
      writeProvider();
      write('internal/service/widget/gizmo.go', '''
package widget

import (
	"github.com/hashicorp/terraform-plugin-framework-validators/listvalidator"
)

// @FrameworkResource(aws_widget_gizmo, name="Gizmo")
func newGizmoResource(context.Context) (resource.ResourceWithConfigure, error) {
	return &gizmoResource{}, nil
}

func (r *gizmoResource) Schema(ctx context.Context, req resource.SchemaRequest, resp *resource.SchemaResponse) {
	resp.Schema = schema.Schema{
		Blocks: map[string]schema.Block{
			"rule": schema.ListNestedBlock{
				Validators: []validator.List{listvalidator.IsRequired()},
			},
		},
	}
}
''');
      final scan = scanAwsProvider(root, sdkDir: sdkDir);
      expect(scan.blockLimits.resources, {
        'aws_widget_gadget': isEmpty,
        'aws_widget_gizmo': {
          'rule': (required: true, single: false, unread: null),
        },
      });
    });

    group('data sources', () {
      Map<String, List<String>> values(AwsTypeHints hints) => {
        for (final h in hints.hints) h.path.join('.'): h.values,
      };
      Set<String> groups(List<List<List<String>>> groups) => {
        for (final g in groups) g.map((m) => m.join('.')).join(','),
      };

      test('reads value sets and groups of an SDK data source', () {
        writeProvider();
        write('internal/service/widget/widget_data_source.go', '''
package widget

import (
	awstypes "github.com/aws/aws-sdk-go-v2/service/widget/types"
	"github.com/hashicorp/terraform-provider-aws/internal/enum"
)

// @SDKDataSource("aws_widget", name="Widget")
func dataSourceWidget() *schema.Resource {
	return &schema.Resource{
		Schema: map[string]*schema.Schema{
			"id": {
				Type:         schema.TypeString,
				ExactlyOneOf: []string{"id", "name"},
			},
			"name": {
				Type:         schema.TypeString,
				ExactlyOneOf: []string{"id", "name"},
			},
			"mode": {
				Type:             schema.TypeString,
				ValidateDiagFunc: enum.Validate[awstypes.Mode](),
			},
			"filter": {
				Type: schema.TypeList,
				Elem: &schema.Resource{Schema: filterSchema()},
			},
			"parent": sdkv2.ComputedOnlyFromSchema(&schema.Schema{
				Type:         schema.TypeString,
				ValidateFunc: validation.StringInSlice(unknownValues(), false),
			}),
		},
	}
}

func filterSchema() map[string]*schema.Schema {
	level := map[string]*schema.Schema{
		"match": {
			Type:         schema.TypeString,
			ValidateFunc: validation.StringInSlice([]string{"any", "all"}, false),
		},
	}
	level["not"] = &schema.Schema{
		Type: schema.TypeList,
		Elem: &schema.Resource{Schema: filterSchema()},
	}
	return level
}
''');
        final scan = scanAwsProvider(
          root,
          sdkDir: sdkDir,
          inSchema: (type, path) => path.join('.') == 'filter.not',
        );
        final hints = scan.dataSourcesByType['aws_widget']!;
        expect(values(hints), {
          'mode': ['FAST', 'SLOW'],
          'filter.match': ['any', 'all'],
          'filter.not.match': ['any', 'all'],
        });
        expect(groups(hints.groups), {'id,name'});
        expect(
          [
            ...scan.unresolvedSites,
            ...scan.unread,
          ].where((s) => s.startsWith('data.')),
          isEmpty,
          reason: 'a computed-only copy keeps no validator',
        );
        expect(
          groups(scan.byType['aws_widget']!.groups),
          contains('color,type'),
          reason: 'the resource of the same name keeps its own hints',
        );
      });

      test('reads config validators and the sets on the children of a '
          'framework block', () {
        writeProvider();
        write('internal/service/widget/gadget_data_source.go', '''
package widget

// @FrameworkDataSource("aws_widget_gadget", name="Gadget")
func newGadgetDataSource(context.Context) (datasource.DataSourceWithConfigure, error) {
	return &gadgetDataSource{}, nil
}

func (d *gadgetDataSource) Schema(ctx context.Context, req datasource.SchemaRequest, resp *datasource.SchemaResponse) {
	resp.Schema = schema.Schema{
		Attributes: map[string]schema.Attribute{
			"state": schema.StringAttribute{
				Validators: []validator.String{stringvalidator.OneOf(states()...)},
			},
		},
		Blocks: map[string]schema.Block{
			"filter": schema.ListNestedBlock{
				Validators: []validator.List{listvalidator.SizeAtMost(1)},
				NestedObject: schema.NestedBlockObject{
					Validators: []validator.Object{
						tfobjectvalidator.ExactlyOneOfChildren(
							path.MatchRelative().AtName("role"),
						),
					},
					Blocks: map[string]schema.Block{
						"role": schema.ListNestedBlock{
							Validators: []validator.List{listvalidator.SizeAtMost(1)},
							NestedObject: schema.NestedBlockObject{
								Validators: []validator.Object{
									tfobjectvalidator.ExactlyOneOfChildren(
										path.MatchRelative().AtName("group_id"),
										path.MatchRelative().AtName("user_id"),
									),
								},
							},
						},
					},
				},
			},
		},
	}
}

func (d *gadgetDataSource) ConfigValidators(context.Context) []datasource.ConfigValidator {
	return []datasource.ConfigValidator{
		datasourcevalidator.ExactlyOneOf(
			path.MatchRoot("id"),
			path.MatchRoot("name"),
		),
	}
}
''');
        final scan = scanAwsProvider(root, sdkDir: sdkDir);
        expect(groups(scan.dataSourcesByType['aws_widget_gadget']!.groups), {
          'filter.role.group_id,filter.role.user_id',
          'id,name',
        });
        expect(scan.blockLimits.dataSources['aws_widget_gadget'], {
          'filter': (required: false, single: true, unread: null),
          'filter.role': (required: true, single: true, unread: null),
        });
        expect(scan.unresolvedSites.where((s) => s.startsWith('data.')), [
          'data.aws_widget_gadget state',
        ]);
      });
    });
  });

  test('resourceTypeName reads the TypeName suffix', () {
    expect(
      resourceTypeName(
        'resp.TypeName = req.ProviderTypeName + "_dns_record"',
        provider: 'cloudflare',
      ),
      'cloudflare_dns_record',
    );
    expect(resourceTypeName('package x', provider: 'cloudflare'), isNull);
  });

  test('resolveHint follows nested_type and block_types', () {
    final block = {
      'attributes': {
        'mode': {'type': 'string'},
        'count': {'type': 'number'},
        'tags': {
          'type': ['list', 'string'],
        },
        'settings': {
          'nested_type': {
            'attributes': {
              'level': {'type': 'string'},
            },
          },
        },
      },
    };
    expect(resolveHint(block, ['mode']), HintResolution.string);
    expect(resolveHint(block, ['tags']), HintResolution.string);
    expect(resolveHint(block, ['settings', 'level']), HintResolution.string);
    expect(resolveHint(block, ['count']), HintResolution.notString);
    expect(resolveHint(block, ['gone']), HintResolution.missing);
  });

  test('renderHintsYaml round-trips through MmYamlParser', () {
    final yaml = renderHintsYaml(
      repo: 'example/x',
      version: '1.0.0',
      sourcePath: 'internal/services/thing/schema.go',
      hints: const [
        GoEnumHint(
          path: ['settings', 'level'],
          values: ['low', 'high'],
          caseInsensitive: true,
        ),
        GoEnumHint(
          path: ['mode'],
          values: ['a.b', r'$x'],
          caseInsensitive: true,
        ),
      ],
    );
    expect((loadYaml(yaml) as YamlMap)['provider_version'], '1.0.0');
    final parsed = const MmYamlParser().parseString(yaml).fieldOverrides;
    expect(parsed['mode']!.enumValues, ['a.b', r'$x']);
    expect(parsed['settings.level']!.enumValues, ['low', 'high']);
  });

  test('renderHintsYaml writes exactly-one groups, with or without enums', () {
    final yaml = renderHintsYaml(
      repo: 'hashicorp/terraform-provider-aws',
      version: '1.0.0',
      sourcePath: 'internal/service/thing/thing.go',
      hints: const [],
      groups: const [
        [
          ['a'],
          ['b'],
        ],
        [
          ['settings', 'x'],
          ['settings', 'y'],
        ],
      ],
      atMostOne: const [
        [
          ['d'],
          ['c'],
        ],
      ],
    );
    final doc = loadYaml(yaml) as YamlMap;
    expect(doc.containsKey('properties'), isFalse);
    expect(doc['exactly_one_of_groups'], [
      ['a', 'b'],
      ['settings.x', 'settings.y'],
    ]);
    expect(doc['at_most_one_of_groups'], [
      ['d', 'c'],
    ]);
  });

  test('renderHintsYaml writes the block limits in path order', () {
    final yaml = renderHintsYaml(
      repo: 'hashicorp/terraform-provider-aws',
      version: '1.0.0',
      sourcePath: 'internal/service/thing/thing.go',
      hints: const [],
      requiredBlocks: const ['rule.filter', 'rule'],
      singleBlocks: const ['rule'],
    );
    final doc = loadYaml(yaml) as YamlMap;
    expect(doc['required_blocks'], ['rule', 'rule.filter']);
    expect(doc['single_blocks'], ['rule']);
  });

  test('groupSkipReason keeps sibling inputs that schema.json declares', () {
    final block = {
      'attributes': {
        'a': {'type': 'string', 'optional': true},
        'b': {'type': 'string', 'optional': true},
        'id': {'type': 'string', 'computed': true},
      },
      'block_types': {
        'settings': {
          'block': {
            'attributes': {
              'x': {'type': 'string', 'optional': true},
            },
          },
        },
      },
    };
    expect(
      groupSkipReason(block, [
        ['a'],
        ['b'],
      ]),
      isNull,
    );
    expect(
      groupSkipReason(block, [
        ['a'],
        ['settings', 'x'],
      ]),
      'members in different blocks',
    );
    expect(
      groupSkipReason(block, [
        ['a'],
        ['gone'],
      ]),
      'gone is not in schema.json',
    );
    expect(
      groupSkipReason(block, [
        ['a'],
        ['id'],
      ]),
      'id is computed-only',
    );
  });

  group('writeProviderHints', () {
    late Directory dir;
    setUp(() => dir = Directory.systemTemp.createTempSync('hints_write_'));
    tearDown(() => dir.deleteSync(recursive: true));

    AwsTypeHints typeHints(Map<String, List<String>> enums) => (
      sourcePath: 'internal/services/widget/widget.go',
      hints: [
        for (final MapEntry(:key, :value) in enums.entries)
          GoEnumHint(
            path: key.split('.'),
            values: value,
            caseInsensitive: false,
          ),
      ],
      groups: const [],
      atMostOne: const [],
    );
    Map<String, dynamic> block(Map<String, String> attributes) => {
      'attributes': {
        for (final MapEntry(:key, :value) in attributes.entries)
          key: {'type': value, 'optional': true},
      },
    };

    test('writes each kind to its own directory, checked against its own '
        'schema', () {
      File(p.join(dir.path, 'hints', 'data', 'x_gone.yaml'))
        ..createSync(recursive: true)
        ..writeAsStringSync('provider_version: 0.9.0\n');
      final report = writeProviderHints(
        schemaDir: dir.path,
        repo: 'example/terraform-provider-x',
        version: '1.0.0',
        found: (
          resources: {
            'x_widget': typeHints({
              'kind': ['a', 'b'],
            }),
          },
          dataSources: {
            'x_widget': typeHints({
              'kind': ['data', 'only'],
              'retired': ['x'],
            }),
            'x_lookup': typeHints({
              'mode': ['fast', 'slow'],
            }),
            'x_resource_only': typeHints({
              'kind': ['a'],
            }),
          },
        ),
        schemas: (
          resources: {
            'x_widget': block({'kind': 'string'}),
            'x_resource_only': block({'kind': 'string'}),
          },
          dataSources: {
            'x_widget': block({'kind': 'string'}),
            'x_lookup': block({'mode': 'string'}),
          },
        ),
        readme: 'readme\n',
      );

      final written = [
        for (final f in Directory(
          p.join(dir.path, 'hints'),
        ).listSync(recursive: true).whereType<File>())
          p.relative(f.path, from: dir.path),
      ]..sort();
      expect(written, [
        p.join('hints', 'README.md'),
        p.join('hints', 'data', 'x_lookup.yaml'),
        p.join('hints', 'data', 'x_widget.yaml'),
        p.join('hints', 'x_widget.yaml'),
      ]);
      expect(report.files, 3);
      expect(report.skipped, [
        'data.x_resource_only (not in schema.json)',
        'data.x_widget.retired (not in schema.json)',
      ]);

      final enums = ProviderEnums.load(dir.path, providerVersion: '1.0.0');
      List<String>? values(String type, WrapperOverride o, String path) =>
          enums.nestedHints(type, o).enumValues(path.split('.'), null);
      const resource = WrapperOverride(outputDir: 'widget');
      const data = WrapperOverride(
        outputDir: 'data',
        kind: WrapperOverrideKind.dataSource,
      );
      expect(values('x_widget', resource, 'kind'), ['a', 'b']);
      expect(values('x_widget', data, 'kind'), ['data', 'only']);
      expect(values('x_lookup', data, 'mode'), ['fast', 'slow']);
      expect(values('x_lookup', resource, 'mode'), isNull);
    });

    test('writes the limits of list blocks and reports the others', () {
      final report = writeProviderHints(
        schemaDir: dir.path,
        repo: 'example/terraform-provider-x',
        version: '1.0.0',
        found: (
          resources: {'x_widget': typeHints(const {})},
          dataSources: const {},
        ),
        blockLimits: const (
          resources: {
            'x_widget': {
              'rule': (required: true, single: true, unread: null),
              'free': (required: false, single: false, unread: null),
              'gone': (required: false, single: true, unread: null),
            },
          },
          dataSources: {},
        ),
        schemas: (
          resources: {
            'x_widget': {
              'block_types': {
                for (final name in ['rule', 'free'])
                  name: {'nesting_mode': 'list', 'block': <String, dynamic>{}},
              },
            },
          },
          dataSources: const {},
        ),
        readme: 'readme\n',
      );
      final hints =
          loadYaml(
                File(
                  p.join(dir.path, 'hints', 'x_widget.yaml'),
                ).readAsStringSync(),
              )
              as YamlMap;
      expect(hints['required_blocks'], ['rule']);
      expect(hints['single_blocks'], ['rule']);
      expect((report.requiredBlocks, report.singleBlocks), (1, 1));
      expect(report.skipped, ['x_widget.gone (no list or set block)']);
    });

    test('rejects a data source hint on a non-string input and keeps no '
        'hints', () {
      expect(
        () => writeProviderHints(
          schemaDir: dir.path,
          repo: 'example/terraform-provider-x',
          version: '1.0.0',
          found: (
            resources: const {},
            dataSources: {
              'x_widget': typeHints({
                'count': ['1', '2'],
              }),
            },
          ),
          schemas: (
            resources: const {},
            dataSources: {
              'x_widget': block({'count': 'number'}),
            },
          ),
          readme: 'readme\n',
        ),
        throwsA(
          isA<FormatException>().having(
            (e) => e.message,
            'message',
            contains('data.x_widget.count'),
          ),
        ),
      );
      expect(Directory(p.join(dir.path, 'hints')).existsSync(), isFalse);
    });
  });

  for (final fixture in _fixtures) {
    group('the committed ${p.basename(fixture)} hints', () {
      final hintsDir = Directory(p.join(fixture, 'hints'));
      final version = File(
        p.join(fixture, 'provider_version.txt'),
      ).readAsStringSync().trim();
      final schema =
          jsonDecode(File(p.join(fixture, 'schema.json')).readAsStringSync())
              as Map<String, dynamic>;
      final provider = (schema['provider_schemas'] as Map).values.single as Map;
      final resources = provider['resource_schemas'] as Map<String, dynamic>;
      final files = hintsDir
          .listSync()
          .whereType<File>()
          .where((f) => f.path.endsWith('.yaml'))
          .toList();

      test('exist', () => expect(files, isNotEmpty));

      test('are at the fixture version and resolve to string inputs', () {
        for (final file in files) {
          final src = file.readAsStringSync();
          final type = p.basenameWithoutExtension(file.path);
          expect(
            (loadYaml(src) as YamlMap)['provider_version'],
            version,
            reason: file.path,
          );
          final block = (resources[type] as Map?)?['block'];
          expect(block, isNotNull, reason: '$type is not in schema.json');
          final parsed = const MmYamlParser().parseString(src).fieldOverrides;
          for (final MapEntry(:key, :value) in parsed.entries) {
            if (value.enumValues == null) continue;
            expect(
              resolveHint(
                (block as Map).cast<String, dynamic>(),
                key.split('.'),
              ),
              HintResolution.string,
              reason: '$type.$key',
            );
          }
        }
      });

      test('seal only sibling inputs that schema.json declares', () {
        for (final file in files) {
          final type = p.basenameWithoutExtension(file.path);
          final doc = loadYaml(file.readAsStringSync()) as YamlMap;
          final block = ((resources[type] as Map)['block'] as Map)
              .cast<String, dynamic>();
          for (final g in [
            ...?doc['exactly_one_of_groups'] as YamlList?,
            ...?doc['at_most_one_of_groups'] as YamlList?,
          ]) {
            final members = [
              for (final m in g as YamlList) m.toString().split('.'),
            ];
            expect(groupSkipReason(block, members), isNull, reason: '$type $g');
          }
        }
      });
    });
  }

  test('an unresolved value-set validator needs a ledger reason', () {
    expect(
      unresolvedSiteErrors(
        ['azurerm_a x', 'azurerm_a x', 'azurerm_b y'],
        {'azurerm_a x': 'computed at run time', 'azurerm_c z': 'gone'},
      ),
      [
        contains('unresolved validator: azurerm_b y'),
        contains(
          'stale tool/provider_hints_unresolved.yaml entry: azurerm_c z',
        ),
      ],
    );
    expect(
      unresolvedSiteErrors(['azurerm_a x'], {'azurerm_a x': 'r'}),
      isEmpty,
    );
  });

  test('matchGoBracket skips brackets inside string literals', () {
    final toks = tokenizeGo(
      'fn(")", "{", map[string]string{"}": "("}, []string{"a", "b"})',
    );
    final open = toks.indexWhere((t) => t.kind == GoTok.punct && t.text == '(');
    expect(matchGoBracket(toks, open), toks.length - 1);

    final innerBrace = toks.indexWhere(
      (t) => t.kind == GoTok.punct && t.text == '{',
    );
    expect(toks[matchGoBracket(toks, innerBrace)], (
      kind: GoTok.punct,
      text: '}',
    ));

    final unclosed = tokenizeGo('fn(a, b');
    final uOpen = unclosed.indexWhere(
      (t) => t.kind == GoTok.punct && t.text == '(',
    );
    expect(
      () => matchGoBracket(unclosed, uOpen, unclosedMessage: 'missing close'),
      throwsA(
        isA<FormatException>().having(
          (e) => e.message,
          'message',
          'missing close',
        ),
      ),
    );
    expect(matchGoBracket(unclosed, uOpen, unclosed: -1), -1);
    expect(matchGoBracket(toks, open, end: 4, unclosed: 4), 4);
  });

  test('parseGoModule and readGoModule read the module directive', () {
    expect(
      parseGoModule('// comment\nmodule example.com/provider\n\ngo 1.24\n'),
      'example.com/provider',
    );
    expect(() => parseGoModule('go 1.24\n'), throwsFormatException);

    final tmp = Directory.systemTemp.createTempSync('go_mod_test_');
    addTearDown(() => tmp.deleteSync(recursive: true));
    File(
      p.join(tmp.path, 'go.mod'),
    ).writeAsStringSync('module github.com/acme/terraform-provider-demo\n');
    expect(readGoModule(tmp), 'github.com/acme/terraform-provider-demo');
  });

  for (final provider in [
    'appwrite',
    'aws',
    'azurerm',
    'cloudflare',
    'supabase',
  ]) {
    test('the $provider unresolved ledger gives every entry a reason', () {
      final ledger = readUnresolvedLedger(provider);
      expect(ledger.values.where((r) => r.trim().length < 20), isEmpty);
    });
  }
}
