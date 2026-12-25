import 'dart:convert';
import 'dart:io';

import 'fixture_digests.dart';
import 'validate_engine.dart' show kPluginCacheEnv;

const _exitUsage = 64;
const _exitExtract = 69;

List<String> resourceNamesFromFixture(Map<String, dynamic> fixture) {
  final providerSchemas =
      (fixture['provider_schemas'] as Map?)?.cast<String, dynamic>() ??
      const {};
  final names = <String>{};
  for (final body in providerSchemas.values) {
    final resources = ((body as Map?)?['resource_schemas'] as Map?)
        ?.cast<String, dynamic>();
    if (resources != null) names.addAll(resources.keys);
  }
  if (names.isEmpty) {
    throw StateError('no resource_schemas found in the fixture');
  }
  return names.toList()..sort();
}

List<String> dataSourceNamesFromFixture(Map<String, dynamic> fixture) {
  final providerSchemas =
      (fixture['provider_schemas'] as Map?)?.cast<String, dynamic>() ??
      const {};
  final names = <String>{};
  for (final body in providerSchemas.values) {
    final dataSources = ((body as Map?)?['data_source_schemas'] as Map?)
        ?.cast<String, dynamic>();
    if (dataSources != null) names.addAll(dataSources.keys);
  }
  return names.toList()..sort();
}

Map<String, dynamic> filterSchemaSubset(
  Map<String, dynamic> full, {
  required String providerSource,
  required List<String> resources,
  List<String> dataSources = const [],
}) {
  final providerKey = 'registry.terraform.io/$providerSource';
  final providerSchemas = (full['provider_schemas'] as Map?)
      ?.cast<String, dynamic>();
  final providerBody = (providerSchemas?[providerKey] as Map?)
      ?.cast<String, dynamic>();
  if (providerBody == null) {
    throw StateError(
      'provider key $providerKey not found in schema '
      '(available: ${providerSchemas?.keys.join(', ') ?? 'none'})',
    );
  }
  final allResources =
      (providerBody['resource_schemas'] as Map?)?.cast<String, dynamic>() ??
      const {};
  final missing = resources.where((r) => !allResources.containsKey(r)).toList();
  if (missing.isNotEmpty) {
    throw StateError(
      'requested resource(s) absent from $providerKey: '
      '${missing.join(', ')}',
    );
  }
  final allDataSources =
      (providerBody['data_source_schemas'] as Map?)?.cast<String, dynamic>() ??
      const {};
  final missingData = dataSources
      .where((d) => !allDataSources.containsKey(d))
      .toList();
  if (missingData.isNotEmpty) {
    throw StateError(
      'requested data source(s) absent from $providerKey: '
      '${missingData.join(', ')}',
    );
  }
  return {
    'format_version': full['format_version'],
    'provider_schemas': {
      providerKey: {
        'resource_schemas': {for (final r in resources) r: allResources[r]},
        if (dataSources.isNotEmpty)
          'data_source_schemas': {
            for (final d in dataSources) d: allDataSources[d],
          },
      },
    },
  };
}

bool coversFullCatalog(
  Map<String, dynamic> full, {
  required String providerSource,
  required List<String> resources,
  required List<String> dataSources,
}) {
  final providerBody =
      ((full['provider_schemas']
                  as Map?)?['registry.terraform.io/$providerSource']
              as Map?)
          ?.cast<String, dynamic>();
  if (providerBody == null) return false;
  Set<String> keys(String field) =>
      ((providerBody[field] as Map?)?.keys.cast<String>() ?? const <String>[])
          .toSet();
  final allResources = keys('resource_schemas');
  final allDataSources = keys('data_source_schemas');
  return allResources.isNotEmpty &&
      resources.toSet().containsAll(allResources) &&
      dataSources.toSet().containsAll(allDataSources);
}

String fixtureReadme({
  required String provider,
  required String? version,
  required String fixtureDir,
  required bool fullCatalog,
}) {
  final opening = fullCatalog
      ? '''
# Schema fixture — $provider

Full catalog at the current pin${version == null ? '' : ' (`$version`)'}: every resource and data source.
The keys of `schema.json` are the single source of truth for the set, and'''
      : '''
# Filtered schema fixture — $provider

Machine-extracted subset containing ONLY the curated resources. The keys of
`schema.json` are the single source of truth for the set, and''';
  return '''
$opening
`provider_version.txt` records the extraction version. Never hand-edit
either file. Re-extract the SAME set at the pinned version with:

```bash
dart tool/extract_schema_subset.dart \\
  --provider=$provider \\
  --version="\$(cat $fixtureDir/provider_version.txt)" \\
  --resources-from=$fixtureDir/schema.json \\
  --out=$fixtureDir
```

To ADD a resource, append it via union:
`--resources-from=$fixtureDir/schema.json --resources=<new_type>`.
To ADD a data source: `--data-sources=<type>` (combined with
`--resources-from` so the current resource set is kept).
To REMOVE one, pass an explicit `--resources=` / `--data-sources=` list
without it.

To extract the FULL catalog at this pin (filled-at-pin providers):
`--all-resources --all-data-sources` (optionally with `--schema-json=`
to reuse a dump).
''';
}

