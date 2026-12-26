import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:terradart_codegen/src/codegen/wrapper_overrides/wrapper_override.dart';
import 'package:test/test.dart';

import 'provider_hints_switch.dart';

String _resource(String create, {String extra = ''}) =>
    '''
package thing

const colTypeString = "string"

type thingModel struct {
	ID       types.String `tfsdk:"id"`
	Kind     types.String `tfsdk:"type"`
	Size     types.Int64  `tfsdk:"size"`
	Password types.String `json:"-" tfsdk:"password"`
}

func (r *thingResource) Create(ctx context.Context, req resource.CreateRequest, resp *resource.CreateResponse) {
	var plan thingModel
	resp.Diagnostics.Append(req.Plan.Get(ctx, &plan)...)
	if resp.Diagnostics.HasError() {
		return
	}
$create
}
$extra
''';

const _switchInCreate = '''
	kind := plan.Kind.ValueString()
	array := plan.ID.ValueBool()

	switch kind {
	case colTypeString:
		if plan.Size.IsNull() {
			resp.Diagnostics.AddError("Missing attribute", "size is required")
			return
		}
	case "integer", "bigint":
		switch plan.ID.ValueString() {
		case "nested":
		default:
		}
	default:
		resp.Diagnostics.AddError("Unsupported type", kind)
		return
	}
''';

void main() {
  late Directory dir;
  setUp(() => dir = Directory.systemTemp.createTempSync('switch_hints_'));
  tearDown(() => dir.deleteSync(recursive: true));

  (Map<String, List<String>>, List<String>) scan(
    String resource, {
    String? other,
  }) {
    final file = File(p.join(dir.path, 'resource.go'))
      ..writeAsStringSync(resource);
    if (other != null) {
      File(p.join(dir.path, 'routes.go')).writeAsStringSync(other);
    }
    final found = scanCreateSwitches(file);
    return (
      {for (final h in found.hints) h.dotted: h.values},
      found.unresolvedSites,
    );
  }

  test('reads the cases of a rejecting switch, consts resolved', () {
    final (sets, unresolved) = scan(_resource(_switchInCreate));
    expect(sets, {
      'type': ['string', 'integer', 'bigint'],
    });
    expect(unresolved, isEmpty);
  });

  test('follows Create into another file of the package', () {
    final (sets, unresolved) = scan(
      _resource('	prov, err := createThing(r.client, plan)'),
      other: '''
package thing

const typeSES = "ses"

var errUnsupportedType = errors.New("unsupported type")

func createThing(c *client, plan thingModel) (*Thing, error) {
	switch plan.Kind.ValueString() {
	case "smtp":
		return c.smtp()
	case typeSES:
		return c.ses()
	default:
		return nil, errUnsupportedType
	}
}
''',
    );
    expect(sets, {
      'type': ['smtp', 'ses'],
    });
    expect(unresolved, isEmpty);
  });

  test('ignores a switch that accepts any other value', () {
    for (final fallback in [
      '',
      '	default:\n		send(kind)\n',
      '	default:\n		if err := send(kind); err != nil {\n'
          '			resp.Diagnostics.AddError("Failed", err.Error())\n		}\n',
    ]) {
      final (sets, unresolved) = scan(
        _resource('''
	kind := plan.Kind.ValueString()
	switch kind {
	case "a":
$fallback	}
'''),
      );
      expect(sets, isEmpty, reason: fallback);
      expect(unresolved, isEmpty, reason: fallback);
    }
  });

  test('ignores a switch Create does not reach', () {
    final (sets, _) = scan(
      _resource(
        '',
        extra: '''
func (r *thingResource) Update(ctx context.Context) {
	var plan thingModel
	switch plan.Kind.ValueString() {
	case "a":
	default:
		resp.Diagnostics.AddError("Unsupported type", "")
	}
}
''',
      ),
    );
    expect(sets, isEmpty);
  });

  test('ignores a switch over a value of another struct', () {
    final (sets, _) = scan(
      _resource(
        '	check(other)',
        extra: '''
func check(o otherModel) error {
	switch o.Kind.ValueString() {
	case "a":
		return nil
	default:
		return errors.New("unsupported")
	}
}
''',
      ),
    );
    expect(sets, isEmpty);
  });

  test('a case it cannot read makes the attribute unresolved', () {
    final (sets, unresolved) = scan(
      _resource('''
	switch plan.Kind.ValueString() {
	case "a", sdk.KindB:
	default:
		resp.Diagnostics.AddError("Unsupported type", "")
	}
'''),
    );
    expect(sets, isEmpty);
    expect(unresolved, ['type']);
  });

  test('two switches that disagree make the attribute unresolved', () {
    String check(String cases) =>
        '''
	switch plan.Kind.ValueString() {
	case $cases:
	default:
		resp.Diagnostics.AddError("Unsupported type", "")
	}
''';
    expect(scan(_resource(check('"a", "b"') + check('"b", "a"'))).$1, {
      'type': ['a', 'b'],
    });
    final (sets, unresolved) = scan(
      _resource(check('"a", "b"') + check('"a"')),
    );
    expect(sets, isEmpty);
    expect(unresolved, ['type']);
  });

  group('scanScopeBranches', () {
    String pair(String elseBody) =>
        '''
	params := Params{}
	if !plan.ID.IsNull() {
		params.ID = x.F(plan.ID.ValueString())
	} else {
		$elseBody
	}
''';

    List<List<List<String>>> branches(String create) => scanScopeBranches(
      File(p.join(dir.path, 'resource.go'))..writeAsStringSync(create),
      WrapperOverrideKind.resource,
    );

    test('pairs the inputs of which Create sends one', () {
      expect(
        branches(_resource(pair('params.Kind = x.F(plan.Kind.ValueString())'))),
        [
          [
            ['id'],
            ['type'],
          ],
        ],
      );
    });

    test('ignores an else that sends a fixed value', () {
      expect(branches(_resource(pair('params.Kind = x.F("any")'))), isEmpty);
    });

    test('fails on an input that is not a string attribute', () {
      expect(
        () => branches(
          _resource(pair('params.Size = x.F(plan.Size.ValueInt64())')),
        ),
        throwsFormatException,
      );
    });
  });
}
