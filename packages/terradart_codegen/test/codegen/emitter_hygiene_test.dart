import 'dart:io';

import 'package:terradart_codegen/src/codegen/barrels/barrel_emitter.dart';
import 'package:terradart_codegen/src/codegen/barrels/barrel_manifest.dart';
import 'package:terradart_codegen/src/codegen/catalog_metadata_emitter.dart';
import 'package:terradart_codegen/src/codegen/data_source_wrapper_emitter.dart';
import 'package:terradart_codegen/src/codegen/package_formatter.dart';
import 'package:terradart_codegen/src/codegen/references/resolved_reference.dart';
import 'package:terradart_codegen/src/codegen/wrapper_emitter.dart';
import 'package:terradart_codegen/src/codegen/wrapper_overrides/wrapper_override.dart';
import 'package:terradart_codegen/src/ir/attribute.dart';
import 'package:terradart_codegen/src/ir/constraints.dart';
import 'package:terradart_codegen/src/ir/nested_block.dart';
import 'package:terradart_codegen/src/ir/resource_def.dart';
import 'package:terradart_codegen/src/ir/type_def.dart';
import 'package:test/test.dart';

final _ignoreComment = RegExp(r'//\s*ignore(?:_for_file)?:');
final _directiveStart = RegExp(r'''^(import|export)\s+['"]([^'"]+)['"]''');
final _classHeader = RegExp(
  r'^(?:abstract\s+|base\s+|final\s+|interface\s+|sealed\s+|mixin\s+)*'
  r'(?:class|extension\s+type(?:\s+const)?)\s+([A-Z]\w*)',
);

/// Checks emitted Dart source for the three hygiene invariants enforced on all
/// `wrap`-generated code:
///
/// 1. No `// ignore:` or `// ignore_for_file:` suppression comments.
/// 2. Directives ordered per `directives_ordering`: imports before exports,
///    and within each kind `dart:` -> `package:` -> relative, sorted
///    alphabetically by URI.
/// 3. Constructors declared before any non-constructor member in every class
///    or extension type (`sort_constructors_first`).
List<String> emitterHygieneViolations(String label, String source) {
  final violations = <String>[];
  final lines = source.replaceAll('\r\n', '\n').split('\n');

  // 1. Ignore comments (skipping /// doc comments and string literals).
  for (var i = 0; i < lines.length; i++) {
    final comment = _lineCommentOutsideStrings(lines[i]);
    if (comment == null || comment.startsWith('///')) continue;
    if (_ignoreComment.hasMatch(comment)) {
      violations.add('$label:${i + 1}: emitted ignore comment: $comment');
    }
  }

  // 2. Directive ordering (`directives_ordering`).
  final imports = <({int line, int section, String uri})>[];
  final exports = <({int line, int section, String uri})>[];
  var sawExport = false;
  for (var i = 0; i < lines.length; i++) {
    final trimmed = lines[i].trimLeft();
    final match = _directiveStart.firstMatch(trimmed);
    if (match == null) continue;
    final kind = match.group(1)!;
    final uri = match.group(2)!;
    final section = uri.startsWith('dart:')
        ? 0
        : uri.startsWith('package:')
        ? 1
        : 2;
    if (kind == 'import') {
      if (sawExport) {
        violations.add(
          "$label:${i + 1}: import '$uri' appears after an export directive",
        );
      }
      imports.add((line: i + 1, section: section, uri: uri));
    } else {
      sawExport = true;
      exports.add((line: i + 1, section: section, uri: uri));
    }
  }
  void checkSectionOrder(
    String kind,
    List<({int line, int section, String uri})> items,
  ) {
    var maxSection = -1;
    String? maxSectionUri;
    final lastBySection = <int, String>{};
    for (final curr in items) {
      if (curr.section < maxSection) {
        violations.add(
          "$label:${curr.line}: $kind '${curr.uri}' must precede "
          "'$maxSectionUri' (directives_ordering)",
        );
      } else if (curr.section > maxSection) {
        maxSection = curr.section;
        maxSectionUri = curr.uri;
      }
      final prevInSection = lastBySection[curr.section];
      if (prevInSection != null && curr.uri.compareTo(prevInSection) < 0) {
        violations.add(
          "$label:${curr.line}: $kind '${curr.uri}' is not sorted after "
          "'$prevInSection' (directives_ordering)",
        );
      }
      lastBySection[curr.section] = curr.uri;
    }
  }

  checkSectionOrder('import', imports);
  checkSectionOrder('export', exports);

  // 3. Constructors before non-constructor members (`sort_constructors_first`).
  String? currentType;
  var braceDepth = 0;
  var sawNonConstructorMember = false;
  for (var i = 0; i < lines.length; i++) {
    final line = lines[i];
    final trimmed = line.trim();
    if (currentType == null) {
      final match = _classHeader.firstMatch(trimmed);
      if (match != null && line.contains('{')) {
        currentType = match.group(1)!;
        braceDepth = _braceDelta(line);
        sawNonConstructorMember = false;
        if (braceDepth <= 0) currentType = null;
      }
      continue;
    }

    if (braceDepth == 1 &&
        trimmed.isNotEmpty &&
        !trimmed.startsWith('//') &&
        !trimmed.startsWith('@') &&
        !trimmed.startsWith('}')) {
      final isCtor = _isConstructorStart(currentType, trimmed);
      if (isCtor) {
        if (sawNonConstructorMember) {
          violations.add(
            '$label:${i + 1}: constructor of $currentType appears after a '
            'non-constructor member (sort_constructors_first)',
          );
        }
      } else {
        sawNonConstructorMember = true;
      }
    }

    braceDepth += _braceDelta(line);
    if (braceDepth <= 0) {
      currentType = null;
      braceDepth = 0;
      sawNonConstructorMember = false;
    }
  }

  return violations;
}

