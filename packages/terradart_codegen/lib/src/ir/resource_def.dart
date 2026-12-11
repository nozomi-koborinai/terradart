import 'nested_block.dart';

/// One Terraform resource (or data source) schema.
final class ResourceDef {
  const ResourceDef({
    required this.terraformType,
    required this.root,
    this.description,
    this.deprecationMessage,
  });

  final String terraformType;
  final String? description;
  final String? deprecationMessage;
  final BlockDef root;
}
