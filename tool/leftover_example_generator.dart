import 'dart:io';

import 'package:path/path.dart' as p;

import 'catalog_class_names.dart';
import 'coverage_dummies.dart';
import 'coverage_stack.dart';
import 'coverage_verdict.dart' show FactoryKind;
import 'dot_shorthands.dart';

/// Kind of generated declaration parsed from a provider package's `lib/src/`.
enum LeftoverKind { resource, data, helper }

/// One constructor parameter parsed from a wrapper or helper class.
final class LeftoverParam {
  const LeftoverParam(this.name, this.type);

  final String name;
  final String type;
}

/// One resource or data-source factory eligible for a leftover coverage stack.
final class LeftoverFactory {
  const LeftoverFactory({
    required this.type,
    required this.className,
    required this.kind,
    required this.requiredParams,
    required this.optionalParams,
    required this.filePath,
    required this.sensitiveLeaves,
  });

  final String type;
  final String className;
  final LeftoverKind kind;
  final List<LeftoverParam> requiredParams;
  final List<LeftoverParam> optionalParams;
  final String filePath;
  final Set<String> sensitiveLeaves;
}

/// Strategy for selecting extra optional parameters on a factory.
typedef LeftoverExtrasResolver = List<String> Function(LeftoverFactory factory);

/// Shared [CoverageStackGenerator] for provider leftover coverage stacks.
///
/// Each lane supplies its provider-specific metadata and optional-slot policies
/// instead of duplicating wrapper parsing, enum/sealed/helper resolution, and
/// dummy-value rendering.
final class LeftoverStackGenerator implements CoverageStackGenerator {
  const LeftoverStackGenerator({
    required this.slug,
    required this.lane,
    this.dummies,
    required this.providerLabel,
    required this.packageImport,
    required this.srcRoot,
    required this.tfPrefix,
    required this.stackClassName,
    required this.providerExpr,
    required this.bindings,
    required this.bindingDecls,
    this.skipResourceTypes = const {},
    this.skipDataTypes = const {},
    this.skipDataSources = false,
    this.skipCoveredExamples = false,
    this.sealedMember = const {},
    this.requiredAtValidate = const {},
    this.listCounts = const {},
    this.minListCount = const {},
    this.supportsSecretMap = false,
    this.maxDepth = 8,
    this.filterByCatalog = false,
    this.fitBeforeType = false,
    this.typedMapLiterals = false,
    this.arnRepeatValue,
    this.extraParams,
  });

  @override
  final String slug;

  final String lane;
  final String? dummies;

  @override
  String get dummiesName => dummies ?? lane;

  @override
  Set<FactoryKind> get coveredKinds => skipDataSources
      ? const {FactoryKind.resource}
      : const {FactoryKind.resource, FactoryKind.dataSource};

  final String providerLabel;
  final String packageImport;
  final String srcRoot;
  final String tfPrefix;
  final String stackClassName;
  final String providerExpr;

  @override
  final Set<String> bindings;

  final List<String> bindingDecls;
  final Set<String> skipResourceTypes;
  final Set<String> skipDataTypes;
  final bool skipDataSources;
  final bool skipCoveredExamples;
  final Map<String, String> sealedMember;
  final Map<String, List<String>> requiredAtValidate;
  final Map<String, int> listCounts;
  final Map<String, int> minListCount;
  final bool supportsSecretMap;
  final int maxDepth;

  /// When true, only emits resource/data classes listed in `_catalog.g.dart`.
  final bool filterByCatalog;

  /// When true, fits dummy values against the full parameter type before
  /// falling back to type-driven rendering (including `RefTo`, `List`, and
  /// enum-typed slots directly).
  final bool fitBeforeType;

  /// When true, renders `Map<String, V>` using the value type `V` rather than
  /// always emitting `{'k': leftover}` (except for `Map<String, Helper>`).
  final bool typedMapLiterals;

  /// Replacement expression for repeated `arn` elements (e.g. AWS ARNs).
  final String Function(int index)? arnRepeatValue;

  /// Optional lane-specific extra optional parameter names for a factory.
  final LeftoverExtrasResolver? extraParams;

  @override
  RenderedStack render(
    CoverageDummies dummies, {
    required Set<String> exclude,
  }) => _LeftoverRenderer(this, dummies).render(exclude: exclude);
}

const _secretVar = 'leftover_secret';
const _secretVarRef = 'leftoverSecret';
const _secretMapVar = 'leftover_secret_map';
const _secretMapRef = 'leftoverSecretMap';

const _primitives = {
  'String',
  'num',
  'int',
  'double',
  'bool',
  'Object',
  'dynamic',
  'Null',
  'Map',
  'List',
  'Set',
};

final _enumDecl = RegExp(
  r'extension\s+type\s+const\s+(\w+)\._\([^)]*\)\s+implements\s+TfArg<String>\s*\{(.*?)static\s+const\s+List<',
  dotAll: true,
);
final _enumEntry = RegExp(
  r"static\s+const\s+(\w+)\s*=\s*\w+\._\(\s*TfArgLiteral\(\s*'((?:[^'\\]|\\.)*)'",
);
final _escapedChar = RegExp(r'\\(.)');

/// Generated `extension type const <Name>._(...) implements TfArg<String>`
/// declarations in [source], mapped to `(memberName, rawValue)` pairs.
Map<String, List<(String member, String raw)>> parseGeneratedEnums(
  String source,
) => {
  for (final m in _enumDecl.allMatches(source))
    m.group(1)!: [
      for (final e in _enumEntry.allMatches(m.group(2)!))
        (
          e.group(1)!,
          e.group(2)!.replaceAllMapped(_escapedChar, (esc) => esc.group(1)!),
        ),
    ],
};

