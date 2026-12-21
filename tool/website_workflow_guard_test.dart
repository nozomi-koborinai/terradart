import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:test/test.dart';

import 'test_support.dart';

const _websiteWorkflowPath = '.github/workflows/website.yml';
const _providerSwitcherPath =
    'website/src/components/landing/ProviderSwitcher.astro';

final _rawImportPattern = RegExp(
  r'''import\s+[^;'"]+\s+from\s+['"]([^'"]+)\?raw['"]''',
);

/// Extracts repo-relative `examples/...` paths imported with `?raw` from
/// [source] located at repo-relative [sourcePath].
Set<String> extractRawImportedExamplePaths(
  String source, {
  required String sourcePath,
}) {
  final dir = p.posix.dirname(sourcePath.replaceAll(r'\', '/'));
  final paths = <String>{};
  for (final match in _rawImportPattern.allMatches(source)) {
    final target = match.group(1)!;
    final resolved = p.posix.normalize(p.posix.join(dir, target));
    if (resolved.startsWith('examples/')) {
      paths.add(resolved);
    }
  }
  return paths;
}

void main() {
  test(
    'extractRawImportedExamplePaths resolves relative ?raw example imports',
    () {
      const sample = '''
---
import CodeWindow from "./CodeWindow.astro";
import notes from "../../README.md?raw";
import pubsub from "../../../../examples/pubsub_quickstart/lib/main.dart?raw";
import lambda from '../../../../examples/aws_lambda_quickstart/lib/main.dart?raw';
---
''';
      expect(
        extractRawImportedExamplePaths(
          sample,
          sourcePath: _providerSwitcherPath,
        ),
        unorderedEquals([
          'examples/pubsub_quickstart/lib/main.dart',
          'examples/aws_lambda_quickstart/lib/main.dart',
        ]),
      );
    },
  );

  test(
    '$_websiteWorkflowPath includes examples/** and covers every raw-imported '
    'example in $_providerSwitcherPath',
    () {
      final astro = File(_providerSwitcherPath).readAsStringSync();
      final importedPaths = extractRawImportedExamplePaths(
        astro,
        sourcePath: _providerSwitcherPath,
      );
      expect(
        importedPaths,
        isNotEmpty,
        reason:
            'Expected $_providerSwitcherPath to raw-import quickstart examples',
      );
      for (final examplePath in importedPaths) {
        expect(
          File(examplePath).existsSync(),
          isTrue,
          reason:
              '$_providerSwitcherPath raw-imports missing file: $examplePath',
        );
      }

      final workflow = File(_websiteWorkflowPath).readAsStringSync();
      expect(
        workflowPathTriggerViolations(
          workflow,
          workflowPath: _websiteWorkflowPath,
          requiredPatterns: const ['examples/**'],
          requiredCoveredPaths: importedPaths,
        ),
        isEmpty,
      );
    },
  );
}
