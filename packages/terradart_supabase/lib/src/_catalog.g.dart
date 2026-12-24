// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/catalog.dart';

const List<CatalogEntry> terradartSupabaseCatalog = <CatalogEntry>[
  CatalogEntry(
    tfType: 'supabase_apikey',
    className: 'SupabaseApikey',
    barrel: 'project',
    kind: CatalogKind.resource,
    summary: 'Factory wrapper for `supabase_apikey`.',
    constructorParams: <String>[
      'localName',
      'description',
      'name',
      'projectRef',
      'type',
    ],
    nestedTypes: <String>['ApikeyType'],
    sensitiveFields: <String>['api_key'],
    docComment:
        'Factory wrapper for `supabase_apikey`.\n\nCreates and manages an API key for a Supabase project. Use a `secret` key in\nserver-side code, where it has elevated privileges and bypasses Row Level\nSecurity (RLS), and a `publishable` key in browsers and apps, where RLS\napplies. See [API keys](https://supabase.com/docs/guides/api/api-keys). This\nresource manages publishable and secret keys. To turn the legacy `anon` and\n`service_role` keys on or off, use `legacy_api_keys_enabled` on\n`supabase_project`.',
  ),
];