final class _ClassInfo {
  const _ClassInfo({
    required this.name,
    required this.kind,
    required this.tfType,
    required this.requiredParams,
    required this.optionalParams,
    required this.fields,
  });

  final String name;
  final LeftoverKind kind;
  final String? tfType;
  final List<LeftoverParam> requiredParams;
  final List<LeftoverParam> optionalParams;
  final Map<String, String> fields;
}

final class _ParsedFile {
  const _ParsedFile(this.path, this.classes, this.sensitiveLeaves);

  final String path;
  final Map<String, _ClassInfo> classes;
  final Set<String> sensitiveLeaves;
}

final class _Extra {
  const _Extra(this.name, this.value);

  final String name;
  final String value;
}

final class _LeftoverRenderer {
  _LeftoverRenderer(this.config, this.dummies);

  final LeftoverStackGenerator config;
  final CoverageDummies dummies;

  final _sealedVariants = <String, List<String>>{};
  final _enums = <String, List<(String, String)>>{};
  final _usedKeys = <String>{};
  final _alreadyRequired = <String>{};
  var _insideHelper = false;

  RenderedStack render({required Set<String> exclude}) {
    final catalogued = config.filterByCatalog
        ? catalogClassNames(config.srcRoot)
        : null;
    final covered = config.skipCoveredExamples
        ? _coveredInOtherQuickstarts(
            config.slug,
            catalogued ?? catalogClassNames(config.srcRoot),
          )
        : const <String>{};
    final files =
        Directory(config.srcRoot)
            .listSync(recursive: true)
            .whereType<File>()
            .where(
              (f) =>
                  f.path.endsWith('.dart') &&
                  !f.path.endsWith('_catalog.g.dart'),
            )
            .toList()
          ..sort((a, b) => a.path.compareTo(b.path));

    final parsedFiles = <String, _ParsedFile>{};
    for (final file in files) {
      parsedFiles[file.path] = _parseFile(file);
      _collectEnums(file.readAsStringSync());
    }
    for (final sealed in config.sealedMember.keys) {
      if (!_sealedVariants.containsKey(sealed)) {
        throw StateError('sealedMember: no sealed type $sealed');
      }
    }

    final helpers = <String, _ClassInfo>{};
    final factories = <LeftoverFactory>[];
    final leftOut = <String>{};
    for (final parsed in parsedFiles.values) {
      for (final cls in parsed.classes.values) {
        if (cls.kind == LeftoverKind.helper) {
          helpers[cls.name] = cls;
        } else if (cls.kind == LeftoverKind.resource ||
            cls.kind == LeftoverKind.data) {
          if (cls.tfType == null) continue;
          if (catalogued != null && !catalogued.contains(cls.name)) continue;
          if (config.skipDataSources && cls.kind == LeftoverKind.data) {
            continue;
          }
          if (covered.contains(cls.name)) continue;
          if (cls.kind == LeftoverKind.resource &&
              config.skipResourceTypes.contains(cls.tfType)) {
            continue;
          }
          if (cls.kind == LeftoverKind.data &&
              config.skipDataTypes.contains(cls.tfType)) {
            continue;
          }
          if (exclude.contains(cls.name)) {
            leftOut.add(cls.name);
            continue;
          }
          factories.add(
            LeftoverFactory(
              type: cls.tfType!,
              className: cls.name,
              kind: cls.kind,
              requiredParams: cls.requiredParams,
              optionalParams: cls.optionalParams,
              filePath: parsed.path,
              sensitiveLeaves: parsed.sensitiveLeaves,
            ),
          );
        }
      }
    }
    factories.sort((a, b) {
      final k = a.kind.index.compareTo(b.kind.index);
      if (k != 0) return k;
      return a.type.compareTo(b.type);
    });

    final usedLocals = <String>{};
    final buf = StringBuffer()
      ..writeln(
        '// GENERATED — dart tool/coverage_stack.dart --lane ${config.lane}',
      )
      ..writeln('// ignore_for_file: unused_element')
      ..writeln()
      ..writeln(
        '/// Coverage stack for leftover ${config.providerLabel} factories at the current pin.',
      )
      ..writeln(
        '/// Dummy constructor values; synth + terraform validate only.',
      )
      ..writeln('/// Never apply.')
      ..writeln('library;')
      ..writeln()
      ..writeln("import '${config.packageImport}';")
      ..writeln()
      ..writeln('final class ${config.stackClassName} extends Stack {')
      ..writeln('  ${config.stackClassName}()')
      ..writeln('      : super(providers: [${config.providerExpr}]) {');
    for (final decl in config.bindingDecls) {
      buf.writeln(decl);
    }
    buf.writeln();

    final body = StringBuffer();
    for (final f in factories) {
      final local = _uniqueLocal(f.type, f.kind, usedLocals);
      body.writeln('    add(');
      body.writeln('      ${f.className}(');
      body.writeln("        '$local',");
      for (final p in f.requiredParams) {
        body.writeln(
          '        ${p.name}: ${_dummy(p, helpers, sensitive: f.sensitiveLeaves, depth: 0, owner: f.className)},',
        );
      }
      for (final extra in _extras(f, helpers)) {
        body.writeln('        ${extra.name}: ${extra.value},');
      }
      body.writeln('      ),');
      body.writeln('    );');
      body.writeln();
    }

    final bodyText = body.toString();
    if (bodyText.contains(_secretVarRef)) {
      buf.writeln(
        "    final $_secretVarRef = variable<String>('$_secretVar', "
        'sensitive: true);',
      );
      buf.writeln();
    }
    if (config.supportsSecretMap && bodyText.contains(_secretMapRef)) {
      buf.writeln(
        '    final $_secretMapRef = variable<Map<String, String>>('
        "'$_secretMapVar', sensitive: true);",
      );
      buf.writeln();
    }
    buf.write(bodyText);

    buf.writeln('  }');
    buf.writeln('}');

    if (leftOut.isEmpty &&
        (config.requiredAtValidate.isNotEmpty ||
            config.listCounts.isNotEmpty)) {
      final stale = {
        ...config.requiredAtValidate.keys,
        ...config.listCounts.keys,
      }.difference(_usedKeys).toList()..sort();
      if (stale.isNotEmpty) {
        throw StateError(
          'Unused _requiredAtValidate / _listCounts keys:\n  ${stale.join('\n  ')}',
        );
      }
    }

    return RenderedStack(
      dotShorthands(buf.toString(), packageEnums(config.srcRoot)),
    );
  }

