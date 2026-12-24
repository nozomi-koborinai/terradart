import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:test/test.dart';

import 'extract_provider_hints.dart';
import 'provider_hints_aws.dart';
import 'provider_hints_framework_flat.dart';

const _sdk = (path: 'github.com/acme/sdk/pkg', version: 'v1.2.3');

const _goMod = '''
module github.com/acme/terraform-provider-acme

require (
	github.com/hashicorp/terraform-plugin-framework-validators v0.19.0
	github.com/acme/sdk v0.1.0
	github.com/acme/sdk/pkg v1.2.3
)

require github.com/BurntSushi/toml v1.5.0
''';

const _resourceBase = '''
package framework

func (r *ResourceBase) Metadata(_ context.Context, req resource.MetadataRequest, resp *resource.MetadataResponse) {
	resp.TypeName = fmt.Sprintf("%s_%s", req.ProviderTypeName, r.name)
}

func (r *ResourceBase) SetName(name string) {
	r.name = name
}
''';

const _validators = '''
package validators

import (
	"github.com/hashicorp/terraform-plugin-framework-validators/stringvalidator"
	"github.com/acme/sdk/pkg/api"
)

var knownRegions = []string{
	string(api.RegionEast),
	string(api.RegionWest),
}

func Region() validator.String {
	return stringvalidator.OneOf(knownRegions...)
}

func URL(schemes ...string) validator.String {
	return urlValidator{schemes: schemes}
}
''';

const _sdkTypes = '''
package api

const (
	KeyTypePublic KeyType = "public"
	KeyTypeSecret KeyType = "secret"
)

const (
	RegionEast Region = "east"
	RegionWest Region = "west"
)
''';

String _resource(
  String name,
  String attributes, {
  String embedded = 'framework.ResourceBase',
  String extra = '',
}) =>
    '''
package provider

import (
	"github.com/hashicorp/terraform-plugin-framework-validators/stringvalidator"
	"github.com/hashicorp/terraform-plugin-framework/path"
	"github.com/acme/sdk/pkg/api"

	"github.com/acme/terraform-provider-acme/internal/framework"
	"github.com/acme/terraform-provider-acme/internal/validators"
)

func New() resource.Resource {
	r := thing{}
	r.SetName("$name")
	return &r
}

type thing struct {
	$embedded
}

func (r *thing) Schema(_ context.Context, _ resource.SchemaRequest, resp *resource.SchemaResponse) {
	resp.Schema = schema.Schema{
		Attributes: map[string]schema.Attribute{
			$attributes
		},
	}
}
$extra
''';

String _string(String name, String validator) =>
    '"$name": schema.StringAttribute{\n'
    '	Validators: []validator.String{$validator},\n'
    '},\n';

