// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../cloud_security_compliance/google_cloud_security_compliance_cloud_control.dart'
    show GoogleCloudSecurityComplianceCloudControl;
import '../cloud_security_compliance/google_cloud_security_compliance_framework.dart'
    show GoogleCloudSecurityComplianceFramework;

/// Sensitive field paths for `google_cloud_security_compliance_framework_deployment`.
const Set<String> _googleCloudSecurityComplianceFrameworkDeploymentSensitive =
    <String>{};

/// Typed helper for the `cloud_control_metadata` block of
/// `google_cloud_security_compliance_framework_deployment` (derived from provider schema).
@immutable
final class CloudSecurityComplianceFrameworkDeploymentCloudControlMetadata {
  const CloudSecurityComplianceFrameworkDeploymentCloudControlMetadata({
    required this.enforcementMode,
    required this.cloudControlDetails,
  });

  final CloudSecurityComplianceFrameworkDeploymentEnforcementMode
  enforcementMode;

  final CloudSecurityComplianceFrameworkDeploymentCloudControlDetails
  cloudControlDetails;

  @internal
  Map<String, Object?> encode() => {
    'enforcement_mode': enforcementMode.toTfJson(),
    'cloud_control_details': cloudControlDetails.encode(),
  };
}

/// `enforcement_mode` — derived from the provider schema description.
extension type const CloudSecurityComplianceFrameworkDeploymentEnforcementMode._(
  TfArg<String> _
)
    implements TfArg<String> {
  CloudSecurityComplianceFrameworkDeploymentEnforcementMode.variable(
    String name,
  ) : this._(TfArg.variable(name));
  CloudSecurityComplianceFrameworkDeploymentEnforcementMode.expression(
    String template,
  ) : this._(TfArg.expression(template));
  const CloudSecurityComplianceFrameworkDeploymentEnforcementMode.arg(
    TfArg<String> arg,
  ) : this._(arg);

  static const preventive =
      CloudSecurityComplianceFrameworkDeploymentEnforcementMode._(
        TfArgLiteral('PREVENTIVE'),
      );
  static const detective =
      CloudSecurityComplianceFrameworkDeploymentEnforcementMode._(
        TfArgLiteral('DETECTIVE'),
      );
  static const audit =
      CloudSecurityComplianceFrameworkDeploymentEnforcementMode._(
        TfArgLiteral('AUDIT'),
      );

  static const List<CloudSecurityComplianceFrameworkDeploymentEnforcementMode>
  values = [preventive, detective, audit];
}

/// Typed helper for the `cloud_control_metadata.cloud_control_details` block of
/// `google_cloud_security_compliance_framework_deployment` (derived from provider schema).
@immutable
final class CloudSecurityComplianceFrameworkDeploymentCloudControlDetails {
  const CloudSecurityComplianceFrameworkDeploymentCloudControlDetails({
    required this.majorRevisionId,
    required this.name,
    this.parameters,
  });

  final TfArg<String> majorRevisionId;

  final RefTo<GoogleCloudSecurityComplianceCloudControl> name;

  final List<CloudSecurityComplianceFrameworkDeploymentParameters>? parameters;

  @internal
  Map<String, Object?> encode() => {
    'major_revision_id': majorRevisionId.toTfJson(),
    'name': name.encodeAs('name').toTfJson(),
    if (parameters != null)
      'parameters': [for (final e in parameters!) e.encode()],
  };
}

/// Typed helper for the `cloud_control_metadata.cloud_control_details.parameters` block of
/// `google_cloud_security_compliance_framework_deployment` (derived from provider schema).
@immutable
final class CloudSecurityComplianceFrameworkDeploymentParameters {
  const CloudSecurityComplianceFrameworkDeploymentParameters({
    required this.name,
    required this.parameterValue,
  });

  final TfArg<String> name;

  final CloudSecurityComplianceFrameworkDeploymentParameterValue parameterValue;

  @internal
  Map<String, Object?> encode() => {
    'name': name.toTfJson(),
    'parameter_value': parameterValue.encode(),
  };
}

/// Typed helper for the `cloud_control_metadata.cloud_control_details.parameters.parameter_value` block of
/// `google_cloud_security_compliance_framework_deployment` (derived from provider schema).
@immutable
final class CloudSecurityComplianceFrameworkDeploymentParameterValue {
  const CloudSecurityComplianceFrameworkDeploymentParameterValue({
    this.boolValue,
    this.numberValue,
    this.stringValue,
    this.oneofValue,
    this.stringListValue,
  });

  final TfArg<bool>? boolValue;

  final TfArg<num>? numberValue;

  final TfArg<String>? stringValue;

  final CloudSecurityComplianceFrameworkDeploymentOneofValue? oneofValue;