  String _secretFor(String type) {
    var t = type.trim();
    if (t.endsWith('?')) t = t.substring(0, t.length - 1).trim();
    if (config.supportsSecretMap && t.contains('Map<')) return _secretMapRef;
    return t == 'Sensitive<String>' || t == 'TfArg<String>'
        ? _secretVarRef
        : "Sensitive.variable('$_secretVar')";
  }

  _ParsedFile _parseFile(File file) {
    final src = file.readAsStringSync();
    final classes = <String, _ClassInfo>{};
    for (final m in RegExp(r'sealed class (\w+)').allMatches(src)) {
      _sealedVariants[m.group(1)!] = [];
    }
    final classRe = RegExp(r'final class (\w+)(?:\s+extends\s+(\w+))?');
    for (final m in classRe.allMatches(src)) {
      final name = m.group(1)!;
      final ext = m.group(2);
      _sealedVariants[ext]?.add(name);
      final brace = src.indexOf('{', m.end);
      if (brace < 0) continue;
      final end = _matchBrace(src, brace);
      if (end < 0) continue;
      final body = src.substring(brace, end + 1);
      final kind = switch (ext) {
        'Resource' => LeftoverKind.resource,
        'Data' => LeftoverKind.data,
        _ => LeftoverKind.helper,
      };
      final fields = _parseFields(body);
      final parsedCtor = _parseCtor(name, body, fields);
      classes[name] = _ClassInfo(
        name: name,
        kind: kind,
        tfType: _parseTfType(body),
        requiredParams: parsedCtor.required,
        optionalParams: parsedCtor.optional,
        fields: fields,
      );
    }
    return _ParsedFile(file.path, classes, _parseSensitiveLeaves(src));
  }

  void _collectEnums(String source) {
    _enums.addAll(parseGeneratedEnums(source));
  }

  bool _isSealedMember(
    List<LeftoverParam> params,
    String name,
    Map<String, _ClassInfo> helpers,
  ) => params.any(
    (p) =>
        _sealedVariants[p.type.replaceFirst(RegExp(r'\?$'), '')]?.any(
          (v) => helpers[v]!.requiredParams.single.name == name,
        ) ??
        false,
  );

  List<LeftoverParam> _extraSlots(
    String owner,
    Iterable<String> extras,
    List<LeftoverParam> required,
    List<LeftoverParam> optional,
    Map<String, _ClassInfo> helpers, {
    bool strict = true,
  }) {
    final out = <LeftoverParam>[];
    for (final name in extras) {
      if (_isSealedMember(required, name, helpers)) continue;
      if (required.any((p) => p.name == name)) {
        // A provider bump can make any of these required, so it costs a note
        // and not the render.
        if (strict && _alreadyRequired.add('$owner.$name')) {
          stderr.writeln(
            '${config.slug}: $owner.$name is a required parameter now; '
            'drop it from _requiredAtValidate',
          );
        }
        continue;
      }
      final slot =
          optional.where((p) => p.name == name).firstOrNull ??
          (strict
              ? optional
                    .where((p) => _isSealedMember([p], name, helpers))
                    .firstOrNull
              : null);
      if (slot == null) {
        if (strict) {
          throw StateError('$owner.$name is not an optional parameter');
        }
        continue;
      }
      if (!out.contains(slot)) out.add(slot);
    }
    return out;
  }

  List<_Extra> _extras(LeftoverFactory f, Map<String, _ClassInfo> helpers) {
    if (config.requiredAtValidate.isNotEmpty) {
      final fixed = config.requiredAtValidate[f.className];
      if (fixed != null) _usedKeys.add(f.className);
      final learned = dummies.includedParams(f.className);
      if (fixed == null && learned.isEmpty) return const [];
      final slots = <LeftoverParam>[
        if (fixed != null)
          ..._extraSlots(
            f.className,
            fixed,
            f.requiredParams,
            f.optionalParams,
            helpers,
          ),
        ..._extraSlots(
          f.className,
          learned,
          f.requiredParams,
          f.optionalParams,
          helpers,
          strict: false,
        ),
      ];
      final seen = <String>{};
      return [
        for (final p in slots)
          if (seen.add(p.name))
            _Extra(
              p.name,
              _dummy(
                p,
                helpers,
                sensitive: f.sensitiveLeaves,
                depth: 0,
                owner: f.className,
              ),
            ),
      ];
    }

    final requiredNames = {for (final p in f.requiredParams) p.name};
    final optional = {for (final p in f.optionalParams) p.name: p};
    final out = <_Extra>[];
    void add(String name) {
      if (requiredNames.contains(name) || !optional.containsKey(name)) return;
      if (out.any((e) => e.name == name)) return;
      final p = optional[name]!;
      out.add(
        _Extra(
          name,
          _dummy(
            p,
            helpers,
            sensitive: f.sensitiveLeaves,
            depth: 0,
            owner: f.className,
          ),
        ),
      );
    }

    final resolver = config.extraParams;
    if (resolver != null) {
      for (final name in resolver(f)) {
        add(name);
      }
    }
    for (final name in dummies.includedParams(f.className)) {
      add(name);
    }
    return out;
  }

