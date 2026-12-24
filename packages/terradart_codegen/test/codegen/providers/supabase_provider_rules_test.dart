import 'package:terradart_codegen/src/codegen/providers/provider_registry.dart';
import 'package:terradart_codegen/src/codegen/providers/supabase_provider_rules.dart';
import 'package:terradart_codegen/src/codegen/wrap_init/output_dir_resolver.dart';
import 'package:terradart_codegen/src/codegen/wrapper_overrides/wrapper_override.dart';
import 'package:terradart_codegen/src/ir/attribute.dart';
import 'package:terradart_codegen/src/ir/constraints.dart';
import 'package:terradart_codegen/src/ir/nested_block.dart';
import 'package:terradart_codegen/src/ir/resource_def.dart';
import 'package:terradart_codegen/src/ir/type_def.dart';
import 'package:test/test.dart';

void main() {
  ResourceDef resourceWith(List<String> computed) => ResourceDef(
    terraformType: 'supabase_project',
    root: BlockDef(
      attributes: [
        for (final name in computed)
          Attribute(
            name: name,
            type: const StringType(),
            constraints: const Constraints(computed: true),
          ),
      ],
    ),
  );

  group('SupabaseProviderRules', () {
    const rules = SupabaseProviderRules();

    test('is registered under its provider id', () {
      expect(
        providerRulesById['supabase/supabase'],
        isA<SupabaseProviderRules>(),
      );
    });

    test('scaffolds typed nested blocks, provider enums and sealed groups', () {
      expect(rules.typedNestedDefaults, isTrue);
      expect(rules.derivedEnumDefaults, isTrue);
      expect(rules.exactlyOneDefaults, isTrue);
    });

    test('universalGetters exposes only id, and only when present', () {
      expect(rules.universalGetters(resourceWith(['id', 'name'])), [
        "TfRef<String> get id => TfRef.attribute<String>(this, 'id');",
      ]);
      expect(rules.universalGetters(resourceWith(['name'])), isEmpty);
    });

    test('folds the seven 1.13.0 resources into four barrels', () {
      final resolver = OutputDirResolver(
        aliases: rules.outputDirAliases,
        typePrefix: rules.terraformTypePrefix,
      );
      const barrels = {
        'supabase_apikey': 'project',
        'supabase_branch': 'branch',
        'supabase_edge_function': 'functions',
        'supabase_edge_function_secrets': 'functions',
        'supabase_project': 'project',
        'supabase_settings': 'project',
        'supabase_third_party_auth': 'auth',
      };
      expect({
        for (final type in barrels.keys)
          type: resolver.resolve(
            terraformType: type,
            kind: WrapperOverrideKind.resource,
          ),
      }, barrels);
    });
  });
}
