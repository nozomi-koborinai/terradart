import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:test/test.dart';

import 'extract_provider_hints.dart';

void main() {
  late Directory root;
  setUp(() {
    root = Directory.systemTemp.createTempSync('framework_data_');
    File(
      p.join(root.path, 'go.mod'),
    ).writeAsStringSync('module example.com/x\n');
  });
  tearDown(() => root.deleteSync(recursive: true));

  void write(String path, String src) =>
      File(p.join(root.path, 'internal', 'services', path))
        ..parent.createSync(recursive: true)
        ..writeAsStringSync(src);

  String metadata(String suffix) =>
      '''
func (d *DataSource) Metadata(ctx context.Context, req datasource.MetadataRequest, resp *datasource.MetadataResponse) {
	resp.TypeName = req.ProviderTypeName + "_$suffix"
}
''';

  Set<String> groups(List<List<List<String>>> groups) => {
    for (final g in groups) g.map((m) => m.join('.')).join(','),
  };

  test('reads a schema file beside the data source, and one in the same '
      'file', () {
    write('rule/data_source.go', 'package rule\n${metadata('rule')}');
    write('rule/data_source_schema.go', '''
package rule

import "github.com/hashicorp/terraform-plugin-framework-validators/stringvalidator"

func DataSourceSchema(ctx context.Context) schema.Schema {
	return schema.Schema{
		Attributes: map[string]schema.Attribute{
			"mode": schema.StringAttribute{
				Validators: []validator.String{stringvalidator.OneOf("on", "off")},
			},
		},
	}
}

func (d *DataSource) ConfigValidators(_ context.Context) []datasource.ConfigValidator {
	return []datasource.ConfigValidator{
		datasourcevalidator.ExactlyOneOf(path.MatchRoot("rule_id"), path.MatchRoot("filter")),
	}
}
''');
    write('domain/data_source.go', '''
package domain
${metadata('domain')}
func (d *DataSource) ConfigValidators(_ context.Context) []datasource.ConfigValidator {
	return []datasource.ConfigValidator{
		datasourcevalidator.Conflicting(path.MatchRoot("id"), path.MatchRoot("domain")),
	}
}
''');
    final scan = scanFrameworkProvider(
      root,
      provider: 'x',
      knownTypes: const [],
      dataSourceTypes: ['x_rule', 'x_domain'],
    );
    final rule = scan.dataSourcesByType['x_rule']!;
    expect(rule.sourcePath, 'internal/services/rule/data_source_schema.go');
    expect(rule.hints.single.values, ['on', 'off']);
    expect(groups(rule.groups), {'rule_id,filter'});
    final domain = scan.dataSourcesByType['x_domain']!;
    expect(groups(domain.groups), isEmpty);
    expect(groups(domain.atMostOne), {'id,domain'});
    expect(scan.unresolvedSites, isEmpty);
  });

  test('a branch between two scopes makes a conflict an exactly-one group', () {
    write('rule/data_source.go', '''
package rule
${metadata('rule')}
type RuleModel struct {
	AccountID types.String `tfsdk:"account_id"`
	ZoneID    types.String `tfsdk:"zone_id"`
}

func (m *RuleModel) toReadParams() (params Params) {
	if !m.AccountID.IsNull() {
		params.AccountID = x.F(m.AccountID.ValueString())
	} else {
		params.ZoneID = x.F(m.ZoneID.ValueString())
	}
	return
}

func (d *DataSource) Read(ctx context.Context, req datasource.ReadRequest, resp *datasource.ReadResponse) {
	var data *RuleModel
	resp.Diagnostics.Append(req.Config.Get(ctx, &data)...)
	params := data.toReadParams()
}

func (d *DataSource) ConfigValidators(_ context.Context) []datasource.ConfigValidator {
	return []datasource.ConfigValidator{
		datasourcevalidator.Conflicting(path.MatchRoot("account_id"), path.MatchRoot("zone_id")),
	}
}
''');
    final rule = scanFrameworkProvider(
      root,
      provider: 'x',
      knownTypes: const [],
      dataSourceTypes: ['x_rule'],
    ).dataSourcesByType['x_rule']!;
    expect(groups(rule.groups), {'account_id,zone_id'});
    expect(rule.atMostOne, isEmpty);
  });

  test('lists a value set that it cannot read', () {
    write('rule/data_source.go', '''
package rule

import "github.com/hashicorp/terraform-plugin-framework-validators/stringvalidator"
${metadata('rule')}
func Schema() schema.Schema {
	return schema.Schema{
		Attributes: map[string]schema.Attribute{
			"mode": schema.StringAttribute{
				Validators: []validator.String{stringvalidator.OneOf(modes(ctx)...)},
			},
		},
	}
}
''');
    expect(
      scanFrameworkProvider(
        root,
        provider: 'x',
        knownTypes: const [],
        dataSourceTypes: ['x_rule'],
      ).unresolvedSites.single,
      startsWith('data.x_rule mode'),
    );
  });

  test('a data source without a source file fails', () {
    write('rule/data_source.go', 'package rule\n${metadata('rule')}');
    expect(
      () => scanFrameworkProvider(
        root,
        provider: 'x',
        knownTypes: const [],
        dataSourceTypes: ['x_rule', 'x_ghost'],
      ),
      throwsA(
        isA<FormatException>().having(
          (e) => e.message,
          'message',
          contains('x_ghost'),
        ),
      ),
    );
  });
}