  String _uniqueLocal(String tfType, LeftoverKind kind, Set<String> used) {
    var name = tfType.startsWith(config.tfPrefix)
        ? tfType.substring(config.tfPrefix.length)
        : tfType;
    if (kind == LeftoverKind.data) name = 'd_$name';
    if (name.length > 48) name = name.substring(0, 48);
    name = name.replaceAll(RegExp(r'[^A-Za-z0-9_]'), '_');
    if (name.isEmpty || RegExp(r'^[0-9]').hasMatch(name)) {
      name = 'n_$name';
    }
    var candidate = name;
    var n = 2;
    while (used.contains(candidate)) {
      final suffix = '_$n';
      candidate = name.length + suffix.length > 48
          ? '${name.substring(0, 48 - suffix.length)}$suffix'
          : '$name$suffix';
      n++;
    }
    used.add(candidate);
    return candidate;
  }

  String _sealedChoice(
    String sealed,
    Map<String, _ClassInfo> helpers, {
    required int depth,
    required Set<String> sensitive,
    required String owner,
    String? preferredVariant,
  }) {
    final variants = [
      for (final v in _sealedVariants[sealed]!)
        (v, helpers[v]!.requiredParams.single),
    ];
    if (variants.isEmpty) throw StateError('$sealed declares no variants');

    if (config.requiredAtValidate.isNotEmpty) {
      final ownExtras = config.requiredAtValidate[sealed];
      if (ownExtras != null) _usedKeys.add(sealed);
      final extras =
          ownExtras ?? config.requiredAtValidate[owner] ?? const <String>[];
      final (variant, member) = variants.firstWhere(
        (v) => preferredVariant != null
            ? v.$2.name == preferredVariant
            : extras.contains(v.$2.name),
        orElse: () => variants.firstWhere(
          (v) => extras.contains(v.$2.name),
          orElse: () => variants.first,
        ),
      );
      var memberOwner = owner;
      if (dummies.ownsValue(variant, member.name)) {
        memberOwner = variant;
      } else if (dummies.ownsValue(sealed, member.name)) {
        memberOwner = sealed;
      }
      final outer = _insideHelper;
      _insideHelper = true;
      final value = _dummy(
        member,
        helpers,
        depth: depth,
        sensitive: sensitive,
        owner: memberOwner,
      );
      _insideHelper = outer;
      return '.${member.name}($value)';
    }

    final want = preferredVariant ?? config.sealedMember[sealed];
    final (variant, member) = variants.firstWhere(
      (v) => v.$2.name == want,
      orElse: () => variants.first,
    );
    final outer = _insideHelper;
    _insideHelper = true;
    final value = _dummy(
      member,
      helpers,
      depth: depth + 1,
      sensitive: sensitive,
      owner: variant,
    );
    _insideHelper = outer;
    return '.${member.name}($value)';
  }

  String _dummy(
    LeftoverParam p,
    Map<String, _ClassInfo> helpers, {
    required int depth,
    required Set<String> sensitive,
    String owner = '',
  }) {
    if (depth > config.maxDepth) return "TfArg.literal('leftover')";
    final n = p.name;
    if (_isSensitive(n, sensitive) && p.type.startsWith('TfArg') ||
        p.type.startsWith('Sensitive<')) {
      return _secretFor(p.type);
    }
    final count = config.listCounts['$owner.$n'];
    if (count != null) {
      _usedKeys.add('$owner.$n');
      return _repeat(
        _dummyForType(
          p.type,
          helpers,
          depth: depth,
          name: n,
          sensitive: sensitive,
          owner: owner,
        ),
        count,
      );
    }
    if (config.fitBeforeType) {
      final sealed = _sealedVariants.containsKey(
        p.type.replaceFirst(RegExp(r'\?$'), ''),
      );
      final value = sealed ? null : dummies.valueFor(owner, n);
      final fitted = value == null ? null : _fitFull(value, p.type);
      if (fitted != null) return fitted;
    }
    return _dummyForType(
      p.type,
      helpers,
      depth: depth,
      name: n,
      sensitive: sensitive,
      owner: owner,
    );
  }

