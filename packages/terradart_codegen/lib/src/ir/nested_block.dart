import 'attribute.dart';
import 'constraints.dart';

/// The key that `applyBlockLimits` sets on the schema body of a
/// [NestedBlockDef.singleInList] block.
const singleInListKey = 'single_in_list';

/// Terraform nesting modes. `single` corresponds to schema-json's
/// `nesting_mode: "single"`, etc.
enum NestingMode { single, list, set, map, group }

/// One nested block ("schema_settings { ... }") attached to a parent block.
final class NestedBlockDef {
  const NestedBlockDef({
    required this.name,
    required this.nesting,
    required this.block,
    required this.constraints,
    this.minItems,
    this.maxItems,
    this.singleInList = false,
    this.description,
    this.isNestedAttribute = false,
  });

  final String name;
  final NestingMode nesting;
  final int? minItems;
  final int? maxItems;

  /// True when only a provider validator limits this list or set to one
  /// block, so it synthesizes as a one-element list.
  final bool singleInList;
  final BlockDef block;
  final Constraints constraints;
  final String? description;

  /// True when normalized from a Plugin Framework `nested_type` attribute
  /// rather than an SDKv2 `block_types` block.
  final bool isNestedAttribute;
}

/// A block (root of a resource, or contents of a nested block).
final class BlockDef {
  const BlockDef({
    this.attributes = const [],
    this.nestedBlocks = const [],
    this.description,
  });

  final List<Attribute> attributes;
  final List<NestedBlockDef> nestedBlocks;
  final String? description;

  /// True when this block (or any nested block inside it) declares a Plugin
  /// Framework `nested_type` attribute.
  bool get hasNestedAttributes => nestedBlocks.any(
    (b) => b.isNestedAttribute || b.block.hasNestedAttributes,
  );
}
