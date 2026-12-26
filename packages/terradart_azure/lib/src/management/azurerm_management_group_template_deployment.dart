// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../management/azurerm_management_group.dart'
    show AzurermManagementGroup;

/// Sensitive field paths for `azurerm_management_group_template_deployment`.
const Set<String> _azurermManagementGroupTemplateDeploymentSensitive =
    <String>{};

/// Management Group Template Deployment Debug enum for `debug_level`.
extension type const ManagementGroupTemplateDeploymentDebugLevel._(
  TfArg<String> _
)
    implements TfArg<String> {
  ManagementGroupTemplateDeploymentDebugLevel.variable(String name)
    : this._(TfArg.variable(name));
  ManagementGroupTemplateDeploymentDebugLevel.expression(String template)
    : this._(TfArg.expression(template));
  const ManagementGroupTemplateDeploymentDebugLevel.arg(TfArg<String> arg)
    : this._(arg);

  static const none = ManagementGroupTemplateDeploymentDebugLevel._(
    TfArgLiteral('none'),
  );
  static const requestContent = ManagementGroupTemplateDeploymentDebugLevel._(
    TfArgLiteral('requestContent'),
  );
  static const responseContent = ManagementGroupTemplateDeploymentDebugLevel._(
    TfArgLiteral('responseContent'),
  );
  static const requestContentResponseContent =
      ManagementGroupTemplateDeploymentDebugLevel._(
        TfArgLiteral('requestContent, responseContent'),
      );

  static const List<ManagementGroupTemplateDeploymentDebugLevel> values = [
    none,
    requestContent,
    responseContent,
    requestContentResponseContent,
  ];
}

/// Exactly one of `template_content`, `template_spec_version_id` on `azurerm_management_group_template_deployment`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.templateContent(...)`.
sealed class ManagementGroupTemplateDeploymentTemplate {
  const ManagementGroupTemplateDeploymentTemplate();

  /// Sets `template_content`.
  const factory ManagementGroupTemplateDeploymentTemplate.templateContent(
    TfArg<String> templateContent,
  ) = ManagementGroupTemplateDeploymentTemplateContent;

  /// Sets `template_spec_version_id`.
  const factory ManagementGroupTemplateDeploymentTemplate.templateSpecVersionId(
    TfArg<String> templateSpecVersionId,
  ) = ManagementGroupTemplateDeploymentTemplateSpecVersionId;

  /// The Terraform argument this choice sets.
  @internal
  String get blockKey;

  @internal
  Map<String, Object?> encode();

  /// The resource arguments behind [encode], as the caller's
  /// [TfArg]s.
  @internal
  Map<String, TfArg<Object?>> get argMap;
}

/// The [ManagementGroupTemplateDeploymentTemplate.templateContent] choice: sets `template_content`.
final class ManagementGroupTemplateDeploymentTemplateContent
    extends ManagementGroupTemplateDeploymentTemplate {
  const ManagementGroupTemplateDeploymentTemplateContent(this.templateContent);

  final TfArg<String> templateContent;

  @internal
  @override
  String get blockKey => 'template_content';

  @internal
  @override
  Map<String, Object?> encode() => {
    'template_content': templateContent.toTfJson(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'template_content': templateContent,
  };
}

/// The [ManagementGroupTemplateDeploymentTemplate.templateSpecVersionId] choice: sets `template_spec_version_id`.
final class ManagementGroupTemplateDeploymentTemplateSpecVersionId
    extends ManagementGroupTemplateDeploymentTemplate {
  const ManagementGroupTemplateDeploymentTemplateSpecVersionId(
    this.templateSpecVersionId,
  );

  final TfArg<String> templateSpecVersionId;

  @internal
  @override
  String get blockKey => 'template_spec_version_id';

  @internal
  @override
  Map<String, Object?> encode() => {
    'template_spec_version_id': templateSpecVersionId.toTfJson(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'template_spec_version_id': templateSpecVersionId,
  };
}

/// Factory wrapper for `azurerm_management_group_template_deployment`.
///
/// Manages a Template Deployment at a Management Group Scope.
final class AzurermManagementGroupTemplateDeployment extends Resource {
  AzurermManagementGroupTemplateDeployment(
    super.localName, {
    ManagementGroupTemplateDeploymentDebugLevel? debugLevel,
    required TfArg<String> location,
    required RefTo<AzurermManagementGroup> managementGroupId,
    required TfArg<String> name,
    TfArg<String>? parametersContent,
    TfArg<Map<String, String>>? tags,
    required ManagementGroupTemplateDeploymentTemplate template,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'debug_level': ?debugLevel,
           'location': location,
           'management_group_id': managementGroupId.encodeAs('id'),
           'name': name,
           'parameters_content': ?parametersContent,
           'tags': ?tags,
           ...template.argMap,
         },
       );

  static const String tfType = 'azurerm_management_group_template_deployment';

  @override
  Set<String> get sensitiveFields =>
      _azurermManagementGroupTemplateDeploymentSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermManagementGroupTemplateDeployment>`.
  RefTo<AzurermManagementGroupTemplateDeployment> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `output_content` attribute.
  TfRef<String> get outputContent =>
      TfRef.attribute<String>(this, 'output_content');

  /// Reference to `debug_level` attribute.
  TfRef<String> get debugLevel => TfRef.attribute<String>(this, 'debug_level');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `management_group_id` attribute.
  TfRef<String> get managementGroupId =>
      TfRef.attribute<String>(this, 'management_group_id');

  /// Reference to `parameters_content` attribute.
  TfRef<String> get parametersContent =>
      TfRef.attribute<String>(this, 'parameters_content');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');

  /// Reference to `template_content` attribute.
  TfRef<String> get templateContent =>
      TfRef.attribute<String>(this, 'template_content');

  /// Reference to `template_spec_version_id` attribute.
  TfRef<String> get templateSpecVersionId =>
      TfRef.attribute<String>(this, 'template_spec_version_id');
}