  String _dummyForType(
    String type,
    Map<String, _ClassInfo> helpers, {
    required int depth,
    String name = '',
    required Set<String> sensitive,
    String owner = '',
  }) {
    var t = type.trim();
    if (t.endsWith('?')) t = t.substring(0, t.length - 1).trim();

    if (t.startsWith('RefTo<')) {
      return 'RefTo.literal(${_stringValue(name, owner: owner)})';
    }
    if (t.startsWith('Sensitive<')) return _secretFor(t);
    if (t.startsWith('TfArg<') && t.endsWith('>')) {
      if (_isSensitive(name, sensitive)) {
        return _secretFor(t);
      }
      final inner = t.substring(6, t.length - 1);
      final value = _literalInner(
        inner,
        helpers,
        depth: depth,
        name: name,
        sensitive: sensitive,
        owner: owner,
      );
      // Trailing comma keeps wrapped calls compliant with require_trailing_commas.
      return _enums.containsKey(inner.trim())
          ? 'TfArg.literal($value,)'
          : 'TfArg.literal($value)';
    }
    if (t.startsWith('List<') && t.endsWith('>')) {
      final inner = t.substring(5, t.length - 1);
      if (inner.startsWith('RefTo<') || _enums.containsKey(inner)) {
        return _literalInner(
          t,
          helpers,
          depth: depth,
          name: name,
          sensitive: sensitive,
          owner: owner,
        );
      }
      final item = _dummyForType(
        inner,
        helpers,
        depth: depth + 1,
        name: name,
        sensitive: sensitive,
        owner: owner,
      );
      final count = config.minListCount['$owner.$name'] ?? 1;
      return '[${List.filled(count, item).join(', ')},]';
    }
    if (!config.typedMapLiterals &&
        t.startsWith('Map<String, ') &&
        t.endsWith('>')) {
      final value = t.substring(12, t.length - 1).trim();
      if (helpers.containsKey(value)) {
        return "{'k': ${_constructHelper(value, helpers, depth: depth + 1, sensitive: sensitive, shorthand: _insideHelper)},}";
      }
    }
    if (t.startsWith('Map<') || t == 'Map') {
      return config.typedMapLiterals
          ? _mapLiteral(t, helpers, depth: depth, sensitive: sensitive)
          : "{'k': leftover}";
    }
    if (_sealedVariants.containsKey(t)) {
      return _sealedChoice(
        t,
        helpers,
        depth: depth,
        sensitive: sensitive,
        owner: owner,
        preferredVariant: dummies.includedVariant(owner, name),
      );
    }
    if (helpers.containsKey(t)) {
      return _constructHelper(
        t,
        helpers,
        depth: depth + 1,
        sensitive: sensitive,
        shorthand: _insideHelper,
      );
    }
    if (_enums.containsKey(t)) return _enumMember(t, name, owner: owner);
    if (_primitives.contains(_headType(t))) {
      return _literalInner(
        t,
        helpers,
        depth: depth,
        name: name,
        sensitive: sensitive,
        owner: owner,
      );
    }
    return 'TfArg.literal(leftover)';
  }

  String _literalInner(
    String inner,
    Map<String, _ClassInfo> helpers, {
    required int depth,
    required String name,
    required Set<String> sensitive,
    String owner = '',
  }) {
    var t = inner.trim();
    if (t.endsWith('?')) t = t.substring(0, t.length - 1).trim();
    if (!config.fitBeforeType) {
      final value = dummies.valueFor(owner, name);
      final fitted = value == null ? null : _fitScalar(value, t);
      if (fitted != null) return fitted;
    }
    if (t == 'String') {
      return config.fitBeforeType
          ? _stringValue(name, owner: owner)
          : 'leftover';
    }
    if (_enums.containsKey(t)) return _enumMember(t, name, owner: owner);
    if (t == 'num' || t == 'int' || t == 'double') return '200';
    if (t == 'bool') return 'true';
    if (t.startsWith('List<') && t.endsWith('>')) {
      final listInner = t.substring(5, t.length - 1).trim().replaceAll('?', '');
      if (listInner.startsWith('RefTo<')) {
        return '[RefTo.literal(${_stringValue(name, owner: owner)})]';
      }
      if (_enums.containsKey(listInner)) {
        return '[${_enumMember(listInner, name, owner: owner)},]';
      }
      if (helpers.containsKey(listInner)) {
        return '[${_constructHelper(listInner, helpers, depth: depth + 1, sensitive: sensitive)},]';
      }
      if (listInner.startsWith('Map')) return "[{'k': leftover}]";
      if (listInner.contains('num') ||
          listInner.contains('int') ||
          listInner.contains('double')) {
        return '[200]';
      }
      if (listInner.contains('bool')) return '[true]';
      if (config.fitBeforeType && listInner == 'String') {
        return '[${_stringValue(name, owner: owner)}]';
      }
      return '[leftover]';
    }
    if (t.startsWith('Map<') || t == 'Map') {
      return config.typedMapLiterals
          ? _mapLiteral(t, helpers, depth: depth, sensitive: sensitive)
          : "{'k': leftover}";
    }
    if (t == 'Object' || t.contains('Object')) return 'leftover';
    if (helpers.containsKey(t)) {
      return _constructHelper(
        t,
        helpers,
        depth: depth + 1,
        sensitive: sensitive,
      );
    }
    return 'leftover';
  }

  String _mapLiteral(
    String type,
    Map<String, _ClassInfo> helpers, {
    required int depth,
    required Set<String> sensitive,
  }) {
    if (!type.startsWith('Map<')) return "{'k': leftover}";
    final args = _splitTopLevel(type.substring(4, type.length - 1), ',');
    if (args.length != 2) return "{'k': leftover}";
    final value = args[1].trim();
    if (value == 'dynamic' || value.startsWith('Object')) {
      return "{'k': leftover}";
    }
    final inner = _literalInner(
      value,
      helpers,
      depth: depth + 1,
      name: 'k',
      sensitive: sensitive,
    );
    final comma = inner.contains('{') || inner.contains('[') ? ',' : '';
    return "{'k': $inner$comma}";
  }

