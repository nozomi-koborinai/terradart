import '../migrate_manifest.dart';
import 'module_wrapper.dart';

final class ModuleTarget {
  const ModuleTarget({
    required this.address,
    required this.dartName,
    this.local,
  });

  final String address;
  final String dartName;
  final LocalModule? local;

  ModuleOutput? getter(String attribute) => local?.output(attribute);
}

final class EmitTarget {
  EmitTarget({
    required this.address,
    required this.dartName,
    required this.entry,
    required this.manifest,
    required this.isData,
  });

  final String address;
  final String dartName;
  final MigrateEntry entry;
  final MigrateManifest manifest;
  final bool isData;

  MigrateGetter? getter(String attribute) {
    for (final g in entry.getters) {
      if (g.tfName == attribute) return g;
    }
    return null;
  }
}

final class EmitContext {
  EmitContext({required this.manifests});

  final List<MigrateManifest> manifests;
  final Map<String, EmitTarget> targets = {};
  final Map<String, ModuleTarget> moduleTargets = {};
  final Set<String> declaredVariables = {};
  final Map<String, ({String dartName, String dartType})> variableHandles = {};
  final Set<String> externalVariables = {};
  final Set<String> referenced = {};
  final Map<String, Set<String>> imports = {};
  final List<String> warnings = [];

  void resetPass() {
    referenced.clear();
    externalVariables.clear();
    imports.clear();
    warnings.clear();
  }

  void import(String package, String barrel) {
    imports.putIfAbsent(package, () => <String>{}).add(barrel);
  }

  EmitTarget? use(String address) {
    final t = targets[address];
    if (t != null) referenced.add(address);
    return t;
  }

  void useVariable(String name) {
    if (!declaredVariables.contains(name)) externalVariables.add(name);
  }

  ({MigrateManifest manifest, MigrateEntry entry})? lookup(
    String tfType,
    CatalogKind kind,
  ) {
    for (final m in manifests) {
      final e = m.entryFor(tfType, kind);
      if (e != null) return (manifest: m, entry: e);
    }
    return null;
  }
}
