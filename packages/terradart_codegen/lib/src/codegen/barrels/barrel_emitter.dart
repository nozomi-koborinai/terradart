import '../catalog_metadata_emitter.dart';
import '../directive_ordering.dart';
import '../generated_file_header.dart';
import 'barrel_manifest.dart';

const String coreExport =
    "export 'package:terradart_core/terradart_core.dart';";

const String dataBarrel = 'data';

const String barrelFileHeader = generatedFileHeader;

Map<String, String> buildBarrelFiles({
  required List<CatalogEntryData> entries,
  required BarrelManifest manifest,
}) {
  final byBarrel = <String, Map<String, Set<String>>>{};
  void export(String barrel, CatalogEntryData entry) {
    final files = byBarrel.putIfAbsent(barrel, () => {});
    final names = files.putIfAbsent(
      'src/${entry.barrel}/${entry.tfType}.dart',
      () => <String>{},
    );
    names.add(entry.className);
    names.addAll(entry.nestedTypes);
  }

  for (final entry in entries) {
    export(entry.barrel, entry);
  }

  final missing =
      byBarrel.keys.where((b) => !manifest.barrels.containsKey(b)).toList()
        ..sort();
  if (missing.isNotEmpty) {
    throw StateError(
      'barrels.yaml is missing catalog barrel(s): ${missing.join(', ')}. '
      'Add each with a `doc:` (see lib/src/codegen/barrels/barrels.yaml).',
    );
  }
  final stale =
      manifest.barrels.keys.where((b) => !byBarrel.containsKey(b)).toList()
        ..sort();
  if (stale.isNotEmpty) {
    throw StateError(
      'barrels.yaml has stale barrel(s) with no catalog entries: '
      '${stale.join(', ')}. Remove the entries.',
    );
  }

  final serviceBarrels = dataSourceServiceBarrels(
    entries: entries,
    manifest: manifest,
  );
  for (final entry in entries) {
    final barrel = serviceBarrels[entry.tfType];
    if (entry.kind == 'dataSource' && barrel != null) export(barrel, entry);
  }

  final out = <String, String>{};
  for (final barrel in byBarrel.keys.toList()..sort()) {
    final spec = manifest.barrels[barrel]!;
    out[spec.fileStemFor(barrel)] = _emitBarrel(
      barrel: barrel,
      spec: spec,
      files: byBarrel[barrel]!,
    );
  }
  out[manifest.umbrellaFile] = _emitUmbrella(
    manifest: manifest,
    barrelFileStems: [
      for (final barrel in byBarrel.keys)
        manifest.barrels[barrel]!.fileStemFor(barrel),
    ],
  );
  return out;
}

String _emitBarrel({
  required String barrel,
  required BarrelSpec spec,
  required Map<String, Set<String>> files,
}) {
  final exports = orderDirectives([
    coreExport,
    for (final path in files.keys)
      "export '$path' show ${(files[path]!.toList()..sort()).join(', ')};",
    ...spec.extraExports,
  ]);
  final buf = StringBuffer()
    ..writeln(spec.doc)
    ..writeln('library;')
    ..writeln();
  for (final line in exports) {
    buf.writeln(line);
  }
  return buf.toString();
}

String _emitUmbrella({
  required BarrelManifest manifest,
  required List<String> barrelFileStems,
}) {
  final byTarget = <String, String>{
    for (final stem in barrelFileStems) '$stem.dart': "export '$stem.dart';",
  };
  for (final extra in manifest.umbrellaExtraExports) {
    final target = RegExp(r"'([^']+)'").firstMatch(extra)?.group(1) ?? extra;
    byTarget[target] = extra;
  }
  final exports = orderDirectives(byTarget.values);
  final buf = StringBuffer()
    ..writeln(manifest.umbrellaDoc)
    ..writeln('library;')
    ..writeln();
  for (final line in exports) {
    buf.writeln(line);
  }
  return buf.toString();
}

Map<String, String> dataSourceServiceBarrels({
  required List<CatalogEntryData> entries,
  required BarrelManifest manifest,
}) {
  final catalogBarrels = {for (final e in entries) e.barrel};
  final resourceBarrels = {
    for (final e in entries)
      if (e.kind == 'resource') e.tfType: e.barrel,
  };
  final dataSources = {
    for (final e in entries)
      if (e.kind == 'dataSource') e.tfType,
  };
  final authored = manifest.dataSourceBarrels;
  final problems = <String>[];
  for (final MapEntry(key: type, value: barrel) in authored.entries) {
    if (!dataSources.contains(type)) {
      problems.add('$type is not a data source of this catalog');
    } else if (barrel != dataBarrel && !catalogBarrels.contains(barrel)) {
      problems.add('$type: "$barrel" is not a catalog barrel');
    } else if (barrel ==
        (dataSourceBarrelFor(type, resourceBarrels) ?? dataBarrel)) {
      problems.add('$type: "$barrel" is the derived barrel; remove the entry');
    }
  }
  if (problems.isNotEmpty) {
    throw StateError('barrels.yaml dataSourceBarrels: ${problems.join('; ')}.');
  }
  return {
    for (final type in dataSources)
      if ((authored[type] ?? dataSourceBarrelFor(type, resourceBarrels))
          case final barrel? when barrel != dataBarrel)
        type: barrel,
  };
}

String? dataSourceBarrelFor(String type, Map<String, String> resourceBarrels) {
  final exact = resourceBarrels[type];
  if (exact != null) return exact;
  final dot = type.indexOf('_');
  if (dot < 0) return null;
  final prefix = type.substring(0, dot + 1);
  final rest = type.substring(dot + 1);
  String? byName;
  for (final barrel in resourceBarrels.values.toSet()) {
    if ((rest == barrel || rest.startsWith('${barrel}_')) &&
        (byName == null || barrel.length > byName.length)) {
      byName = barrel;
    }
  }
  if (byName != null) return byName;
  final segments = rest.split('_');
  for (var n = segments.length; n >= 2; n--) {
    final stem = '$prefix${segments.take(n).join('_')}';
    final barrels = {
      for (final MapEntry(:key, :value) in resourceBarrels.entries)
        if (key == stem || key.startsWith('${stem}_')) value,
    };
    if (barrels.isNotEmpty) return barrels.length == 1 ? barrels.single : null;
  }
  return null;
}
