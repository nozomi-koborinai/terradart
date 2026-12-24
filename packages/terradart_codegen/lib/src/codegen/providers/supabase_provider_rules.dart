import '../../ir/resource_def.dart';
import 'provider_rules.dart';

final class SupabaseProviderRules extends ProviderRules {
  const SupabaseProviderRules();

  @override
  String get providerId => 'supabase/supabase';

  @override
  String get terraformTypePrefix => 'supabase_';

  @override
  bool get typedNestedDefaults => true;

  @override
  bool get derivedEnumDefaults => true;

  @override
  bool get exactlyOneDefaults => true;

  @override
  Map<String, String> get outputDirAliases => const {
    'apikey': 'project',
    'settings': 'project',
    'edge': 'functions',
    'third': 'auth',
  };

  @override
  List<String> universalGetters(ResourceDef def) {
    final attrs = def.root.attributes.map((a) => a.name).toSet();
    if (attrs.contains('id')) {
      return ["TfRef<String> get id => TfRef.attribute<String>(this, 'id');"];
    }
    return const [];
  }
}
