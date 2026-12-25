import 'dart:convert';

import 'package:terradart_codegen/src/codegen/dropped_inputs.dart';
import 'package:terradart_codegen/src/codegen/override_linter.dart';
import 'package:terradart_codegen/src/codegen/wrapper_overrides/wrapper_override.dart';
import 'package:terradart_codegen/src/codegen/wrapper_overrides/yaml_loader.dart';
import 'package:terradart_codegen/src/ir/provider_schema_ir.dart';
import 'package:terradart_codegen/src/parser/schema_parser.dart';
import 'package:test/test.dart';

const _optional = {'type': 'string', 'optional': true};
const _computed = {'type': 'string', 'computed': true};
const _optionalComputed = {
  'type': 'string',
  'optional': true,
  'computed': true,
};

Map<String, Object?> _block(
  Map<String, Object?> attributes, [
  Map<String, Object?> blocks = const {},
]) => {
  'attributes': attributes,
  'block_types': {
    for (final MapEntry(:key, :value) in blocks.entries)
      key: {'nesting_mode': 'list', 'block': value},
  },
};

ProviderSchemaIR _ir({
  Map<String, Object?> resources = const {},
  Map<String, Object?> dataSources = const {},
}) => const SchemaJsonParser().parseString(
  jsonEncode({
    'format_version': '1.0',
    'provider_schemas': {
      'registry.terraform.io/example/x': {
        'resource_schemas': {
          for (final MapEntry(:key, :value) in resources.entries)
            key: {'version': 0, 'block': value},
        },
        'data_source_schemas': {
          for (final MapEntry(:key, :value) in dataSources.entries)
            key: {'version': 0, 'block': value},
        },
      },
    },
  }),
);

List<String> _dropped(Map<String, Object?> block, WrapperOverride override) =>
    droppedInputs(
      _ir(resources: {'x_thing': block}).resources['x_thing']!,
      override,
    );

