import 'dart:io';

import 'package:path/path.dart' as p;

import 'extract_provider_hints.dart';
import 'http_retry.dart';
import 'provider_hints_aws.dart';
import 'provider_hints_azurerm.dart';

typedef GoModule = ({String path, String version});

Directory _providerDir(Directory root) =>
    Directory(p.join(root.path, 'internal', 'provider'));

bool isFlatFrameworkProviderSource(Directory root) =>
    !Directory(p.join(root.path, 'internal', 'services')).existsSync() &&
    _providerDir(root).existsSync() &&
    resourceSources(_providerDir(root)).isNotEmpty;

/// Scans again after each download, so only the modules that a resource schema
/// refers to are fetched.
Future<AwsHintsScan> scanFlatFrameworkProvider(
  Directory root, {
  required String provider,
  required Iterable<String> resourceTypes,
  required String modulesDir,
  Future<void> Function(GoModule module, String modulesDir) download =
      downloadGoModule,
}) async {
  final goMod = File(p.join(root.path, 'go.mod')).readAsStringSync();
  final tried = <GoModule>{};
  while (true) {
    final missing = <GoModule>{};
    final scan = _scan(
      root,
      goMod,
      provider: provider,
      external: (importPath) {
        final module = goModuleOf(goMod, importPath);
        if (module == null) return null;
        final dir = p.join(modulesDir, '${module.path}@${module.version}');
        if (!Directory(dir).existsSync()) missing.add(module);
        return Directory(
          p.join(dir, p.posix.relative(importPath, from: module.path)),
        );
      },
    );
    final pending = missing.where(tried.add).toList();
    if (pending.isEmpty) {
      final unnamed = [
        for (final type in resourceTypes)
          if (!scan.byType.containsKey(type)) type,
      ];
      if (unnamed.isEmpty) return scan;
      throw FormatException(
        'no internal/provider/*_resource.go names ${unnamed.join(', ')}',
      );
    }
    for (final module in pending) {
      await download(module, modulesDir);
    }
  }
}

AwsHintsScan _scan(
  Directory root,
  String goMod, {
  required String provider,
  required Directory? Function(String importPath) external,
}) {
  final module = RegExp(
    r'^module\s+(\S+)',
    multiLine: true,
  ).firstMatch(goMod)!.group(1)!;
  final sets = FrameworkValueSets(root, module, external: external);
  final namedStructs = _namedResourceStructs(root);
  final result = AwsHintsScan({});
  for (final source in resourceSources(_providerDir(root))) {
    final src = source.schema.readAsStringSync();
    final type =
        resourceTypeName(src, provider: provider) ??
        _setTypeName(src, provider: provider, namedStructs: namedStructs);
    if (type == null) continue;
    final sourcePath = p.relative(source.schema.path, from: root.path);
    final imports = parseGoImports(src);
    final FrameworkSchemaScan scan;
    try {
      scan = scanFrameworkSchema(
        src,
        readValueSet: (toks, i) => sets.read(
          toks,
          i,
          imports: imports,
          packagePath: '$module/internal/provider',
        ),
      );
    } on FormatException catch (e) {
      throw FormatException('$sourcePath: ${e.message}');
    }
    result.byType[type] = (
      sourcePath: sourcePath,
      hints: scan.hints,
      groups: scan.groups,
      atMostOne: scan.atMostOne,
    );
    result
      ..groupValidators += scan.groups.length + scan.atMostOne.length
      ..unresolvedGroups += scan.unresolved
      ..unresolvedSites.addAll(scan.unresolvedSites.map((s) => '$type $s'))
      ..unsealed.addAll(scan.unsealed.map((s) => '$type $s'));
  }
  return result;
}

final _setName = RegExp(r'\.SetName\("([a-z0-9_]+)"\)');