  final CloudSecurityComplianceFrameworkDeploymentStringListValue?
  stringListValue;

  @internal
  Map<String, Object?> encode() => {
    'bool_value': ?boolValue?.toTfJson(),
    'number_value': ?numberValue?.toTfJson(),
    'string_value': ?stringValue?.toTfJson(),
    'oneof_value': ?oneofValue?.encode(),
    'string_list_value': ?stringListValue?.encode(),
  };
}

/// Typed helper for the `cloud_control_metadata.cloud_control_details.parameters.parameter_value.oneof_value` block of
/// `google_cloud_security_compliance_framework_deployment` (derived from provider schema).
@immutable
final class CloudSecurityComplianceFrameworkDeploymentOneofValue {
  const CloudSecurityComplianceFrameworkDeploymentOneofValue({
    this.name,
    this.parameterValue,
  });

  final TfArg<String>? name;

  final CloudSecurityComplianceFrameworkDeploymentOneofValueParameterValue?
  parameterValue;

  @internal
  Map<String, Object?> encode() => {
    'name': ?name?.toTfJson(),
    'parameter_value': ?parameterValue?.encode(),
  };
}

/// Typed helper for the `cloud_control_metadata.cloud_control_details.parameters.parameter_value.oneof_value.parameter_value` block of
/// `google_cloud_security_compliance_framework_deployment` (derived from provider schema).
@immutable
final class CloudSecurityComplianceFrameworkDeploymentOneofValueParameterValue {
  const CloudSecurityComplianceFrameworkDeploymentOneofValueParameterValue({
    this.boolValue,
    this.numberValue,
    this.stringValue,
    this.stringListValue,
  });

  final TfArg<bool>? boolValue;

  final TfArg<num>? numberValue;

  final TfArg<String>? stringValue;

  final CloudSecurityComplianceFrameworkDeploymentStringListValue?
  stringListValue;

  @internal
  Map<String, Object?> encode() => {
    'bool_value': ?boolValue?.toTfJson(),
    'number_value': ?numberValue?.toTfJson(),
    'string_value': ?stringValue?.toTfJson(),
    'string_list_value': ?stringListValue?.encode(),
  };
}

/// Typed helper for the `cloud_control_metadata.cloud_control_details.parameters.parameter_value.string_list_value` block of
/// `google_cloud_security_compliance_framework_deployment` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class CloudSecurityComplianceFrameworkDeploymentStringListValue {
  const CloudSecurityComplianceFrameworkDeploymentStringListValue({
    required this.values,
  });

  final TfArg<List<String>> values;

  @internal
  Map<String, Object?> encode() => {'values': values.toTfJson()};
}

/// Typed helper for the `framework` block of
/// `google_cloud_security_compliance_framework_deployment` (derived from provider schema).
@immutable
final class CloudSecurityComplianceFrameworkDeploymentFramework {
  const CloudSecurityComplianceFrameworkDeploymentFramework({
    required this.framework,
    required this.majorRevisionId,
  });

  final RefTo<GoogleCloudSecurityComplianceFramework> framework;

  final TfArg<String> majorRevisionId;

  @internal
  Map<String, Object?> encode() => {
    'framework': framework.encodeAs('name').toTfJson(),
    'major_revision_id': majorRevisionId.toTfJson(),
  };
}

/// Exactly one of `existing_target_resource`, `target_resource_creation_config` on the `target_resource_config` block of `google_cloud_security_compliance_framework_deployment`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.existingTargetResource(...)`.
sealed class CloudSecurityComplianceFrameworkDeploymentTargetResourceConfig {
  const CloudSecurityComplianceFrameworkDeploymentTargetResourceConfig();

  /// Sets `existing_target_resource`.
  const factory CloudSecurityComplianceFrameworkDeploymentTargetResourceConfig.existingTargetResource(
    TfArg<String> existingTargetResource,
  ) = CloudSecurityComplianceFrameworkDeploymentTargetResourceConfigExistingTargetResource;

  /// Sets `target_resource_creation_config`.
  const factory CloudSecurityComplianceFrameworkDeploymentTargetResourceConfig.targetResourceCreationConfig(
    CloudSecurityComplianceFrameworkDeploymentTargetResourceCreationConfig
    targetResourceCreationConfig,
  ) = CloudSecurityComplianceFrameworkDeploymentTargetResourceConfigTargetResourceCreationConfig;

  /// The Terraform argument this choice sets.
  @internal
  String get blockKey;

  @internal
  Map<String, Object?> encode();
}

