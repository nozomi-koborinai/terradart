// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../project/google_resource_manager_boundary.dart'
    show GoogleResourceManagerBoundary;

/// Sensitive field paths for `google_resource_manager_capability_config`.
const Set<String> _googleResourceManagerCapabilityConfigSensitive = <String>{};

/// Resource Manager Capability Config enum for `types`.
extension type const ResourceManagerCapabilityConfigTypes._(TfArg<String> _)
    implements TfArg<String> {
  ResourceManagerCapabilityConfigTypes.variable(String name)
    : this._(TfArg.variable(name));
  ResourceManagerCapabilityConfigTypes.expression(String template)
    : this._(TfArg.expression(template));
  const ResourceManagerCapabilityConfigTypes.arg(TfArg<String> arg)
    : this._(arg);
  ResourceManagerCapabilityConfigTypes.allOf(TfArg<List<String>> whole)
    : this._(TfArgAll(whole));

  static const appManagement = ResourceManagerCapabilityConfigTypes._(
    TfArgLiteral('APP_MANAGEMENT'),
  );
  static const agentManagement = ResourceManagerCapabilityConfigTypes._(
    TfArgLiteral('AGENT_MANAGEMENT'),
  );

  static const List<ResourceManagerCapabilityConfigTypes> values = [
    appManagement,
    agentManagement,
  ];
}

/// Factory wrapper for `google_resource_manager_capability_config`.
///
/// Capability configs define the enabled capabilities and their scope of
/// enforcement for folders, organizations, or projects within the resource
/// hierarchy.
///
/// Without [managementProject], Google creates a management project.
/// Terraform does not manage that project.
final class GoogleResourceManagerCapabilityConfig extends Resource {
  GoogleResourceManagerCapabilityConfig(
    super.localName, {
    required TfArg<String> capabilityConfigId,
    required TfArg<String> parent,
    required List<ResourceManagerCapabilityConfigTypes> types,
    List<RefTo<GoogleResourceManagerBoundary>>? boundaries,
    TfArg<String>? managementProject,
    TfArg<String>? displayName,
    TfArg<String>? deletionPolicy,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'capability_config_id': capabilityConfigId,
           'parent': parent,
           'types': types.encode(),
           'boundaries': ?boundaries?.encodeAs('name'),
           'management_project': ?managementProject,
           'display_name': ?displayName,
           'deletion_policy': ?deletionPolicy,
         },
       );

  static const String tfType = 'google_resource_manager_capability_config';

  @override
  Set<String> get sensitiveFields =>
      _googleResourceManagerCapabilityConfigSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleResourceManagerCapabilityConfig>`.
  RefTo<GoogleResourceManagerCapabilityConfig> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `create_time` attribute.
  TfRef<String> get createTime => TfRef.attribute<String>(this, 'create_time');

  /// Reference to `etag` attribute.
  TfRef<String> get etag => TfRef.attribute<String>(this, 'etag');

  /// Reference to `state` attribute.
  TfRef<String> get state => TfRef.attribute<String>(this, 'state');

  /// Reference to `update_time` attribute.
  TfRef<String> get updateTime => TfRef.attribute<String>(this, 'update_time');

  /// Reference to `boundaries` attribute.
  TfRef<List<String>> get boundaries =>
      TfRef.attribute<List<String>>(this, 'boundaries');

  /// Reference to `capability_config_id` attribute.
  TfRef<String> get capabilityConfigId =>
      TfRef.attribute<String>(this, 'capability_config_id');

  /// Reference to `deletion_policy` attribute.
  TfRef<String> get deletionPolicy =>
      TfRef.attribute<String>(this, 'deletion_policy');

  /// Reference to `display_name` attribute.
  TfRef<String> get displayName =>
      TfRef.attribute<String>(this, 'display_name');

  /// Reference to `management_project` attribute.
  TfRef<String> get managementProject =>
      TfRef.attribute<String>(this, 'management_project');

  /// Reference to `parent` attribute.
  TfRef<String> get parent => TfRef.attribute<String>(this, 'parent');

  /// Reference to `types` attribute.
  TfRef<List<String>> get types => TfRef.attribute<List<String>>(this, 'types');
}
