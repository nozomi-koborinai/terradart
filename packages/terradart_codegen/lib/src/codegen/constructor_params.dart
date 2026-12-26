import '../ir/attribute.dart';
import '../ir/nested_block.dart';
import '../ir/resource_def.dart';
import '../ir/type_def.dart';

List<String> orderedConstructorParams(
  ResourceDef def,
  List<String>? paramOrder,
) {
  if (paramOrder != null) return List<String>.of(paramOrder);
  return _naturalOrderNames(def);
}

List<String> _naturalOrderNames(ResourceDef def) {
  final out = <String>[];
  for (final attr in def.root.attributes) {
    if (skipAttribute(attr)) continue;
    out.add(attr.name);
  }
  for (final nested in def.root.nestedBlocks) {
    if (skipNestedBlock(nested)) continue;
    out.add(nested.name);
  }
  return out;
}

// hashicorp/aws marks tags_all optional+computed, but it mirrors
// default_tags + tags and setting it produces a permanent plan diff.
bool skipAttribute(Attribute attr) {
  final isSyntheticId = attr.name == 'id' && !attr.constraints.required;
  return attr.constraints.computedOnly ||
      isSyntheticId ||
      attr.name == 'tags_all';
}

// Terraform SDKv2 injects an undescribed optional+computed string `id` into
// every data source schema, whereas Plugin Framework data sources (which use
// `nested_type` attributes) and explicit optional, described, or non-string
// `id` attributes are real lookup keys.
bool skipDataSourceAttribute(
  Attribute attr, {
  bool hasNestedAttributes = false,
}) {
  if (attr.constraints.computedOnly || attr.name == 'tags_all') return true;
  if (attr.name == 'id' && !attr.constraints.required) {
    if (!attr.constraints.optional) return true;
    final hasDescription = attr.description?.trim().isNotEmpty ?? false;
    return attr.constraints.computed &&
        attr.type is StringType &&
        !hasDescription &&
        !hasNestedAttributes;
  }
  return false;
}

List<String> orderedDataSourceConstructorParams(
  ResourceDef def,
  List<String>? paramOrder,
) {
  if (paramOrder != null) return List<String>.of(paramOrder);
  final hasNestedAttributes = def.root.hasNestedAttributes;
  final out = <String>[];
  for (final attr in def.root.attributes) {
    if (skipDataSourceAttribute(
      attr,
      hasNestedAttributes: hasNestedAttributes,
    )) {
      continue;
    }
    out.add(attr.name);
  }
  for (final nested in def.root.nestedBlocks) {
    if (skipNestedBlock(nested)) continue;
    out.add(nested.name);
  }
  return out;
}

bool skipNestedBlock(NestedBlockDef block) {
  return block.name == 'timeouts' || block.constraints.computedOnly;
}

bool nestedBlockIsObject(NestedBlockDef block) => switch (block.nesting) {
  NestingMode.single || NestingMode.group || NestingMode.map => true,
  NestingMode.list => block.maxItems == 1 && !block.singleInList,
  NestingMode.set => false,
};