/// The [CloudSecurityComplianceFrameworkDeploymentTargetResourceConfig.existingTargetResource] choice: sets `existing_target_resource`.
final class CloudSecurityComplianceFrameworkDeploymentTargetResourceConfigExistingTargetResource
    extends CloudSecurityComplianceFrameworkDeploymentTargetResourceConfig {
  const CloudSecurityComplianceFrameworkDeploymentTargetResourceConfigExistingTargetResource(
    this.existingTargetResource,
  );

  final TfArg<String> existingTargetResource;

  @internal
  @override
  String get blockKey => 'existing_target_resource';

  @internal
  @override
  Map<String, Object?> encode() => {
    'existing_target_resource': existingTargetResource.toTfJson(),
  };
}

/// The [CloudSecurityComplianceFrameworkDeploymentTargetResourceConfig.targetResourceCreationConfig] choice: sets `target_resource_creation_config`.
final class CloudSecurityComplianceFrameworkDeploymentTargetResourceConfigTargetResourceCreationConfig
    extends CloudSecurityComplianceFrameworkDeploymentTargetResourceConfig {
  const CloudSecurityComplianceFrameworkDeploymentTargetResourceConfigTargetResourceCreationConfig(
    this.targetResourceCreationConfig,
  );

  final CloudSecurityComplianceFrameworkDeploymentTargetResourceCreationConfig
  targetResourceCreationConfig;

  @internal
  @override
  String get blockKey => 'target_resource_creation_config';

  @internal
  @override
  Map<String, Object?> encode() => {
    'target_resource_creation_config': targetResourceCreationConfig.encode(),
  };
}

/// Exactly one of `folder_creation_config`, `project_creation_config` on the `target_resource_config.target_resource_creation_config` block of `google_cloud_security_compliance_framework_deployment`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.folderCreationConfig(...)`.
sealed class CloudSecurityComplianceFrameworkDeploymentTargetResourceCreationConfig {
  const CloudSecurityComplianceFrameworkDeploymentTargetResourceCreationConfig();

  /// Sets `folder_creation_config`.
  const factory CloudSecurityComplianceFrameworkDeploymentTargetResourceCreationConfig.folderCreationConfig(
    CloudSecurityComplianceFrameworkDeploymentFolderCreationConfig
    folderCreationConfig,
  ) = CloudSecurityComplianceFrameworkDeploymentTargetResourceCreationConfigFolderCreationConfig;

  /// Sets `project_creation_config`.
  const factory CloudSecurityComplianceFrameworkDeploymentTargetResourceCreationConfig.projectCreationConfig(
    CloudSecurityComplianceFrameworkDeploymentProjectCreationConfig
    projectCreationConfig,
  ) = CloudSecurityComplianceFrameworkDeploymentTargetResourceCreationConfigProjectCreationConfig;

  /// The Terraform argument this choice sets.
  @internal
  String get blockKey;

  @internal
  Map<String, Object?> encode();
}

/// The [CloudSecurityComplianceFrameworkDeploymentTargetResourceCreationConfig.folderCreationConfig] choice: sets `folder_creation_config`.
final class CloudSecurityComplianceFrameworkDeploymentTargetResourceCreationConfigFolderCreationConfig
    extends
        CloudSecurityComplianceFrameworkDeploymentTargetResourceCreationConfig {
  const CloudSecurityComplianceFrameworkDeploymentTargetResourceCreationConfigFolderCreationConfig(
    this.folderCreationConfig,
  );

  final CloudSecurityComplianceFrameworkDeploymentFolderCreationConfig
  folderCreationConfig;

  @internal
  @override
  String get blockKey => 'folder_creation_config';

  @internal
  @override
  Map<String, Object?> encode() => {
    'folder_creation_config': folderCreationConfig.encode(),
  };
}

/// The [CloudSecurityComplianceFrameworkDeploymentTargetResourceCreationConfig.projectCreationConfig] choice: sets `project_creation_config`.
final class CloudSecurityComplianceFrameworkDeploymentTargetResourceCreationConfigProjectCreationConfig
    extends
        CloudSecurityComplianceFrameworkDeploymentTargetResourceCreationConfig {
  const CloudSecurityComplianceFrameworkDeploymentTargetResourceCreationConfigProjectCreationConfig(
    this.projectCreationConfig,
  );

  final CloudSecurityComplianceFrameworkDeploymentProjectCreationConfig
  projectCreationConfig;

  @internal
  @override
  String get blockKey => 'project_creation_config';

  @internal
  @override
  Map<String, Object?> encode() => {
    'project_creation_config': projectCreationConfig.encode(),
  };
}

/// Typed helper for the `target_resource_config.target_resource_creation_config.folder_creation_config` block of
/// `google_cloud_security_compliance_framework_deployment` (derived from provider schema).
@immutable
final class CloudSecurityComplianceFrameworkDeploymentFolderCreationConfig {
  const CloudSecurityComplianceFrameworkDeploymentFolderCreationConfig({
    required this.folderDisplayName,
    required this.parent,
  });

