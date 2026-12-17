import 'leftover_example_generator.dart';

const _preferZoneId = {'DataCloudflareRuleset', 'DataCloudflareRulesets'};

// Cloudflare provider treats scope id as the lookup and rejects combining it with filter.
const _scopeIsLookup = {'DataCloudflareAccount', 'DataCloudflareZone'};

// Cloudflare provider validation requires one of these optional slots despite the schema leaving them optional.
const _optionalExtras = <String, List<String>>{
  'CloudflareCustomSsl': ['customCsrId'],
  'CloudflareWorkersScript': ['content'],
  'CloudflareZeroTrustCasbIntegration': ['anthropic'],
};

const cloudflareLeftoverStack = LeftoverStackGenerator(
  slug: 'cloudflare_leftover',
  lane: 'cloudflare',
  providerLabel: 'Cloudflare',
  packageImport: 'package:terradart_cloudflare/terradart_cloudflare.dart',
  srcRoot: 'packages/terradart_cloudflare/lib/src',
  tfPrefix: 'cloudflare_',
  stackClassName: 'CloudflareLeftoverStack',
  providerExpr: 'const CloudflareProvider()',
  bindings: {'accountId', 'zoneId', 'leftover'},
  bindingDecls: [
    "    const leftover = 'leftover';",
    "    const accountId = '00000000000000000000000000000001';",
    "    const zoneId = '00000000000000000000000000000002';",
  ],
  skipResourceTypes: {'cloudflare_zone', 'cloudflare_dns_record'},
  skipDataTypes: {'cloudflare_firewall_rule'},
  sealedMember: {'RulesetScope': 'zoneId'},
  extraParams: _cloudflareExtraParams,
);

List<String> _cloudflareExtraParams(LeftoverFactory f) {
  final requiredNames = {for (final p in f.requiredParams) p.name};
  final optional = {for (final p in f.optionalParams) p.name};
  final out = <String>[];
  void add(String name) {
    if (requiredNames.contains(name) || !optional.contains(name)) return;
    if (!out.contains(name)) out.add(name);
  }

  if (_preferZoneId.contains(f.className)) {
    add('zoneId');
  } else {
    add('accountId');
    if (!optional.contains('accountId')) add('zoneId');
  }
  add('id');
  // cloudflare_image requires file XOR url in provider validation.
  if (optional.contains('file') && optional.contains('url')) {
    add('url');
  }
  var addedLookupId = out.contains('id') || requiredNames.contains('id');
  if (f.kind == LeftoverKind.data && !addedLookupId) {
    for (final p in f.optionalParams) {
      final name = p.name;
      if (name == 'accountId' || name == 'zoneId' || name == 'id') continue;
      if (name == 'filter' || name == 'maxItems') continue;
      if (name.endsWith('Id') ||
          name.endsWith('Identifier') ||
          name == 'sitekey' ||
          name == 'scriptName' ||
          name == 'workflowName') {
        add(name);
        addedLookupId = true;
        break;
      }
    }
  }
  if (!addedLookupId && !_scopeIsLookup.contains(f.className)) add('filter');
  if (optional.contains('roles') && !requiredNames.contains('roles')) {
    add('roles');
  }
  for (final name in _optionalExtras[f.className] ?? const <String>[]) {
    if (!optional.contains(name) && !requiredNames.contains(name)) {
      throw StateError('_optionalExtras: ${f.className} has no slot $name');
    }
    add(name);
  }
  return out;
}
