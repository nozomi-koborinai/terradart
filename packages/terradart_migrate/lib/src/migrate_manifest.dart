import 'package:terradart_core/catalog.dart' show CatalogKind;

export 'package:terradart_core/catalog.dart' show CatalogKind;

/// How one constructor parameter of a curated factory — or one field of a
/// nested helper class — accepts its value.
///
/// A migration manifest (one per provider package, generated into
/// `lib/src/manifest/`) is the machine-readable recipe `terradart migrate`
/// follows to construct a curated factory from Terraform JSON values. Each [MigrateSlot] tells the
/// migrator which Dart expression shape a Terraform argument maps to.
///
/// The member docs below spell `Map<String; String>` with a semicolon on
/// purpose: the Gate 8 enum scanner splits enum bodies on commas before it
/// drops doc lines, so a comma inside a member doc would read as a member.
enum MigrateSlotKind {
  /// A `TfArg<T>` (or bare `T` when [MigrateSlot.wrapped] is false) scalar
  /// or collection payload. [MigrateSlot.dartType] is `T`: `String` /
  /// `int` / `num` / `bool` / `List<String>` / `Map<String; String>` ...
  scalar,

  /// An enum payload. [MigrateSlot.dartType] names the enum;
  /// [MigrateManifest.enums] maps each raw Terraform value to its member.
  enumValue,

  /// A `RefTo<C>` reference to another resource (a `List<RefTo<C>>`
  /// when [MigrateSlot.repeated]). [MigrateSlot.dartType] is the target
  /// class `C` and [MigrateSlot.attribute] the attribute the slot emits.
  reference,

  /// An `IamPrincipal` (a `List<IamPrincipal>` when
  /// [MigrateSlot.repeated]): who an IAM grant is for.
  principal,

  /// A typed nested helper class passed bare (never `TfArg`-wrapped).
  /// [MigrateSlot.helper] names it; [MigrateManifest.helpers] holds its
  /// own slots.
  helper,

  /// A sealed exactly-one-of choice. [MigrateSlot.variants] maps each
  /// Terraform block key to the helper class that encodes it.
  sealed,

  /// An opaque `TfArg<Map<String; dynamic>>` or
  /// `TfArg<List<Map<String; dynamic>>>` passthrough for a nested block that
  /// has no typed helper yet. [MigrateSlot.dartType] is the payload type.
  passthrough,

  /// Not machine-derivable. [MigrateSlot.reason] says why; a migrator must
  /// keep any resource that sets this slot in Terraform.
  manual,
}

/// One constructor parameter of a curated factory, or one constructor
/// parameter of a nested helper class.
final class MigrateSlot {
  /// Creates the recipe for the Dart parameter [dartName].
  const MigrateSlot({
    required this.tfName,
    required this.dartName,
    required this.kind,
    required this.required,
    this.repeated = false,
    this.keyed = false,
    this.wrapped = true,
    this.positional = false,
    this.merged = false,
    this.dartType,
    this.helper,
    this.variants,
    this.attribute,
    this.defaultsFrom,
    this.reason,
  });

  /// Terraform argument / block name this slot encodes to, relative to the
  /// block that holds the enclosing factory's arguments or the enclosing
  /// helper's payload. A dotted path (`google_maps_config.plot_mode`) when
  /// the helper's `encode()` nests the entry inside an inline map literal.
  /// Empty for a [merged] slot.
  final String tfName;

  /// Dart parameter name (`ackDeadlineSeconds`, `pushConfig`, ...).
  final String dartName;

  /// How the parameter's value maps to Terraform.
  final MigrateSlotKind kind;

  /// Whether the Dart parameter is `required`.
  final bool required;

  /// Whether the Dart parameter is a `List<...>` of the element described by
  /// [kind] (a repeated nested block, or a list of enum members), or a list
  /// of references for a [MigrateSlotKind.reference].
  final bool repeated;

  /// Whether the Dart parameter is a `Map<String, ...>` of the helper
  /// described by [kind] — a `nesting_mode: map` block whose Terraform value
  /// is an object of blocks keyed by name. Never combined with [repeated].
  final bool keyed;

  /// Whether a [MigrateSlotKind.scalar] element is `TfArg`-wrapped (the
  /// norm) or a bare Dart value (a curator-flagged exception). An enum, a
  /// reference and a principal are arguments themselves, so a single slot of
  /// those kinds is wrapped; a [repeated] one is not, as its parameter is a
  /// plain `List`. For a [MigrateSlotKind.passthrough] payload: whether the
  /// parameter is `TfArg<Map<...>>` (an IAM `condition`) or a bare `Map` /
  /// `List` (`advancedExtra` on a hand-written helper, spread into the block)
  /// — the emitter writes `TfArg.literal(...)` only for the former.
  final bool wrapped;

