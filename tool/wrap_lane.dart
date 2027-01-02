/// The `tool/providers.yaml` model and its parser, apart from the gates in
/// `wrap_lanes.dart`: importing that file compiles `terradart_codegen` and
/// `package:analyzer` into each tool that only reads the lanes.
library;

import 'package:yaml/yaml.dart';

const providersPath = 'tool/providers.yaml';

typedef MmSync = ({String providerRepo, String servicesDir});

enum ReferenceMode { check, typed }

class WrapLane {
  const WrapLane({
    required this.name,
    required this.source,
    required this.schemaDir,
    required this.outputPackage,
    required this.overridesRoot,
    required this.barrelsManifest,
    required this.resourceProvider,
    required this.migrateManifest,
    this.providerEnums = false,
    this.mmHints = false,
    this.mmGroups = false,
    this.discovery = false,
    this.mmSync,
    this.hintsRepo,
    this.schemaRefresh,
    this.references,
    this.referenceLane,
    this.requiredApis,
    this.typePrefix,
    this.siteTitle,
    this.providerGuide,
  });

  final String name;
  final String source;
  final String schemaDir;
  final String outputPackage;
  final String overridesRoot;
  final String barrelsManifest;
  final String? resourceProvider;
  final String migrateManifest;
  final bool providerEnums;
  final bool mmHints;
  final bool mmGroups;
  final bool discovery;
  final MmSync? mmSync;
  final String? hintsRepo;

  /// `bump.refresh`: how the weekly bump writes `schema.json`. Null on a lane
  /// whose curated set is its own `schema.json` (google-beta).
  final String? schemaRefresh;
  final ReferenceMode? references;
  final WrapLane? referenceLane;
  final String? requiredApis;
  final String? typePrefix;
  final String? siteTitle;
  final String? providerGuide;

  WrapLane _withReferenceLane(WrapLane lane) => WrapLane(
    name: name,
    source: source,
    schemaDir: schemaDir,
    outputPackage: outputPackage,
    overridesRoot: overridesRoot,
    barrelsManifest: barrelsManifest,
    resourceProvider: resourceProvider,
    migrateManifest: migrateManifest,
    providerEnums: providerEnums,
    mmHints: mmHints,
    mmGroups: mmGroups,
    discovery: discovery,
    mmSync: mmSync,
    hintsRepo: hintsRepo,
    schemaRefresh: schemaRefresh,
    references: references,
    referenceLane: lane,
    requiredApis: requiredApis,
    typePrefix: typePrefix,
    siteTitle: siteTitle,
    providerGuide: providerGuide,
  );

  Map<String, String> get requiredPaths => {
    'schemaDir': schemaDir,
    'outputPackage': outputPackage,
    'overridesRoot': overridesRoot,
    'barrelsManifest': barrelsManifest,
  };
}

List<WrapLane> parseWrapLanes(String yamlText) {
  final doc = loadYaml(yamlText);
  final providers = doc is YamlMap ? doc['providers'] : null;
  if (providers is! YamlMap || providers.isEmpty) {
    throw const FormatException('$providersPath has no providers: entries');
  }
  final lanes = {
    for (final MapEntry(:key, :value) in providers.entries)
      '$key': _parseLane('$key', value),
  };
  return [
    for (final MapEntry(key: name, value: lane) in lanes.entries)
      switch ((providers[name] as YamlMap)['referencesFrom']) {
        null => lane,
        final String from when lanes[from] != null && lane.references != null =>
          lane._withReferenceLane(lanes[from]!),
        final from => throw FormatException(
          'lane $name: referencesFrom must name another lane and needs '
          'references: ($from)',
        ),
      },
  ];
}

WrapLane _parseLane(String name, Object? entry) {
  if (entry is! YamlMap) {
    throw FormatException('lane $name: entry is not a map');
  }
  String field(String key) {
    final value = entry[key];
    if (value is String && value.isNotEmpty) return value;
    throw FormatException('lane $name: missing $key');
  }

  final resourceProvider = entry['resourceProvider'];
  if (resourceProvider != null && resourceProvider is! String) {
    throw FormatException('lane $name: resourceProvider must be a string');
  }
  final providerEnums = entry['providerEnums'] ?? false;
  if (providerEnums is! bool) {
    throw FormatException('lane $name: providerEnums must be a bool');
  }
  final mmHints = entry['mmHints'] ?? false;
  if (mmHints is! bool) {
    throw FormatException('lane $name: mmHints must be a bool');
  }
  final mmGroups = entry['mmGroups'] ?? false;
  if (mmGroups is! bool) {
    throw FormatException('lane $name: mmGroups must be a bool');
  }
  if ([mmHints, mmGroups, providerEnums].where((f) => f).length > 1) {
    throw FormatException(
      'lane $name: mmHints, mmGroups and providerEnums are exclusive hint '
      'sources',
    );
  }
  final discovery = entry['discovery'] ?? false;
  if (discovery is! bool || (discovery && !mmHints && !mmGroups)) {
    throw FormatException(
      'lane $name: discovery must be a bool and needs mmHints or mmGroups',
    );
  }
  MmSync? mmSync;
  switch (entry['mmSync']) {
    case null:
      break;
    case {
      'providerRepo': final String providerRepo,
      'servicesDir': final String servicesDir,
    }:
      mmSync = (providerRepo: providerRepo, servicesDir: servicesDir);
    default:
      throw FormatException(
        'lane $name: mmSync needs providerRepo and servicesDir strings',
      );
  }
  final references = switch (entry['references']) {
    null => null,
    final String mode when ReferenceMode.values.any((m) => m.name == mode) =>
      ReferenceMode.values.byName(mode),
    _ => throw FormatException('lane $name: references must be check or typed'),
  };
  final bump = entry['bump'];
  final hintsRepo = bump is YamlMap ? bump['repo'] : null;
  final schemaRefresh = bump is YamlMap ? bump['refresh'] : null;
  String? optionalString(String key) {
    final value = entry[key];
    if (value == null) return null;
    if (value is String && value.isNotEmpty) return value;
    throw FormatException('lane $name: $key must be a non-empty string');
  }

  return WrapLane(
    name: name,
    source: field('source'),
    schemaDir: field('schemaDir'),
    outputPackage: field('outputPackage'),
    overridesRoot: field('overridesRoot'),
    barrelsManifest: field('barrelsManifest'),
    resourceProvider: resourceProvider as String?,
    migrateManifest: field('migrateManifest'),
    providerEnums: providerEnums,
    mmHints: mmHints,
    mmGroups: mmGroups,
    discovery: discovery,
    mmSync: mmSync,
    hintsRepo: hintsRepo is String ? hintsRepo : null,
    schemaRefresh: schemaRefresh is String ? schemaRefresh : null,
    references: references,
    requiredApis: optionalString('requiredApis'),
    typePrefix: optionalString('typePrefix'),
    siteTitle: optionalString('siteTitle'),
    providerGuide: optionalString('providerGuide'),
  );
}