String? _lineCommentOutsideStrings(String line) {
  String? quote;
  var escaped = false;
  for (var i = 0; i < line.length; i++) {
    final ch = line[i];
    if (quote != null) {
      if (escaped) {
        escaped = false;
      } else if (ch == r'\') {
        escaped = true;
      } else if (ch == quote) {
        quote = null;
      }
      continue;
    }
    if (ch == "'" || ch == '"') {
      quote = ch;
    } else if (ch == '/' && i + 1 < line.length && line[i + 1] == '/') {
      return line.substring(i).trim();
    }
  }
  return null;
}

int _braceDelta(String line) {
  final code = switch (_lineCommentOutsideStrings(line)) {
    final comment? => line.substring(0, line.length - comment.length),
    null => line,
  };
  var delta = 0;
  String? quote;
  var escaped = false;
  for (var i = 0; i < code.length; i++) {
    final ch = code[i];
    if (quote != null) {
      if (escaped) {
        escaped = false;
      } else if (ch == r'\') {
        escaped = true;
      } else if (ch == quote) {
        quote = null;
      }
      continue;
    }
    if (ch == "'" || ch == '"') {
      quote = ch;
    } else if (ch == '{') {
      delta++;
    } else if (ch == '}') {
      delta--;
    }
  }
  return delta;
}

bool _isConstructorStart(String typeName, String trimmed) {
  final escaped = RegExp.escape(typeName);
  return RegExp(
    '^(?:const\\s+)?(?:factory\\s+)?$escaped(?:\\.\\w+)?\\s*\\(',
  ).hasMatch(trimmed);
}