Future<void> main(List<String> args) async {
  String? provider;
  String? version;
  String? out;
  String? schemaJsonPath;
  String? resourcesFrom;
  var resources = const <String>[];
  var dataSources = const <String>[];
  var allResources = false;
  var allDataSources = false;
  var fullDump = false;
  for (final a in args) {
    if (a.startsWith('--provider=')) {
      provider = a.substring('--provider='.length);
    } else if (a.startsWith('--version=')) {
      version = a.substring('--version='.length);
    } else if (a.startsWith('--resources=')) {
      resources = a.substring('--resources='.length).split(',');
    } else if (a.startsWith('--data-sources=')) {
      dataSources = a
          .substring('--data-sources='.length)
          .split(',')
          .where((s) => s.isNotEmpty)
          .toList();
    } else if (a.startsWith('--resources-from=')) {
      resourcesFrom = a.substring('--resources-from='.length);
    } else if (a.startsWith('--out=')) {
      out = a.substring('--out='.length);
    } else if (a.startsWith('--schema-json=')) {
      schemaJsonPath = a.substring('--schema-json='.length);
    } else if (a == '--all-resources') {
      allResources = true;
    } else if (a == '--all-data-sources') {
      allDataSources = true;
    } else if (a == '--full-dump') {
      fullDump = true;
    } else {
      stderr.writeln('unknown argument: $a');
      exit(_exitUsage);
    }
  }
  if (resourcesFrom != null) {
    final fixture =
        jsonDecode(File(resourcesFrom).readAsStringSync())
            as Map<String, dynamic>;
    resources = {...resourceNamesFromFixture(fixture), ...resources}.toList()
      ..sort();
    dataSources = {
      ...dataSourceNamesFromFixture(fixture),
      ...dataSources,
    }.toList()..sort();
  }
  if (provider == null ||
      out == null ||
      (!fullDump && !allResources && resources.isEmpty)) {
    stderr.writeln(
      'Usage: dart tool/extract_schema_subset.dart --provider=NS/NAME '
      '--version=X.Y.Z (--resources=a,b | --resources-from=FIXTURE.json '
      '| --all-resources) [--data-sources=a,b | --all-data-sources] '
      '| --full-dump '
      '--out=DIR [--schema-json=FILE]',
    );
    exit(_exitUsage);
  }
  if (schemaJsonPath == null && version == null) {
    stderr.writeln('--version is required unless --schema-json is given.');
    exit(_exitUsage);
  }

  String rawSchema;
  if (schemaJsonPath != null) {
    rawSchema = File(schemaJsonPath).readAsStringSync();
  } else {
    final tmp = Directory.systemTemp.createTempSync('extract_schema_');
    // dart:io exit() skips finally blocks, so exit runs after temp-dir cleanup.
    String? failure;
    var raw = '';
    try {
      final name = provider.split('/').last;
      File('${tmp.path}/main.tf').writeAsStringSync('''
terraform {
  required_providers {
    $name = {
      source  = "$provider"
      version = "= $version"
    }
  }
}
''');
      // Terraform emits UTF-8; systemEncoding is not UTF-8 on Windows.
      final init = Process.runSync(
        'terraform',
        ['init', '-no-color'],
        workingDirectory: tmp.path,
        environment: kPluginCacheEnv,
        stdoutEncoding: utf8,
        stderrEncoding: utf8,
      );
      if (init.exitCode != 0) {
        failure = 'terraform init failed:\n${init.stderr}';
      } else {
        final dump = Process.runSync(
          'terraform',
          ['providers', 'schema', '-json'],
          workingDirectory: tmp.path,
          stdoutEncoding: utf8,
          stderrEncoding: utf8,
        );
        if (dump.exitCode != 0) {
          failure = 'terraform providers schema failed:\n${dump.stderr}';
        } else {
          raw = dump.stdout as String;
        }
      }
    } finally {
      tmp.deleteSync(recursive: true);
    }
    if (failure != null) {
      stderr.writeln(failure);
      exit(_exitExtract);
    }
    rawSchema = raw;
  }

  void write(String schemaJson) {
    Directory(out!).createSync(recursive: true);
    File('$out/schema.json').writeAsStringSync(schemaJson);
    if (version != null) {
      File('$out/provider_version.txt').writeAsStringSync('$version\n');
    }
    recordFixture(
      out,
      FixturePart.schema,
      written: {'schema.json', if (version != null) 'provider_version.txt'},
    );
  }

  if (fullDump) {
    write(rawSchema);
    print('extract_schema_subset: wrote the full $provider schema to $out');
    return;
  }

  final decoded = jsonDecode(rawSchema) as Map<String, dynamic>;
  if (allResources) {
    resources = resourceNamesFromFixture(decoded);
  }
  if (allDataSources) {
    dataSources = dataSourceNamesFromFixture(decoded);
  }
  if (resources.isEmpty) {
    stderr.writeln(
      'extract_schema_subset: no resources selected '
      '(pass --resources, --resources-from, or --all-resources).',
    );
    exit(_exitUsage);
  }

  final Map<String, dynamic> subset;
  try {
    subset = filterSchemaSubset(
      decoded,
      providerSource: provider,
      resources: resources,
      dataSources: dataSources,
    );
  } on StateError catch (e) {
    stderr.writeln('extract_schema_subset: ${e.message}');
    exit(_exitExtract);
  }

  write('${jsonEncode(subset)}\n');
  File('$out/README.md').writeAsStringSync(
    fixtureReadme(
      provider: provider,
      version: version,
      fixtureDir: out.replaceAll(r'\', '/'),
      fullCatalog: coversFullCatalog(
        decoded,
        providerSource: provider,
        resources: resources,
        dataSources: dataSources,
      ),
    ),
  );
  print(
    'extract_schema_subset: wrote ${resources.length} resource(s)'
    '${dataSources.isEmpty ? '' : ' + ${dataSources.length} data source(s)'} '
    'to $out',
  );
}
