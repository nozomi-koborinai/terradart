// GENERATED FILE - DO NOT EDIT
// Regenerate with `terradart wrap --migrate-manifest <this file>` (lanes: tool/providers.yaml).
import '../migrate_manifest.dart';

/// The migration manifest of `terradart_supabase`: one [MigrateEntry] per curated factory.
const MigrateManifest supabaseMigrateManifest = MigrateManifest(
  package: 'terradart_supabase',
  entries: <MigrateEntry>[
    MigrateEntry(
      tfType: 'supabase_apikey',
      className: 'SupabaseApikey',
      barrel: 'project',
      kind: CatalogKind.resource,
      slots: <MigrateSlot>[
        MigrateSlot(
          tfName: 'description',
          dartName: 'description',
          kind: MigrateSlotKind.scalar,
          required: false,
          dartType: 'String',
        ),
        MigrateSlot(
          tfName: 'name',
          dartName: 'name',
          kind: MigrateSlotKind.scalar,
          required: true,
          dartType: 'String',
        ),
        MigrateSlot(
          tfName: 'project_ref',
          dartName: 'projectRef',
          kind: MigrateSlotKind.scalar,
          required: true,
          dartType: 'String',
        ),
        MigrateSlot(
          tfName: 'type',
          dartName: 'type',
          kind: MigrateSlotKind.enumValue,
          required: false,
          dartType: 'ApikeyType',
        ),
      ],
      getters: <MigrateGetter>[
        MigrateGetter(tfName: 'name', dartName: 'name', dartType: 'String'),
        MigrateGetter(tfName: 'id', dartName: 'id', dartType: 'String'),
        MigrateGetter(
          tfName: 'api_key',
          dartName: 'apiKey',
          dartType: 'String',
        ),
        MigrateGetter(
          tfName: 'description',
          dartName: 'description',
          dartType: 'String',
        ),
        MigrateGetter(
          tfName: 'project_ref',
          dartName: 'projectRef',
          dartType: 'String',
        ),
        MigrateGetter(tfName: 'type', dartName: 'type', dartType: 'String'),
      ],
    ),
  ],
  helpers: <String, MigrateHelper>{},
  enums: <String, MigrateEnum>{
    'ApikeyType': MigrateEnum(
      name: 'ApikeyType',
      members: <String, String>{
        'secret': 'secret',
        'publishable': 'publishable',
      },
    ),
  },
  caseInsensitiveEnums: true,
);
