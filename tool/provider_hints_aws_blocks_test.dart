import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:test/test.dart';

import 'provider_hints_aws_blocks.dart';

const _module = 'github.com/hashicorp/terraform-provider-aws';

void main() {
  late Directory root;
  setUp(() => root = Directory.systemTemp.createTempSync('aws_blocks_'));
  tearDown(() => root.deleteSync(recursive: true));

  void write(String path, String src) => File(p.join(root.path, path))
    ..parent.createSync(recursive: true)
    ..writeAsStringSync(src);

  /// The limits of a resource whose `Schema` method has [body] and whose
  /// package also declares [more].
  BlockLimits read(String body, {String more = ''}) {
    write('names/names.go', '''
package names

const (
	AttrRule  = "rule"
	AttrScope = "scope"
)
''');
    write('internal/service/widget/widget.go', '''
package widget

import (
	"context"
	"maps"

	"github.com/hashicorp/terraform-plugin-framework-validators/listvalidator"
	"github.com/hashicorp/terraform-plugin-framework-validators/setvalidator"
	"github.com/hashicorp/terraform-plugin-framework/resource"
	"github.com/hashicorp/terraform-plugin-framework/resource/schema"
	"github.com/hashicorp/terraform-plugin-framework/schema/validator"
	"github.com/hashicorp/terraform-provider-aws/names"
)

func newWidgetResource(context.Context) (resource.ResourceWithConfigure, error) {
	return &widgetResource{}, nil
}

type widgetResource struct{}

func (r *widgetResource) Schema(ctx context.Context, req resource.SchemaRequest, resp *resource.SchemaResponse) {
$body
}

$more
''');
    return AwsBlockLimits(root, _module).read('widget', 'newWidgetResource');
  }

  List<String> text(BlockLimits limits) => [
    for (final MapEntry(:key, :value) in limits.entries)
      '$key'
          '${value.required ? ' required' : ''}'
          '${value.single ? ' single' : ''}'
          '${value.unread == null ? '' : ' (${value.unread})'}',
  ];

  test('reads IsRequired and the size validators, at any depth', () {
    final limits = read('''
	resp.Schema = schema.Schema{
		Blocks: map[string]schema.Block{
			names.AttrRule: schema.ListNestedBlock{
				Validators: []validator.List{
					listvalidator.IsRequired(),
					listvalidator.SizeAtMost(1),
				},
				NestedObject: schema.NestedBlockObject{
					Blocks: map[string]schema.Block{
						"filter": schema.SetNestedBlock{
							Validators: []validator.Set{setvalidator.SizeBetween(0, 1)},
						},
						"window": schema.SingleNestedBlock{
							Blocks: map[string]schema.Block{
								"day": schema.ListNestedBlock{
									Validators: []validator.List{listvalidator.SizeAtMost(7)},
								},
							},
						},
					},
				},
			},
			names.AttrScope: schema.SetNestedBlock{
				Validators: []validator.Set{setvalidator.SizeAtLeast(1)},
			},
			"both": schema.ListNestedBlock{
				Validators: []validator.List{
					listvalidator.All(listvalidator.IsRequired(), listvalidator.SizeAtMost(1)),
				},
			},
		},
	}''');
    expect(text(limits), [
      'rule required single',
      'rule.filter single',
      'rule.window.day',
      'scope',
      'both required single',
    ]);
  });

  test('runs the helpers, conditions and loops that build a schema', () {
    final limits = read(
      '''
	const maxOne = 1
	blocks := map[string]schema.Block{
		"plain": widgetBlock(false, maxOne),
	}
	maps.Copy(blocks, map[string]schema.Block{"copied": widgetBlock(true, 3)})
	sides := []string{"left", "right"}
	for _, name := range sides {
		blocks[name] = widgetBlock(true, maxOne)
	}
	resp.Schema = schema.Schema{Blocks: blocks}''',
      more: '''
func widgetBlock(required bool, limit int) schema.ListNestedBlock {
	validators := []validator.List{listvalidator.SizeAtMost(limit)}
	if required {
		validators = append(validators, listvalidator.IsRequired())
	}
	return schema.ListNestedBlock{Validators: validators}
}
''',
    );
    expect(text(limits), [
      'plain single',
      'copied required',
      'left required single',
      'right required single',
    ]);
  });

  test('a validator it cannot read is named and keeps the other limits', () {
    final limits = read('''
	resp.Schema = schema.Schema{
		Blocks: map[string]schema.Block{
			"own": schema.ListNestedBlock{
				Validators: []validator.List{
					listvalidator.IsRequired(),
					widgetSizeValidator{},
				},
			},
			"counted": schema.ListNestedBlock{
				Validators: []validator.List{listvalidator.SizeAtMost(quota())},
			},
			"elsewhere": other.Block(ctx),
		},
	}''');
    expect(text(limits), [
      startsWith('own required ('),
      startsWith('counted (listvalidator.SizeAtMost: '),
      startsWith('elsewhere ('),
    ]);
  });

  group('unreadBlockLimits', () {
    Map<String, dynamic> block(Map<String, dynamic> types) => {
      'block_types': types,
    };
    Map<String, dynamic> listOf([Map<String, dynamic> types = const {}]) => {
      'nesting_mode': 'list',
      'block': block(types),
    };

    test('names each block and resource the scan does not know', () {
      final unread = unreadBlockLimits(
        {
          'aws_widget': block({
            'known': listOf({'missed': listOf()}),
            'odd': listOf(),
            'timeouts': {'nesting_mode': 'single', 'block': block({})},
          }),
          'aws_gone': block({}),
        },
        {
          'aws_widget': {
            'known': (required: true, single: true, unread: null),
            'odd': (required: false, single: false, unread: 'a validator'),
          },
        },
        scanned: {'aws_widget'},
      );
      expect(unread, {
        'aws_gone': 'no annotation names the resource',
        'aws_widget known.missed': 'the scan has no such block',
        'aws_widget odd': 'a validator',
      });
    });

    test('leaves the blocks of an SDK resource to schema.json', () {
      final unread = unreadBlockLimits(
        {
          'aws_sdk': block({'rule': listOf()}),
        },
        const {},
        scanned: {'aws_sdk'},
      );
      expect(unread, isEmpty);
    });
  });
}