  /// Whether the parameter is positional rather than named (rare; only a
  /// handful of hand-written helper classes).
  final bool positional;

  /// Whether the value's encoding lands in the enclosing block instead of
  /// under a key of its own — a `...source.encode()` field, or a virtual
  /// `<slot>.blockKey:` custom slot. A merged [MigrateSlotKind.helper]
  /// contributes its own slots' keys at this level, a merged
  /// [MigrateSlotKind.sealed] contributes the chosen variant's key (see
  /// [variants]), and a merged [MigrateSlotKind.passthrough] map takes any
  /// keys no other slot claims. [tfName] is empty for a merged slot.
  final bool merged;

  /// Scalar payload type, enum name, or passthrough payload type.
  final String? dartType;

  /// Helper class name for [MigrateSlotKind.helper].
  final String? helper;

  /// Terraform block key → helper class name for [MigrateSlotKind.sealed].
  ///
  /// A migrator looks for exactly one of these keys at the *candidate
  /// level* — the block under [tfName], or the enclosing level itself when
  /// the slot is [merged] (a virtual `<slot>.blockKey:` slot, or a
  /// `...source.encode()` field). Having picked the variant, it reads the
  /// variant's slots either from the candidate level, when the variant's
  /// own `encode()` wrote the key — visible as a slot whose [tfName] is the
  /// key or starts with `<key>.` — or otherwise from the block under the
  /// key, which the parent's argMap put there.
  final Map<String, String>? variants;

  /// The target attribute a [MigrateSlotKind.reference] slot emits for a
  /// reference that is not pinned (`id`, `self_link`, `arn`).
  final String? attribute;

  /// For a key a parent reference fills when the caller sets none
  /// (`location`, `project`): the [dartName] of that reference slot. A
  /// migrator leaves the argument out when the source reads the same
  /// attribute of the block the reference names.
  final String? defaultsFrom;

  /// Why the slot is [MigrateSlotKind.manual].
  final String? reason;
}

/// A nested helper class (`PubsubSubscriptionPushConfig`,
/// `CloudSchedulerJobPubsubTarget`, ...): its constructor slots and, when
/// its Terraform encoding could not be derived, the reason.
final class MigrateHelper {
  /// Creates the recipe for helper class [className].
  const MigrateHelper({
    required this.className,
    required this.slots,
    this.shorthand,
    this.reason,
  });

  /// The helper's Dart class name.
  final String className;

  /// For a sealed variant: the factory constructor on its sealed type that
  /// builds it, so a migrator writes the dot shorthand `.<shorthand>(...)`
  /// instead of naming the class. Null for a plain helper, and for a
  /// hand-written variant its sealed type declares no factory for.
  final String? shorthand;

  /// Constructor parameters in declaration order. Each slot's
  /// [MigrateSlot.tfName] is relative to the map this class's `encode()`
  /// returns; a self-wrapping variant (`{ 'weekly_schedule': { ...fields }
  /// }`) therefore carries `weekly_schedule.`-prefixed paths.
  final List<MigrateSlot> slots;

  /// Non-null when the class encodes its fields in a way the generator could
  /// not map back to Terraform keys (a spread-merged sealed field, a dynamic
  /// key, ...). A migrator must treat such a helper as manual.
  final String? reason;
}

/// One output-attribute getter on a factory (`name`, `id`, `selfLink`).
final class MigrateGetter {
  /// Creates the recipe for the getter [dartName].
  const MigrateGetter({
    required this.tfName,
    required this.dartName,
    required this.dartType,
  });

  /// Terraform attribute the getter references.
  final String tfName;

  /// Dart getter name.
  final String dartName;

  /// `T` of the getter's `TfRef<T>`.
  final String dartType;
}

/// An enum and its raw-value → member-name map.
final class MigrateEnum {
  /// Creates the recipe for the enum [name].
  const MigrateEnum({required this.name, required this.members});

  /// The enum's Dart type name.
  final String name;

  /// Raw Terraform value (`'PROTOCOL_BUFFER'`) → Dart member (`protocolBuffer`).
  final Map<String, String> members;
}

/// The migration recipe for one curated factory.
final class MigrateEntry {
  /// Creates the recipe for the factory [className] of [tfType].
  const MigrateEntry({
    required this.tfType,
    required this.className,
    required this.barrel,
    required this.kind,
    required this.slots,
    required this.getters,
    this.principal = false,
    this.sensitiveFields = const [],
  });

  /// Terraform type string, e.g. `google_pubsub_topic`.
  final String tfType;

  /// Dart wrapper class name, e.g. `GooglePubsubTopic`.
  final String className;