void main() {
  group('emitterHygieneViolations', () {
    test('catches ignore comments, unsorted directives, and fields before '
        'constructors', () {
      const bad = '''
import 'z.dart';
import 'package:terradart_core/terradart_core.dart';
import 'a.dart';

final class Foo extends Resource {
  static const String tfType = 'foo';

  Foo(super.localName) : super(terraformType: tfType, argMap: const {});

  RefTo<Foo> get ref => RefTo.read(this); // ignore: invalid_use_of_internal_member
}
''';
      final violations = emitterHygieneViolations('bad.dart', bad);
      expect(violations, hasLength(4));
      expect(violations[0], contains('emitted ignore comment'));
      expect(violations[1], contains('directives_ordering'));
      expect(violations[2], contains('directives_ordering'));
      expect(violations[3], contains('sort_constructors_first'));
    });

    test('passes clean Dart source and skips strings and doc comments', () {
      const good = '''
import 'dart:convert';

import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../a/alpha.dart';
import 'z_local.dart';

/// Doc mentioning // ignore: invalid_use_of_internal_member.
final class Good extends Resource {
  Good(super.localName) : super(terraformType: tfType, argMap: const {});

  static const String tfType = 'good';
  static const String marker = '// ignore: avoid_print';
}
''';
      expect(emitterHygieneViolations('good.dart', good), isEmpty);
    });
  });

  group('live emitters satisfy hygiene invariants', () {
    final formatter = packageFormatter('../terradart_google');
    const sampleDef = ResourceDef(
      terraformType: 'google_sample_widget',
      root: BlockDef(
        attributes: [
          Attribute(
            name: 'network',
            type: StringType(),
            constraints: Constraints(required: true),
          ),
          Attribute(
            name: 'project',
            type: StringType(),
            constraints: Constraints(optional: true),
          ),
          Attribute(
            name: 'id',
            type: StringType(),
            constraints: Constraints(computed: true),
          ),
        ],
      ),
    );

    test('WrapperEmitter emits no ignores, constructors first, and sorted '
        'directives', () {
      final emitter = WrapperEmitter(
        overrides: {
          'google_sample_widget': const WrapperOverride(
            kind: WrapperOverrideKind.resource,
            outputDir: 'sample',
            deriveClassDoc: true,
            deriveOutputGetters: true,
            extraImports: ["import 'z_helper.dart';"],
            prelude: '@immutable\nfinal class _Marker { const _Marker(); }\n',
          ),
        },
        references: {
          'google_sample_widget': {
            'network': const ResolvedReference(
              target: 'google_compute_network',
              className: 'GoogleComputeNetwork',
              outputDir: 'compute',
              attribute: 'self_link',
              list: false,
            ),
            'project': const ResolvedReference(
              target: 'google_project',
              className: 'GoogleProject',
              outputDir: 'project',
              package: 'terradart_google',
              attribute: 'project_id',
              list: false,
            ),
          },
        },
      );
      final formatted = formatter.format(
        emitter.emit(sampleDef, providerSource: 'hashicorp/google'),
      );
      expect(
        emitterHygieneViolations('WrapperEmitter', formatted),
        isEmpty,
        reason: formatted,
      );
    });

    test('DataSourceWrapperEmitter emits no ignores, constructors first, and '
        'sorted directives', () {
      final emitter = DataSourceWrapperEmitter(
        overrides: {
          'google_sample_widget': const WrapperOverride(
            kind: WrapperOverrideKind.dataSource,
            outputDir: 'data',
            deriveClassDoc: true,
            deriveOutputGetters: true,
            extraImports: ["import 'z_helper.dart';"],
            prelude: '@immutable\nfinal class _Marker { const _Marker(); }\n',
          ),
        },
        resourceDirs: const {'google_sample_widget': 'sample'},
        references: {
          'google_sample_widget': {
            'network': const ResolvedReference(
              target: 'google_compute_network',
              className: 'GoogleComputeNetwork',
              outputDir: 'compute',
              attribute: 'self_link',
              list: false,
            ),
            'project': const ResolvedReference(
              target: 'google_project',
              className: 'GoogleProject',
              outputDir: 'project',
              package: 'terradart_google',
              attribute: 'project_id',
              list: false,
            ),
          },
        },
      );
      final formatted = formatter.format(
        emitter.emit(sampleDef, providerSource: 'hashicorp/google'),
      );
      expect(
        emitterHygieneViolations('DataSourceWrapperEmitter', formatted),
        isEmpty,
        reason: formatted,
      );
    });

    test('buildBarrelFiles emits sorted exports with extraExports', () {
      const manifest = BarrelManifest(
        umbrellaDoc: '/// Umbrella.',
        umbrellaExtraExports: [
          "export 'provider.dart';",
          "export 'package:terradart_core/terradart_core.dart';",
        ],
        barrels: {
          'project': BarrelSpec(
            doc: '/// Project.',
            extraExports: [
              "export 'src/project/google_api.dart' show GoogleApi;",
            ],
          ),
        },
      );
      final files = buildBarrelFiles(
        entries: [
          CatalogEntryData(
            tfType: 'google_project_service',
            className: 'GoogleProjectService',
            barrel: 'project',
            kind: 'resource',
            summary: 's',
            constructorParams: const ['localName'],
            nestedTypes: const [],
            sensitiveFields: const [],
            docComment: 'd',
          ),
        ],
        manifest: manifest,
      );
      for (final MapEntry(key: name, value: src) in files.entries) {
        final formatted = formatter.format(src);
        expect(
          emitterHygieneViolations('barrel:$name', formatted),
          isEmpty,
          reason: formatted,
        );
      }
    });
  });

  test('all committed wrap golden files satisfy hygiene invariants', () {
    final goldens = <File>[
      ...Directory('test/golden').listSync().whereType<File>().where(
        (f) => f.path.endsWith('.factory.expected.dart.golden'),
      ),
      ...Directory('test/fixtures/wrap/expected_output')
          .listSync(recursive: true)
          .whereType<File>()
          .where((f) => f.path.endsWith('.dart.golden')),
    ]..sort((a, b) => a.path.compareTo(b.path));
    expect(goldens, isNotEmpty);

    final violations = <String>[];
    for (final file in goldens) {
      violations.addAll(
        emitterHygieneViolations(
          file.path.replaceAll(r'\', '/'),
          file.readAsStringSync(),
        ),
      );
    }
    expect(violations, isEmpty, reason: violations.join('\n'));
  });
}