  String? _fitFull(DummyValue value, String type) {
    var t = type.trim();
    if (t.endsWith('?')) t = t.substring(0, t.length - 1).trim();
    final dart = value.dart;
    if (value is DartDummy) {
      if (t.startsWith('RefTo')) return 'RefTo.literal($dart)';
      return t.startsWith('TfArg') ? 'TfArg.literal($dart)' : dart;
    }
    if (_enums.containsKey(t)) {
      return value.isString ? _enumFor(t, dart) : null;
    }
    if (t.startsWith('RefTo<')) {
      return value.isString ? 'RefTo.literal($dart)' : null;
    }
    if (t.startsWith('TfArg<') && t.endsWith('>')) {
      final inner = _fitFullInner(value, t.substring(6, t.length - 1));
      return inner == null ? null : 'TfArg.literal($inner)';
    }
    return _fitFullInner(value, t);
  }

  String? _fitFullInner(DummyValue value, String type) {
    var t = type.trim();
    if (t.endsWith('?')) t = t.substring(0, t.length - 1).trim();
    final dart = value.dart;
    final json = switch (value) {
      LiteralDummy(:final json) => json,
      BoundDummy(:final template) => template,
      DartDummy() || IncludeDummy() => null,
    };
    if (t == 'String' || t == 'Object' || t == 'dynamic') {
      return json is String || t != 'String' ? dart : null;
    }
    if (t == 'num' || t == 'int' || t == 'double') {
      return json is num ? dart : null;
    }
    if (t == 'bool') return json is bool ? dart : null;
    if (t.startsWith('List<') && t.endsWith('>')) {
      final element = t.substring(5, t.length - 1).trim().replaceAll('?', '');
      if (_enums.containsKey(element)) {
        final members = switch (json) {
          final List<Object?> list when list.every((e) => e is String) => [
            for (final e in list) "'$e'",
          ],
          String() => [dart],
          _ => null,
        };
        return members == null
            ? null
            : '[${members.map((m) => _enumFor(element, m)).join(', ')},]';
      }
      if (json is List) {
        if (!element.startsWith('RefTo<')) return dart;
        return _refToListLiteral(value, json);
      }
      if (json is! String) return null;
      if (element == 'String') return '[$dart]';
      if (element.startsWith('RefTo<')) return '[RefTo.literal($dart)]';
    }
    return null;
  }

  String _refToListLiteral(DummyValue value, List<Object?> json) {
    final items = [
      for (final item in json)
        switch (value) {
          LiteralDummy() => LiteralDummy(item as Object).dart,
          BoundDummy() => BoundDummy(item as Object).dart,
          DartDummy() || IncludeDummy() => '$item',
        },
    ];
    return '[${items.map((e) => 'RefTo.literal($e)').join(', ')}]';
  }

  String? _fitScalar(DummyValue value, String t) {
    if (value is IncludeDummy) return null;
    final json = switch (value) {
      LiteralDummy(:final json) => json,
      BoundDummy(:final template) => template,
      DartDummy() || IncludeDummy() => null,
    };
    if (value is DartDummy || t == 'Object' || t == 'dynamic') {
      return value.dart;
    }
    if (_listEnum(t) case final enumName?) {
      return json is List && json.every((e) => e is String)
          ? '[${json.map((e) => _enumByValue(enumName, e! as String)).join(', ')},]'
          : null;
    }
    if (t.startsWith('List<RefTo<') && t.endsWith('>') && json is List) {
      return _refToListLiteral(value, json);
    }
    final fits = switch (t) {
      'String' => json is String,
      'num' || 'int' || 'double' => json is num,
      'bool' => json is bool,
      _ => t.startsWith('List<') && json is List,
    };
    return fits ? value.dart : null;
  }

  String? _listEnum(String t) {
    final m = RegExp(r'^List<(\w+)\??>$').firstMatch(t);
    final name = m?.group(1);
    return name != null && _enums.containsKey(name) ? name : null;
  }

  String _enumByValue(String enumName, String value) {
    final members = _enums[enumName]!;
    final pick = members.firstWhere(
      (m) => m.$2 == value,
      orElse: () => members.first,
    );
    return '$enumName.${pick.$1}';
  }

  String _enumFor(String enumName, String literal) {
    final members = _enums[enumName]!;
    final preferred = literal.startsWith("'") && literal.endsWith("'")
        ? literal.substring(1, literal.length - 1)
        : null;
    final pick = members.firstWhere(
      (m) => m.$2 == preferred,
      orElse: () => members.first,
    );
    return '$enumName.${pick.$1}';
  }

  String _enumMember(String enumName, String name, {required String owner}) =>
      _enumFor(enumName, _stringValue(name, owner: owner));

  String _stringValue(String name, {String owner = ''}) {
    final value = dummies.valueFor(owner, name);
    return value != null && value.isString ? value.dart : 'leftover';
  }

