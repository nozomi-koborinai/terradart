import 'leftover_example_generator.dart';

const azureLeftoverStack = LeftoverStackGenerator(
  slug: 'azure_leftover',
  lane: 'azure',
  providerLabel: 'Azure',
  packageImport: 'package:terradart_azure/terradart_azure.dart',
  srcRoot: 'packages/terradart_azure/lib/src',
  tfPrefix: 'azurerm_',
  stackClassName: 'AzureLeftoverStack',
  providerExpr: 'const AzureProvider()',
  bindings: {'location', 'resourceGroupName', 'leftover'},
  bindingDecls: [
    "    const leftover = 'leftover';",
    "    const location = 'eastus';",
    "    const resourceGroupName = 'leftover';",
  ],
  minListCount: {
    'AzurermNetappVolumeGroupOracle.volume': 2,
    'AzurermNetappVolumeGroupSapHana.volume': 2,
  },
  supportsSecretMap: true,
  extraParams: _azureExtraParams,
);

List<String> _azureExtraParams(LeftoverFactory f) {
  if (f.kind != LeftoverKind.data || f.requiredParams.isNotEmpty) {
    return const [];
  }
  final optional = {for (final p in f.optionalParams) p.name};
  final pick = ['name', 'id'].where(optional.contains).firstOrNull;
  return pick == null ? const [] : [pick];
}