  /// The barrel file stem under `lib/` that exports [className] — `pubsub`,
  /// `cloud_sql` — so a Stack imports `package:<package>/<barrel>.dart`.
  /// The catalog's `barrel` is the override's outputDir instead; the two
  /// differ where `barrels.yaml` renames the file (`sql` → `cloud_sql`).
  final String barrel;

  /// Resource vs data source.
  final CatalogKind kind;

  /// Constructor parameters in declared order, excluding the universal
  /// `localName` / `lifecycle` / `dependsOn` bookends.
  final List<MigrateSlot> slots;

  /// Output-attribute getters, keyed by Terraform attribute in [MigrateGetter].
  final List<MigrateGetter> getters;

  /// Whether the wrapper has a `principal` getter, the `IamPrincipal` its
  /// `member` attribute reads.
  final bool principal;

  /// Sensitive field paths (dotted) of [tfType], the same list the
  /// catalog's `CatalogEntry.sensitiveFields` holds. A migrator never copies
  /// a literal at one of these paths into Dart.
  final List<String> sensitiveFields;
}

/// The whole manifest of one provider package: one [MigrateEntry] per
/// curated factory plus the package-wide helper and enum tables the entries
/// refer to by name.
///
/// This type is **hand-written**; only the `<package>MigrateManifest` values
/// in the generated `lib/src/manifest/*.g.dart` files are produced by
/// `terradart wrap --migrate-manifest`. Edit this type by hand; never
/// hand-edit a generated value. A generated manifest holds its content
/// encoded and decodes it the first time [entries], [helpers], [enums] or
/// [caseInsensitiveEnums] is read, or [entryFor] finds an entry.
final class MigrateManifest {
  /// Creates the manifest of [package].
  const MigrateManifest({
    required this.package,
    required this.entries,
    required this.helpers,
    required this.enums,
    this.caseInsensitiveEnums = false,
  });

  /// The Dart package whose curated factories this manifest describes
  /// (`terradart_google`, `terradart_google_beta`, ...); the package a
  /// migrated Stack imports the factories from.
  final String package;

  /// Sorted by [MigrateEntry.tfType], a resource before its data-source twin.
  final List<MigrateEntry> entries;

  /// Helper class name → recipe. Helper names are unique per package.
  final Map<String, MigrateHelper> helpers;

  /// Enum name → raw-value map. Enum names are unique per package.
  final Map<String, MigrateEnum> enums;

  /// Whether the provider matches enum values without regard to case (its
  /// validators are `OneOfCaseInsensitive`), so a raw value that differs
  /// from exactly one member only in case still names that member.
  final bool caseInsensitiveEnums;

  /// The entry for a Terraform type of the given kind, if curated.
  MigrateEntry? entryFor(String tfType, CatalogKind kind) {
    for (final e in entries) {
      if (e.tfType == tfType && e.kind == kind) return e;
    }
    return null;
  }
}

/// A [MigrateManifest] of [package] whose content [decode] supplies on first
/// use. [mayHold] answers, before that, whether an entry for a Terraform
/// type can exist, so a lookup that misses every earlier manifest of a
/// lookup chain decodes none of them.
///
/// Not part of the public API: `migrate_manifest_decoder.dart` calls it.
MigrateManifest deferredMigrateManifest(
  String package,
  MigrateManifest Function() decode,
  bool Function(String tfType) mayHold,
) => _DeferredManifest(package, decode, mayHold);

final class _DeferredManifest extends MigrateManifest {
  _DeferredManifest(String package, this._decode, this._mayHold)
    : super(
        package: package,
        entries: const [],
        helpers: const {},
        enums: const {},
      );

  MigrateManifest Function()? _decode;
  bool Function(String tfType)? _mayHold;
  MigrateManifest? _content;
  final _resources = <String, MigrateEntry>{};
  final _dataSources = <String, MigrateEntry>{};

  MigrateManifest get _decoded => _content ?? _load();

  MigrateManifest _load() {
    final content = _decode!();
    for (final e in content.entries) {
      final index = e.kind == CatalogKind.resource ? _resources : _dataSources;
      index[e.tfType] ??= e;
    }
    _decode = null;
    _mayHold = null;
    return _content = content;
  }

  @override
  List<MigrateEntry> get entries => _decoded.entries;

  @override
  Map<String, MigrateHelper> get helpers => _decoded.helpers;

  @override
  Map<String, MigrateEnum> get enums => _decoded.enums;

  @override
  bool get caseInsensitiveEnums => _decoded.caseInsensitiveEnums;

  @override
  MigrateEntry? entryFor(String tfType, CatalogKind kind) {
    if (_content == null) {
      if (!_mayHold!(tfType)) return null;
      _load();
    }
    return (kind == CatalogKind.resource ? _resources : _dataSources)[tfType];
  }
}