  final TfArg<String> folderDisplayName;

  final TfArg<String> parent;

  @internal
  Map<String, Object?> encode() => {
    'folder_display_name': folderDisplayName.toTfJson(),
    'parent': parent.toTfJson(),
  };
}

/// Typed helper for the `target_resource_config.target_resource_creation_config.project_creation_config` block of
/// `google_cloud_security_compliance_framework_deployment` (derived from provider schema).
@immutable
final class CloudSecurityComplianceFrameworkDeploymentProjectCreationConfig {
  const CloudSecurityComplianceFrameworkDeploymentProjectCreationConfig({
    required this.billingAccountId,
    required this.parent,
    required this.projectDisplayName,
  });

  final TfArg<String> billingAccountId;

  final TfArg<String> parent;

  final TfArg<String> projectDisplayName;

  @internal
  Map<String, Object?> encode() => {
    'billing_account_id': billingAccountId.toTfJson(),
    'parent': parent.toTfJson(),
    'project_display_name': projectDisplayName.toTfJson(),
  };
}

/// Factory wrapper for `google_cloud_security_compliance_framework_deployment`.
///
/// Framework deployments represent the assignment of a framework to a target
/// resource. Supported target resources are organizations, folders, and
/// projects.
///
/// Leftover factory on the apply-excluded path
/// (synth + `terraform validate` only).
///
/// Needs an organization / folder / billing account /
/// external artifact that standalone terradart-validate
/// cannot supply. Do not apply.
final class GoogleCloudSecurityComplianceFrameworkDeployment extends Resource {
  GoogleCloudSecurityComplianceFrameworkDeployment(
    super.localName, {
    @Deprecated('Use `parent` instead.') TfArg<String>? organization,
    TfArg<String>? deletionPolicy,
    TfArg<String>? description,
    required TfArg<String> frameworkDeploymentId,
    TfArg<String>? location,
    TfArg<String>? parent,
    required List<
      CloudSecurityComplianceFrameworkDeploymentCloudControlMetadata
    >
    cloudControlMetadata,
    required CloudSecurityComplianceFrameworkDeploymentFramework framework,
    required CloudSecurityComplianceFrameworkDeploymentTargetResourceConfig
    targetResourceConfig,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'organization': ?organization,
           'deletion_policy': ?deletionPolicy,
           'description': ?description,
           'framework_deployment_id': frameworkDeploymentId,
           'location': ?location,
           'parent': ?parent,
           'cloud_control_metadata': TfArg.literal([
             for (final e in cloudControlMetadata) e.encode(),
           ]),
           'framework': TfArg.literal(framework.encode()),
           'target_resource_config': TfArg.literal(
             targetResourceConfig.encode(),
           ),
         },
       );

  static const String tfType =
      'google_cloud_security_compliance_framework_deployment';

  @override
  Set<String> get sensitiveFields =>
      _googleCloudSecurityComplianceFrameworkDeploymentSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleCloudSecurityComplianceFrameworkDeployment>`.
  RefTo<GoogleCloudSecurityComplianceFrameworkDeployment> get ref =>
      RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `cloud_control_deployment_references` attribute.
  TfRef<List<Map<String, Object?>>> get cloudControlDeploymentReferences =>
      TfRef.attribute<List<Map<String, Object?>>>(
        this,
        'cloud_control_deployment_references',
      );

  /// Reference to `computed_target_resource` attribute.
  TfRef<String> get computedTargetResource =>
      TfRef.attribute<String>(this, 'computed_target_resource');

  /// Reference to `create_time` attribute.
  TfRef<String> get createTime => TfRef.attribute<String>(this, 'create_time');

  /// Reference to `deployment_state` attribute.
  TfRef<String> get deploymentState =>
      TfRef.attribute<String>(this, 'deployment_state');

  /// Reference to `etag` attribute.
  TfRef<String> get etag => TfRef.attribute<String>(this, 'etag');

  /// Reference to `target_resource_display_name` attribute.
  TfRef<String> get targetResourceDisplayName =>
      TfRef.attribute<String>(this, 'target_resource_display_name');

  /// Reference to `update_time` attribute.
  TfRef<String> get updateTime => TfRef.attribute<String>(this, 'update_time');

  /// Reference to `deletion_policy` attribute.
  TfRef<String> get deletionPolicy =>
      TfRef.attribute<String>(this, 'deletion_policy');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `framework_deployment_id` attribute.
  TfRef<String> get frameworkDeploymentId =>
      TfRef.attribute<String>(this, 'framework_deployment_id');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `organization` attribute.
  TfRef<String> get organization =>
      TfRef.attribute<String>(this, 'organization');

  /// Reference to `parent` attribute.
  TfRef<String> get parent => TfRef.attribute<String>(this, 'parent');
}
