import 'dart:io';

import 'package:terradart_supabase/catalog.dart';
import 'package:terradart_supabase/project.dart';
import 'package:terradart_supabase/provider.dart';
import 'package:test/test.dart';

import '../../terradart_core/test/helpers/provider_synth_helpers.dart';

final class _TestStack extends Stack {
  _TestStack()
    : super(
        providers: [
          const SupabaseProvider(endpoint: 'https://api.supabase.example'),
        ],
      ) {
    add(
      SupabaseApikey(
        'server',
        name: const .literal('server'),
        projectRef: const .literal('abcdefghijklmnopqrst'),
        type: .secret,
      ),
    );
  }
}

final class _BareStack extends Stack {
  _BareStack() : super(providers: [const SupabaseProvider()]);
}

final _fixtureDir = providerFixtureDir('source_supabase');

void main() {
  test('synths the exact provider pin and an API key', () {
    final json = _TestStack().synth().tfJson;

    final requiredProviders =
        ((json['terraform'] as Map<String, dynamic>)['required_providers']
                as Map<String, dynamic>)['supabase']
            as Map<String, dynamic>;
    expect(requiredProviders['source'], 'supabase/supabase');
    expect(
      requiredProviders['version'],
      File('$_fixtureDir/provider_version.txt').readAsStringSync().trim(),
    );

    final apikey =
        ((json['resource'] as Map<String, dynamic>)['supabase_apikey']
                as Map<String, dynamic>)['server']
            as Map<String, dynamic>;
    expect(apikey, {
      'name': 'server',
      'project_ref': 'abcdefghijklmnopqrst',
      'type': 'secret',
    });
  });

  test('catalog lists every resource and data source in the fixture', () {
    final schema = providerFixtureSchema(_fixtureDir);
    expect(
      catalogTypes(terradartSupabaseCatalog, CatalogKind.resource),
      (schema['resource_schemas'] as Map).keys.toSet(),
    );
    expect(
      catalogTypes(terradartSupabaseCatalog, CatalogKind.dataSource),
      ((schema['data_source_schemas'] as Map?) ?? const {}).keys.toSet(),
    );
  });

  test('the provider block carries the endpoint and no access token', () {
    expect(providerBlockOf(_TestStack(), 'supabase'), {
      'endpoint': 'https://api.supabase.example',
    });
  });

  test('an omitted endpoint is left to the provider', () {
    final json = _BareStack().synth().tfJson;
    expect(jsonKeysDeep(json['provider']), isNot(contains('endpoint')));
  });
}