String? _setTypeName(
  String src, {
  required String provider,
  required Set<String> namedStructs,
}) {
  final embeds = namedStructs.any(
    (s) => RegExp('^\\s*(?:\\w+\\.)?$s\\s*\$', multiLine: true).hasMatch(src),
  );
  final name = _setName.firstMatch(src)?.group(1);
  return embeds && name != null ? '${provider}_$name' : null;
}

final _namedMetadata = RegExp(
  r'func \((\w+) \*?(\w+)\) Metadata\([^)]*\bresource\.MetadataRequest\b[^)]*\)'
  r'\s*\{\s*resp\.TypeName = '
  r'fmt\.Sprintf\("%s_%s", req\.ProviderTypeName, \1\.(\w+)\)\s*\}',
);

/// The embeddable structs whose resource type is `<provider>_<name>`, with the
/// name that their `SetName` stores.
Set<String> _namedResourceStructs(Directory root) {
  final out = <String>{};
  for (final f in goFiles(Directory(p.join(root.path, 'internal')))) {
    final src = f.readAsStringSync();
    for (final m in _namedMetadata.allMatches(src)) {
      final setter = RegExp(
        'func \\((\\w+) \\*${m.group(2)}\\) SetName\\((\\w+) string\\)'
        '\\s*\\{\\s*\\1\\.${m.group(3)} = \\2\\s*\\}',
      );
      if (setter.hasMatch(src)) out.add(m.group(2)!);
    }
  }
  return out;
}

final _require = RegExp(
  r'^require\s+(?:\(([\s\S]*?)^\)|(.+)$)',
  multiLine: true,
);
final _requirement = RegExp(r'^\s*(\S+)\s+(v\S+)', multiLine: true);

/// The module that go.mod requires for [importPath], or null for the standard
/// library and the Terraform plugin libraries, which hold no provider's values.
GoModule? goModuleOf(String goMod, String importPath) {
  if (importPath.startsWith('github.com/hashicorp/terraform-plugin-')) {
    return null;
  }
  GoModule? best;
  for (final block in _require.allMatches(goMod)) {
    final body = block.group(1) ?? block.group(2)!;
    for (final m in _requirement.allMatches(body)) {
      final path = m.group(1)!;
      if ((importPath == path || importPath.startsWith('$path/')) &&
          path.length > (best?.path.length ?? 0)) {
        best = (path: path, version: m.group(2)!);
      }
    }
  }
  if (best != null &&
      RegExp(
        '^\\s*(?:replace\\s+)?${RegExp.escape(best.path)}(?:\\s+v\\S+)?\\s+=>',
        multiLine: true,
      ).hasMatch(goMod)) {
    throw FormatException(
      'go.mod replaces ${best.path}, which a value set reads; the replacement '
      'is not supported',
    );
  }
  return best;
}

Uri goModuleZipUrl(GoModule module) {
  String escape(String s) => s.replaceAllMapped(
    RegExp('[A-Z]'),
    (m) => '!${m.group(0)!.toLowerCase()}',
  );
  return Uri.parse(
    'https://proxy.golang.org/${escape(module.path)}/@v/'
    '${escape(module.version)}.zip',
  );
}

Future<void> downloadGoModule(GoModule module, String modulesDir) async {
  final url = goModuleZipUrl(module);
  final tmp = await Directory.systemTemp.createTemp('go_module_');
  final client = HttpClient();
  try {
    final response = await getRetryingTransient(client, url);
    if (response.statusCode != 200) {
      throw HttpException('GET $url: HTTP ${response.statusCode}');
    }
    final zip = File(p.join(tmp.path, 'module.zip'));
    await response.pipe(zip.openWrite());
    final args = ['-q', zip.path, '-d', modulesDir];
    final unzip = await Process.run('unzip', args);
    if (unzip.exitCode != 0) {
      throw ProcessException('unzip', args, '${unzip.stderr}', unzip.exitCode);
    }
  } finally {
    client.close();
    await tmp.delete(recursive: true);
  }
}