void main() {
  group('droppedInputs', () {
    test('an attribute or a block absent from paramOrder is dropped', () {
      final block = _block(
        {'name': _optional, 'mode': _optional},
        {
          'rule': _block({'port': _optional}),
        },
      );
      expect(
        _dropped(
          block,
          const WrapperOverride(outputDir: 'x', paramOrder: ['name']),
        ),
        ['mode', 'rule'],
      );
      expect(
        _dropped(
          block,
          const WrapperOverride(
            outputDir: 'x',
            paramOrder: ['rule', 'name', 'mode'],
          ),
        ),
        isEmpty,
      );
    });

    test('without a paramOrder every settable input is a parameter', () {
      expect(
        _dropped(
          _block({'name': _optional}),
          const WrapperOverride(outputDir: 'x'),
        ),
        isEmpty,
      );
    });

    test('a parameter argMapOrder leaves out never reaches Terraform', () {
      expect(
        _dropped(
          _block({'name': _optional, 'mode': _optional}),
          const WrapperOverride(
            outputDir: 'x',
            paramOrder: ['name', 'mode'],
            argMapOrder: ['name'],
          ),
        ),
        ['mode'],
      );
    });

    test('tags_all, timeouts, the synthetic id and outputs are no inputs', () {
      expect(
        _dropped(
          _block(
            {
              'name': _optional,
              'id': _optionalComputed,
              'tags_all': _optionalComputed,
              'etag': _computed,
            },
            {
              'timeouts': _block({'create': _optional}),
            },
          ),
          const WrapperOverride(outputDir: 'x', paramOrder: ['name']),
        ),
        isEmpty,
      );
    });

    test('a block whose every leaf is computed is an output, an empty one is '
        'a marker', () {
      expect(
        _dropped(
          _block({}, {
            'status': _block(
              {'state': _computed},
              {
                'detail': _block({'code': _computed}),
              },
            ),
            'mixed': _block(
              {'state': _computed},
              {
                'detail': _block({'code': _optional}),
              },
            ),
            'marker': _block({}),
          }),
          const WrapperOverride(outputDir: 'x', paramOrder: []),
        ),
        ['mixed', 'marker'],
      );
    });

    test('a custom slot reaches the key it writes, not its own name', () {
      const override = WrapperOverride(
        outputDir: 'x',
        paramOrder: ['policy'],
        customSlots: {
          'policy': CustomSlot(
            paramDeclaration: 'Policy? policy',
            argMapEntry:
                "if (policy != null) 'maintenance_policy': "
                'TfArg.literal([policy.toArgMap()]),',
          ),
        },
      );
      expect(
        _dropped(
          _block({'maintenance_policy': _optional, 'policy': _optional}),
          override,
        ),
        ['policy'],
      );
    });

    const variants = '''
sealed class Payload {
  const Payload();
  String get blockKey;
  Map<String, Object?> get argMap;
}

final class Plain extends Payload {
  const Plain(this.data);
  final TfArg<String> data;
  @override
  String get blockKey => 'data';
  @override
  Map<String, Object?> get argMap => encode();
  Map<String, Object?> encode() => {'data': data.toTfJson()};
}

final class WriteOnly extends Payload {
  const WriteOnly({required this.data, required this.version});
  final TfArg<String> data;
  final TfArg<int> version;
  @override
  String get blockKey => 'data_wo';
  @override
  Map<String, Object?> get argMap => encode();
  Map<String, Object?> encode() => {
    'data_wo': data.toTfJson(),
    'data_wo_version': version.toTfJson(),
  };
}
''';

    test('a spread sealed slot reaches every key its variants write', () {
      expect(
        _dropped(
          _block({
            'data': _optional,
            'data_wo': _optional,
            'data_wo_version': _optional,
            'other': _optional,
          }),
          const WrapperOverride(
            outputDir: 'x',
            prelude: variants,
            paramOrder: ['payload'],
            customSlots: {
              'payload': CustomSlot(
                paramDeclaration: 'required Payload payload',
                argMapEntry: '...payload.argMap,',
              ),
            },
          ),
        ),
        ['other'],
      );
    });

    test(
      'a blockKey slot reaches its variants, not the fields inside them',
      () {
        expect(
          _dropped(
            _block({
              'data': _optional,
              'data_wo': _optional,
              'data_wo_version': _optional,
            }),
            const WrapperOverride(
              outputDir: 'x',
              prelude: variants,
              paramOrder: ['payload'],
              customSlots: {
                'payload': CustomSlot(
                  paramDeclaration: 'required Payload payload',
                  argMapEntry:
                      'payload.blockKey: TfArg.literal([payload.encode()]),',
                ),
              },
            ),
          ),
          ['data_wo_version'],
        );
      },
    );
  });

  test('laneDroppedInputs keys a data source beside its resource apart', () {
    const loaded = LoadedOverrides(
      resources: {
        'x_thing': WrapperOverride(outputDir: 'x', paramOrder: ['name']),
        'x_gone': WrapperOverride(outputDir: 'x', paramOrder: ['name']),
      },
      dataSources: {
        'x_thing': WrapperOverride(
          kind: WrapperOverrideKind.dataSource,
          outputDir: 'x',
          paramOrder: [],
        ),
        'x_lookup': WrapperOverride(
          kind: WrapperOverrideKind.dataSource,
          outputDir: 'x',
          paramOrder: [],
        ),
      },
    );
    final block = _block({'name': _optional});
    expect(
      laneDroppedInputs(
        loaded,
        _ir(
          resources: {
            'x_thing': _block({'name': _optional, 'mode': _optional}),
          },
          dataSources: {'x_thing': block, 'x_lookup': block},
        ),
      ),
      {
        'x_thing': ['mode'],
        'data.x_thing': ['name'],
        'x_lookup': ['name'],
      },
    );
  });

  group('lintDroppedInputs', () {
    List<(String, String)> lint(
      Map<String, List<String>> dropped,
      DroppedInputDebt debt,
    ) => [
      for (final LintViolation(:tfType, :rule) in lintDroppedInputs(
        dropped,
        laneKeys: {'x_thing', 'data.x_thing'},
        debt: debt,
      ))
        (tfType, rule),
    ];

    test('names the type and the input of a drop without a ledger line', () {
      final violation = lintDroppedInputs(
        {
          'x_thing': ['mode'],
        },
        laneKeys: {'x_thing'},
        debt: {},
      ).single;
      expect(violation.tfType, 'x_thing');
      expect(violation.rule, 'input-not-in-constructor');
      expect(violation.detail, contains('the provider schema takes "mode"'));
      expect(violation.detail, contains('`x_thing.mode: <reason>`'));
    });

    test('a ledger line covers its own input only', () {
      expect(
        lint(
          {
            'x_thing': ['mode', 'size'],
            'data.x_thing': ['mode'],
          },
          {'x_thing.mode': 'r'},
        ),
        [
          ('x_thing', 'input-not-in-constructor'),
          ('data.x_thing', 'input-not-in-constructor'),
        ],
      );
    });

    test('a line that names no dropped input is stale', () {
      expect(
        lint({}, {
          'x_thing.mode': 'r',
          'data.x_thing.mode': 'r',
          'x_thing': 'no input',
          'y_other.mode': 'another lane',
        }),
        [
          ('x_thing', 'dropped-input-debt-stale'),
          ('data.x_thing', 'dropped-input-debt-stale'),
          ('x_thing', 'dropped-input-debt-stale'),
        ],
      );
    });
  });
}
