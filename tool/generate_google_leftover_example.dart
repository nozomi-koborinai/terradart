import 'leftover_example_generator.dart';

const googleLeftoverStack = LeftoverStackGenerator(
  slug: 'google_leftover',
  lane: 'google',
  dummies: 'google_leftover',
  providerLabel: 'Google Cloud',
  packageImport: 'package:terradart_google/terradart_google.dart',
  srcRoot: 'packages/terradart_google/lib/src',
  tfPrefix: 'google_',
  stackClassName: 'GoogleLeftoverStack',
  providerExpr:
      "const GoogleProvider(project: 'terradart-leftover', region: 'us-central1')",
  bindings: {'leftover', 'location'},
  bindingDecls: [
    "    const leftover = 'leftover';",
    "    const location = 'us-central1';",
  ],
  skipDataSources: true,
  skipCoveredExamples: true,
  filterByCatalog: true,
  fitBeforeType: true,
  typedMapLiterals: true,
  maxDepth: 20,
);