  String _repeat(String listExpr, int count) {
    var inner = listExpr;
    var wrap = (String s) => s;
    if (inner.startsWith('TfArg.literal(') && inner.endsWith(')')) {
      inner = inner.substring('TfArg.literal('.length, inner.length - 1);
      wrap = (s) => 'TfArg.literal($s)';
    }
    if (!inner.startsWith('[') || !inner.endsWith(']')) {
      throw StateError('not a list literal: $listExpr');
    }
    var outer = inner.substring(1, inner.length - 1).trim();
    if (outer.endsWith(',')) {
      outer = outer.substring(0, outer.length - 1);
    }
    String vary(int i, [String? of]) {
      final element = of ?? outer;
      if (i == 0) return element;
      if (element.startsWith('RefTo.literal(') && element.endsWith(')')) {
        final ref = element.substring(
          'RefTo.literal('.length,
          element.length - 1,
        );
        return 'RefTo.literal(${vary(i, ref)})';
      }
      if (element == 'leftover') return "'leftover$i'";
      if (element == 'arn' && config.arnRepeatValue != null) {
        return config.arnRepeatValue!(i);
      }
      if (RegExp(r"^'[^']*'$").hasMatch(element)) {
        return "${element.substring(0, element.length - 1)}$i'";
      }
      // Terraform set-typed blocks deduplicate identical elements, so vary the first string.
      if (element.contains('TfArg.literal(leftover)')) {
        return element.replaceFirst(
          'TfArg.literal(leftover)',
          "TfArg.literal('leftover$i')",
        );
      }
      final quoted = RegExp(
        r"(TfArg|RefTo)\.literal\('([^']*)'\)",
      ).firstMatch(element);
      if (quoted != null) {
        return element.replaceRange(
          quoted.start,
          quoted.end,
          "${quoted.group(1)}.literal('${quoted.group(2)}$i')",
        );
      }
      return element;
    }

    return wrap('[${[for (var i = 0; i < count; i++) vary(i)].join(', ')},]');
  }

  String _constructHelper(
    String className,
    Map<String, _ClassInfo> helpers, {
    required int depth,
    required Set<String> sensitive,
    bool shorthand = false,
  }) {
    final ctor = shorthand ? '.new' : className;
    if (depth > config.maxDepth) return '$ctor()';
    final info = helpers[className];
    if (info == null) return '$ctor()';

    final List<LeftoverParam> params;
    if (config.requiredAtValidate.isNotEmpty) {
      final extras = config.requiredAtValidate[className];
      if (extras != null) _usedKeys.add(className);
      final learned = dummies.includedParams(className);
      final extraParams = <LeftoverParam>[
        if (extras != null)
          ..._extraSlots(
            className,
            extras,
            info.requiredParams,
            info.optionalParams,
            helpers,
          ),
        ..._extraSlots(
          className,
          learned,
          info.requiredParams,
          info.optionalParams,
          helpers,
          strict: false,
        ),
      ];
      final seen = <String>{for (final p in info.requiredParams) p.name};
      params = [
        ...info.requiredParams,
        for (final p in extraParams)
          if (seen.add(p.name)) p,
      ];
      if (params.isEmpty && info.optionalParams.isNotEmpty) {
        params.add(info.optionalParams.first);
      }
    } else {
      final optional = {for (final p in info.optionalParams) p.name: p};
      final requiredNames = {for (final p in info.requiredParams) p.name};
      final learned = [
        for (final name in dummies.includedParams(className))
          if (!requiredNames.contains(name) && optional.containsKey(name))
            optional[name]!,
      ];
      params = [
        ...info.requiredParams,
        ...learned,
        if (info.requiredParams.isEmpty &&
            learned.isEmpty &&
            info.optionalParams.isNotEmpty)
          info.optionalParams.first,
      ];
    }

    if (params.isEmpty) {
      return '$ctor()';
    }
    final outer = _insideHelper;
    _insideHelper = true;
    final args = params
        .map(
          (p) =>
              '${p.name}: ${_dummy(p, helpers, depth: depth, sensitive: sensitive, owner: className)}',
        )
        .join(', ');
    _insideHelper = outer;
    // Trailing comma keeps wrapped calls compliant with require_trailing_commas.
    return '$ctor($args,)';
  }
}

Set<String> _parseSensitiveLeaves(String src) {
  final out = <String>{};
  for (final m in RegExp(
    r'Sensitive\s*=\s*<String>\{([^}]*)\}',
  ).allMatches(src)) {
    for (final q in RegExp(r"'([^']+)'").allMatches(m.group(1)!)) {
      final path = q.group(1)!;
      out.add(path);
      out.add(path.split('.').last);
    }
  }
  return out;
}

String? _parseTfType(String body) {
  final oneLine = RegExp(
    r"static const String tfType = '([^']+)'",
  ).firstMatch(body);
  if (oneLine != null) return oneLine.group(1);
  final split = RegExp(
    r"static const String tfType =\s*'([^']+)'",
  ).firstMatch(body);
  return split?.group(1);
}

Map<String, String> _parseFields(String body) {
  final out = <String, String>{};
  for (final m in RegExp(r'final\s+([^;=(){}]+?)\s+(\w+);').allMatches(body)) {
    out[m.group(2)!] = m.group(1)!.trim().replaceAll(RegExp(r'\s+'), ' ');
  }
  return out;
}

