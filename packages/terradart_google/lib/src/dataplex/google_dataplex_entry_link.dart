// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../dataplex/google_dataplex_entry.dart' show GoogleDataplexEntry;
import '../dataplex/google_dataplex_entry_group.dart'
    show GoogleDataplexEntryGroup;

/// Sensitive field paths for `google_dataplex_entry_link`.
const Set<String> _googleDataplexEntryLinkSensitive = <String>{};

/// Typed helper for the `aspects` block of
/// `google_dataplex_entry_link` (derived from provider schema).
@immutable
final class DataplexEntryLinkAspects {
  const DataplexEntryLinkAspects({
    required this.aspectKey,
    required this.aspect,
  });

  final TfArg<String> aspectKey;

  final DataplexEntryLinkAspect aspect;

  @internal
  Map<String, Object?> encode() => {
    'aspect_key': aspectKey.toTfJson(),
    'aspect': aspect.encode(),
  };
}

/// Typed helper for the `aspects.aspect` block of
/// `google_dataplex_entry_link` (derived from provider schema).
@immutable
final class DataplexEntryLinkAspect {
  const DataplexEntryLinkAspect({required this.data});

  final TfArg<String> data;

  @internal
  Map<String, Object?> encode() => {'data': data.toTfJson()};
}

/// Typed helper for the `entry_references` block of
/// `google_dataplex_entry_link` (derived from provider schema).
@immutable
final class DataplexEntryLinkEntryReferences {
  const DataplexEntryLinkEntryReferences({
    required this.name,
    this.path,
    this.type,
  });

  final RefTo<GoogleDataplexEntry> name;

  final TfArg<String>? path;

  final DataplexEntryLinkEntryReferencesType? type;

  @internal
  Map<String, Object?> encode() => {
    'name': name.encodeAs('name').toTfJson(),
    'path': ?path?.toTfJson(),
    'type': ?type?.toTfJson(),
  };
}

/// `type` — derived from the provider schema description.
extension type const DataplexEntryLinkEntryReferencesType._(TfArg<String> _)
    implements TfArg<String> {
  DataplexEntryLinkEntryReferencesType.variable(String name)
    : this._(TfArg.variable(name));
  DataplexEntryLinkEntryReferencesType.expression(String template)
    : this._(TfArg.expression(template));
  const DataplexEntryLinkEntryReferencesType.arg(TfArg<String> arg)
    : this._(arg);

  static const source = DataplexEntryLinkEntryReferencesType._(
    TfArgLiteral('SOURCE'),
  );
  static const target = DataplexEntryLinkEntryReferencesType._(
    TfArgLiteral('TARGET'),
  );

  static const List<DataplexEntryLinkEntryReferencesType> values = [
    source,
    target,
  ];
}

/// Factory wrapper for `google_dataplex_entry_link`.
///
/// EntryLink represents a link between two Entries.
final class GoogleDataplexEntryLink extends Resource {
  GoogleDataplexEntryLink(
    super.localName, {
    required RefTo<GoogleDataplexEntryGroup> entryGroupId,
    required TfArg<String> entryLinkId,
    required TfArg<String> entryLinkType,
    required TfArg<String> location,
    required List<DataplexEntryLinkEntryReferences> entryReferences,
    List<DataplexEntryLinkAspects>? aspects,
    TfArg<String>? deletionPolicy,
    TfArg<String>? project,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'entry_group_id': entryGroupId.encodeAs('entry_group_id'),
           'entry_link_id': entryLinkId,
           'entry_link_type': entryLinkType,
           'location': location,
           'entry_references': TfArg.literal([
             for (final e in entryReferences) e.encode(),
           ]),
           if (aspects != null)
             'aspects': TfArg.literal([for (final e in aspects) e.encode()]),
           'deletion_policy': ?deletionPolicy,
           'project': ?project,
         },
       );

  static const String tfType = 'google_dataplex_entry_link';

  @override
  Set<String> get sensitiveFields => _googleDataplexEntryLinkSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleDataplexEntryLink>`.
  RefTo<GoogleDataplexEntryLink> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `create_time` attribute.
  TfRef<String> get createTime => TfRef.attribute<String>(this, 'create_time');

  /// Reference to `update_time` attribute.
  TfRef<String> get updateTime => TfRef.attribute<String>(this, 'update_time');

  /// Reference to `deletion_policy` attribute.
  TfRef<String> get deletionPolicy =>
      TfRef.attribute<String>(this, 'deletion_policy');

  /// Reference to `entry_group_id` attribute.
  TfRef<String> get entryGroupId =>
      TfRef.attribute<String>(this, 'entry_group_id');

  /// Reference to `entry_link_id` attribute.
  TfRef<String> get entryLinkId =>
      TfRef.attribute<String>(this, 'entry_link_id');

  /// Reference to `entry_link_type` attribute.
  TfRef<String> get entryLinkType =>
      TfRef.attribute<String>(this, 'entry_link_type');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');
}