void main() {
  late Directory root;
  late Directory modules;
  final downloaded = <GoModule>[];

  void write(String path, String src) => File(p.join(root.path, path))
    ..parent.createSync(recursive: true)
    ..writeAsStringSync(src);

  setUp(() {
    downloaded.clear();
    root = Directory.systemTemp.createTempSync('hints_flat_');
    modules = Directory.systemTemp.createTempSync('hints_modules_');
    write('go.mod', _goMod);
    write('internal/framework/resource_base.go', _resourceBase);
    write('internal/validators/region.go', _validators);
  });
  tearDown(() {
    root.deleteSync(recursive: true);
    modules.deleteSync(recursive: true);
  });

  Future<AwsHintsScan> scan(List<String> resourceTypes) =>
      scanFlatFrameworkProvider(
        root,
        provider: 'acme',
        resourceTypes: resourceTypes,
        modulesDir: modules.path,
        download: (module, dir) async {
          downloaded.add(module);
          File(
              p.join(
                dir,
                '${module.path}@${module.version}',
                'api',
                'types.gen.go',
              ),
            )
            ..parent.createSync(recursive: true)
            ..writeAsStringSync(_sdkTypes);
        },
      );

  Map<String, List<String>> hints(AwsHintsScan scan, String type) => {
    for (final h in scan.byType[type]!.hints) h.dotted: h.values,
  };

  test('selects a tree with resource files and no internal/services', () {
    expect(isFlatFrameworkProviderSource(root), isFalse);
    write('internal/provider/key_ephemeral_resource.go', '');
    write('internal/provider/key_data_source.go', '');
    expect(isFlatFrameworkProviderSource(root), isFalse);
    write('internal/provider/key_resource.go', '');
    expect(isFlatFrameworkProviderSource(root), isTrue);
    Directory(p.join(root.path, 'internal', 'services')).createSync();
    expect(isFlatFrameworkProviderSource(root), isFalse);
  });

  test('evaluates module constants and local helpers, for resources '
      'only', () async {
    write(
      'internal/provider/key_resource.go',
      _resource(
        'key',
        _string(
              'type',
              'stringvalidator.OneOf(string(api.KeyTypeSecret), '
                  'string(api.KeyTypePublic))',
            ) +
            _string('mode', 'stringvalidator.OneOf("fast", "slow")') +
            _string('home', 'validators.Region()') +
            _string('site', 'validators.URL("https")') +
            _string(
              'role',
              'stringvalidator.Any(stringvalidator.OneOf("owner"), '
                  'validators.URL("https"))',
            ) +
            _string(
              'secret',
              'stringvalidator.ExactlyOneOf(path.MatchRoot("secret_wo"))',
            ),
        extra: '''
func (r *thing) ConfigValidators(_ context.Context) []resource.ConfigValidator {
	return []resource.ConfigValidator{
		resourcevalidator.ExactlyOneOf(
			path.MatchRoot("url"),
			path.MatchRoot("inline"),
		),
	}
}
''',
      ),
    );
    write(
      'internal/provider/key_ephemeral_resource.go',
      _resource('key', _string('type', 'stringvalidator.OneOf("ephemeral")')),
    );
    write(
      'internal/provider/key_data_source.go',
      _resource('key', _string('type', 'stringvalidator.OneOf("data")')),
    );

    final result = await scan(['acme_key']);
    expect(downloaded, [_sdk]);
    expect(result.byType.keys, ['acme_key']);
    expect(
      result.byType['acme_key']!.sourcePath,
      p.join('internal', 'provider', 'key_resource.go'),
    );
    expect(hints(result, 'acme_key'), {
      'type': ['secret', 'public'],
      'mode': ['fast', 'slow'],
      'home': ['east', 'west'],
    });
    expect(
      [
        for (final g in result.byType['acme_key']!.groups)
          g.map((m) => m.join('.')).join(','),
      ],
      ['secret,secret_wo', 'url,inline'],
    );
    expect(result.unresolvedSites, isEmpty);
  });

  test('reads no value set from a default or a plan modifier', () async {
    write('go.mod', '$_goMod\nreplace github.com/acme/sdk/pkg => ../pkg\n');
    write(
      'internal/provider/key_resource.go',
      _resource('key', '''
"home": schema.StringAttribute{
	Default: stringdefault.StaticString(string(api.RegionEast)),
	PlanModifiers: []planmodifier.String{
		replaceUnless(stringvalidator.OneOf("east")),
		replaceUnless(validators.Region()),
	},
	Validators: []validator.String{stringvalidator.OneOf("north", "south")},
},
"site": schema.StringAttribute{
	PlanModifiers: []planmodifier.String{replaceUnless(validators.Region())},
},
'''),
    );
    final result = await scan(['acme_key']);
    expect(hints(result, 'acme_key'), {
      'home': ['north', 'south'],
    });
    expect(result.unresolvedSites, isEmpty);
    expect(downloaded, isEmpty);
  });

  test('reads a type name the resource writes itself', () async {
    write(
      'internal/provider/key_resource.go',
      _resource(
        'ignored',
        _string('mode', 'stringvalidator.OneOf("fast")'),
        embedded: 'client *api.Client',
        extra: '''
func (r *thing) Metadata(_ context.Context, req resource.MetadataRequest, resp *resource.MetadataResponse) {
	resp.TypeName = req.ProviderTypeName + "_key"
}
''',
      ),
    );
    final result = await scan(['acme_key']);
    expect(result.byType.keys, ['acme_key']);
    expect(downloaded, isEmpty);
  });

  test('fails on a resource whose type name it cannot confirm', () async {
    write(
      'internal/provider/key_resource.go',
      _resource('key', _string('mode', 'stringvalidator.OneOf("fast")')),
    );
    final failure = throwsA(
      isA<FormatException>().having(
        (e) => e.message,
        'message',
        'no internal/provider/*_resource.go names acme_key',
      ),
    );
    write(
      'internal/framework/resource_base.go',
      _resourceBase.replaceFirst('"%s_%s"', '"%s_v2_%s"'),
    );
    await expectLater(scan(['acme_key']), failure);
    write(
      'internal/framework/resource_base.go',
      _resourceBase.replaceFirst('r.name = name', 'r.label = name'),
    );
    await expectLater(scan(['acme_key']), failure);
  });

  test('reports every value set it cannot evaluate, and a stale ledger '
      'entry', () async {
    write('internal/provider/sizes.go', '''
package provider

import "github.com/hashicorp/terraform-plugin-framework-validators/stringvalidator"

var sizeValidator = stringvalidator.OneOf(loadSizes()...)

func sizeAttributes() map[string]schema.Attribute {
	return map[string]schema.Attribute{
		"size": schema.StringAttribute{
			Validators: []validator.String{stringvalidator.OneOf("s", "m")},
		},
	}
}
''');
    write(
      'internal/provider/key_resource.go',
      _resource(
        'key',
        '${_string('type', 'stringvalidator.OneOf(string(api.KeyTypeGone))')}'
            '${_string('mode', 'stringvalidator.OneOf("fast", api.Slow())')}'
            '${_string('size', 'sizeValidator')}'
            '"compute": schema.SingleNestedAttribute{\n'
            '	Attributes: sizeAttributes(),\n'
            '},\n',
      ),
    );
    final result = await scan(['acme_key']);
    expect(hints(result, 'acme_key'), isEmpty);
    expect(result.unresolvedSites, [
      'acme_key type',
      'acme_key mode',
      'acme_key size',
      'acme_key compute',
    ]);
    expect(
      unresolvedSiteErrors(result.unresolvedSites, {
        'acme_key mode': 'r',
        'acme_key size': 'r',
        'acme_key compute': 'r',
        'acme_key gone': 'r',
      }),
      [
        contains('unresolved value-set validator: acme_key type'),
        contains('stale tool/provider_hints_unresolved.yaml entry'),
      ],
    );
  });

  group('goModuleOf', () {
    test('takes the longest required module path', () {
      expect(goModuleOf(_goMod, 'github.com/acme/sdk/pkg/api'), _sdk);
      expect(
        goModuleOf(
          'require github.com/acme/sdk/pkg v1.2.3\n'
              'require github.com/acme/sdk v0.1.0\n',
          'github.com/acme/sdk/pkg/api',
        ),
        _sdk,
      );
      expect(goModuleOf(_goMod, 'github.com/acme/sdk/other'), (
        path: 'github.com/acme/sdk',
        version: 'v0.1.0',
      ));
      expect(goModuleOf(_goMod, 'github.com/acme/sdk/pkgs'), (
        path: 'github.com/acme/sdk',
        version: 'v0.1.0',
      ));
      expect(goModuleOf(_goMod, 'net/http'), isNull);
      expect(
        goModuleOf(
          _goMod,
          'github.com/hashicorp/terraform-plugin-framework-validators/x',
        ),
        isNull,
      );
    });

    test('rejects a module that go.mod replaces', () {
      for (final replace in [
        'replace github.com/acme/sdk/pkg => ../pkg\n',
        'replace (\n\tgithub.com/acme/sdk/pkg v1.2.3 => example.com/x v1.0.0\n)\n',
      ]) {
        final goMod = '$_goMod\n$replace';
        expect(
          () => goModuleOf(goMod, 'github.com/acme/sdk/pkg/api'),
          throwsFormatException,
          reason: replace,
        );
        expect(goModuleOf(goMod, 'github.com/acme/sdk/other'), isNotNull);
      }
    });

    test('names the module proxy archive', () {
      expect(
        '${goModuleZipUrl(_sdk)}',
        'https://proxy.golang.org/github.com/acme/sdk/pkg/@v/v1.2.3.zip',
      );
      expect(
        '${goModuleZipUrl(goModuleOf(_goMod, 'github.com/BurntSushi/toml')!)}',
        'https://proxy.golang.org/github.com/!burnt!sushi/toml/@v/v1.5.0.zip',
      );
    });
  });
}