({List<LeftoverParam> required, List<LeftoverParam> optional}) _parseCtor(
  String className,
  String body,
  Map<String, String> fields,
) {
  final positional = RegExp(
    'const ${RegExp.escape(className)}\\(\\s*\\[?\\s*this\\.(\\w+)'
    r'(?:\s*=\s*const\s+\w+\(\))?,?\s*\]?\s*\);',
  ).firstMatch(body);
  if (positional != null) {
    final name = positional.group(1)!;
    return (
      required: [LeftoverParam(name, fields[name] ?? 'TfArg<String>')],
      optional: const [],
    );
  }
  final ctor = RegExp(
    '${RegExp.escape(className)}\\(\\s*(?:super\\.localName,\\s*)?\\{',
  ).firstMatch(body);
  if (ctor == null) return (required: const [], optional: const []);
  final open = ctor.end - 1;
  final close = _matchBrace(body, open);
  if (close < 0) return (required: const [], optional: const []);
  final paramsSrc = body.substring(open + 1, close);
  final required = <LeftoverParam>[];
  final optional = <LeftoverParam>[];
  for (final raw in _splitTopLevel(paramsSrc, ',')) {
    final t = raw.trim().replaceAll(RegExp(r'\s+'), ' ');
    if (t.isEmpty) continue;
    if (t.contains('super.')) continue;
    if (t.startsWith('required ')) {
      final thisM = RegExp(r'required this\.(\w+)').firstMatch(t);
      if (thisM != null) {
        final name = thisM.group(1)!;
        required.add(LeftoverParam(name, fields[name] ?? 'TfArg<String>'));
        continue;
      }
      final typed = RegExp(r'required (.+) (\w+)$').firstMatch(t);
      if (typed != null) {
        required.add(LeftoverParam(typed.group(2)!, typed.group(1)!.trim()));
      }
      continue;
    }
    final thisM = RegExp(r'this\.(\w+)').firstMatch(t);
    if (thisM != null) {
      final name = thisM.group(1)!;
      optional.add(LeftoverParam(name, fields[name] ?? 'TfArg<String>'));
      continue;
    }
    final typed = RegExp(r'^(.+?)\?? (\w+)$').firstMatch(t);
    if (typed != null) {
      optional.add(
        LeftoverParam(
          typed.group(2)!,
          typed.group(1)!.replaceAll('?', '').trim(),
        ),
      );
    }
  }
  return (required: required, optional: optional);
}

List<String> _splitTopLevel(String src, String sep) {
  final out = <String>[];
  final buf = StringBuffer();
  var depth = 0;
  for (var i = 0; i < src.length; i++) {
    final ch = src[i];
    if (ch == '<' || ch == '(' || ch == '[' || ch == '{') depth++;
    if (ch == '>' || ch == ')' || ch == ']' || ch == '}') {
      depth = depth > 0 ? depth - 1 : 0;
    }
    if (ch == sep && depth == 0) {
      out.add(buf.toString());
      buf.clear();
      continue;
    }
    buf.write(ch);
  }
  if (buf.isNotEmpty) out.add(buf.toString());
  return out;
}

int _matchBrace(String src, int open) {
  var depth = 0;
  for (var i = open; i < src.length; i++) {
    final ch = src[i];
    if (ch == '{') depth++;
    if (ch == '}') {
      depth--;
      if (depth == 0) return i;
    }
  }
  return -1;
}

String _toSnake(String camel) {
  return camel.replaceAllMapped(
    RegExp(r'[A-Z]'),
    (m) => '_${m.group(0)!.toLowerCase()}',
  );
}

bool _isSensitive(String name, Set<String> sensitive) {
  if (sensitive.isEmpty) return false;
  final snake = _toSnake(name);
  return sensitive.contains(snake) || sensitive.contains(name);
}

String _headType(String type) {
  final i = type.indexOf('<');
  return i < 0 ? type : type.substring(0, i);
}

final _ctorCall = RegExp(r'\b([A-Z][A-Za-z0-9_]*)\s*\(');
final _identChar = RegExp(r'[A-Za-z0-9_]');

Set<String> _coveredInOtherQuickstarts(String ownSlug, Set<String> classNames) {
  if (classNames.isEmpty) return const {};
  final examples = Directory('examples');
  if (!examples.existsSync()) return const {};
  final ownDir = '${ownSlug}_quickstart';
  final found = <String>{};
  for (final entity in examples.listSync().whereType<Directory>()) {
    final name = p.basename(entity.path);
    if (!name.endsWith('_quickstart') || name == ownDir) continue;
    final lib = Directory(p.join(entity.path, 'lib'));
    if (!lib.existsSync()) continue;
    for (final file in lib.listSync(recursive: true).whereType<File>()) {
      if (!file.path.endsWith('.dart')) continue;
      final stripped = stripDartCommentsAndStrings(file.readAsStringSync());
      for (final m in _ctorCall.allMatches(stripped)) {
        final cls = m.group(1)!;
        if (classNames.contains(cls)) found.add(cls);
      }
    }
  }
  return found;
}

/// Removes Dart comments (`//`, `/* ... */`) and string literals (single-,
/// double-, triple-quoted, and raw) from [source], leaving whitespace so
/// identifier scans only see live code.
String stripDartCommentsAndStrings(String source) {
  final out = StringBuffer();
  var i = 0;
  while (i < source.length) {
    final c = source[i];
    final raw =
        c == 'r' &&
        i + 1 < source.length &&
        (source[i + 1] == "'" || source[i + 1] == '"') &&
        (i == 0 || !_identChar.hasMatch(source[i - 1]));
    if (raw || c == "'" || c == '"') {
      final start = raw ? i + 1 : i;
      final quote = source[start];
      final triple =
          start + 2 < source.length &&
          source[start + 1] == quote &&
          source[start + 2] == quote;
      final marker = quote * (triple ? 3 : 1);
      i = start + marker.length;
      while (i < source.length) {
        if (!raw && source[i] == r'\') {
          i += i + 1 < source.length ? 2 : 1;
          continue;
        }
        if (source.startsWith(marker, i)) {
          i += marker.length;
          break;
        }
        i++;
      }
      out.write(' ');
      continue;
    }
    if (c == '/' && i + 1 < source.length) {
      final next = source[i + 1];
      if (next == '/') {
        i += 2;
        while (i < source.length && source[i] != '\n') {
          i++;
        }
        continue;
      }
      if (next == '*') {
        i += 2;
        while (i + 1 < source.length &&
            !(source[i] == '*' && source[i + 1] == '/')) {
          i++;
        }
        i = i + 2 <= source.length ? i + 2 : source.length;
        out.write(' ');
        continue;
      }
    }
    out.write(c);
    i++;
  }
  return out.toString();
}
