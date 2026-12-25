// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../cloud_security_compliance/google_cloud_security_compliance_cloud_control.dart'
    show GoogleCloudSecurityComplianceCloudControl;

/// Sensitive field paths for `google_cloud_security_compliance_framework`.
const Set<String> _googleCloudSecurityComplianceFrameworkSensitive = <String>{};

/// Typed helper for the `cloud_control_details` block of
/// `google_cloud_security_compliance_framework` (derived from provider schema).
@immutable
final class CloudSecurityComplianceFrameworkCloudControlDetails {
  const CloudSecurityComplianceFrameworkCloudControlDetails({
    required this.majorRevisionId,
    required this.name,
    this.parameters,
  });

  final TfArg<String> majorRevisionId;

  final RefTo<GoogleCloudSecurityComplianceCloudControl> name;

  final List<CloudSecurityComplianceFrameworkParameters>? parameters;

  @internal
  Map<String, Object?> encode() => {
    'major_revision_id': majorRevisionId.toTfJson(),
    'name': name.encodeAs('name').toTfJson(),
    if (parameters != null)
      'parameters': [for (final e in parameters!) e.encode()],
  };
}

/// Typed helper for the `cloud_control_details.parameters` block of
/// `google_cloud_security_compliance_framework` (derived from provider schema).
@immutable
final class CloudSecurityComplianceFrameworkParameters {
  const CloudSecurityComplianceFrameworkParameters({
    required this.name,
    required this.parameterValue,
  });

  final TfArg<String> name;

  final CloudSecurityComplianceFrameworkParameterValue parameterValue;

  @internal
  Map<String, Object?> encode() => {
    'name': name.toTfJson(),
    'parameter_value': parameterValue.encode(),
  };
}

/// Typed helper for the `cloud_control_details.parameters.parameter_value` block of
/// `google_cloud_security_compliance_framework` (derived from provider schema).
@immutable
final class CloudSecurityComplianceFrameworkParameterValue {
  const CloudSecurityComplianceFrameworkParameterValue({
    this.boolValue,
    this.numberValue,
    this.stringValue,
    this.oneofValue,
    this.stringListValue,
  });

  final TfArg<bool>? boolValue;

  final TfArg<num>? numberValue;

  final TfArg<String>? stringValue;

  final CloudSecurityComplianceFrameworkOneofValue? oneofValue;

  final CloudSecurityComplianceFrameworkStringListValue? stringListValue;

  @internal
  Map<String, Object?> encode() => {
    'bool_value': ?boolValue?.toTfJson(),
    'number_value': ?numberValue?.toTfJson(),
    'string_value': ?stringValue?.toTfJson(),
    'oneof_value': ?oneofValue?.encode(),
    'string_list_value': ?stringListValue?.encode(),
  };
}

/// Typed helper for the `cloud_control_details.parameters.parameter_value.oneof_value` block of
/// `google_cloud_security_compliance_framework` (derived from provider schema).
@immutable
final class CloudSecurityComplianceFrameworkOneofValue {
  const CloudSecurityComplianceFrameworkOneofValue({
    this.name,
    this.parameterValue,
  });

  final TfArg<String>? name;

  final CloudSecurityComplianceFrameworkOneofValueParameterValue?
  parameterValue;

  @internal
  Map<String, Object?> encode() => {
    'name': ?name?.toTfJson(),
    'parameter_value': ?parameterValue?.encode(),
  };
}

/// Typed helper for the `cloud_control_details.parameters.parameter_value.oneof_value.parameter_value` block of
/// `google_cloud_security_compliance_framework` (derived from provider schema).
@immutable
final class CloudSecurityComplianceFrameworkOneofValueParameterValue {
  const CloudSecurityComplianceFrameworkOneofValueParameterValue({
    this.boolValue,
    this.numberValue,
    this.stringValue,
    this.stringListValue,
  });

  final TfArg<bool>? boolValue;

  final TfArg<num>? numberValue;

  final TfArg<String>? stringValue;

  final CloudSecurityComplianceFrameworkStringListValue? stringListValue;

  @internal
  Map<String, Object?> encode() => {
    'bool_value': ?boolValue?.toTfJson(),
    'number_value': ?numberValue?.toTfJson(),
    'string_value': ?stringValue?.toTfJson(),
    'string_list_value': ?stringListValue?.encode(),
  };
}

/// Typed helper for the `cloud_control_details.parameters.parameter_value.string_list_value` block of
/// `google_cloud_security_compliance_framework` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class CloudSecurityComplianceFrameworkStringListValue {
  const CloudSecurityComplianceFrameworkStringListValue({required this.values});

  final TfArg<List<String>> values;

  @internal
  Map<String, Object?> encode() => {'values': values.toTfJson()};
}

/// Factory wrapper for `google_cloud_security_compliance_framework`.
///
/// Frameworks allow you to monitor and enforce compliance and security
/// requirements. Manage compliance by assigning built-in or custom frameworks
/// to resources.
///
/// Leftover factory on the apply-excluded path
/// (synth + `terraform validate` only).
///
/// Needs an organization / folder / billing account /
/// external artifact that standalone terradart-validate
/// cannot supply. Do not apply.
final class GoogleCloudSecurityComplianceFramework extends Resource {
  GoogleCloudSecurityComplianceFramework(
    super.localName, {
    @Deprecated('Use `parent` instead.') TfArg<String>? organization,
    TfArg<String>? deletionPolicy,
    TfArg<String>? description,
    TfArg<String>? displayName,
    required TfArg<String> frameworkId,
    required TfArg<String> location,
    TfArg<String>? parent,
    List<CloudSecurityComplianceFrameworkCloudControlDetails>?
    cloudControlDetails,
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
           'display_name': ?displayName,
           'framework_id': frameworkId,
           'location': location,
           'parent': ?parent,
           if (cloudControlDetails != null)
             'cloud_control_details': TfArg.literal([
               for (final e in cloudControlDetails) e.encode(),
             ]),
         },
       );

  static const String tfType = 'google_cloud_security_compliance_framework';

  @override
  Set<String> get sensitiveFields =>
      _googleCloudSecurityComplianceFrameworkSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleCloudSecurityComplianceFramework>`.
  RefTo<GoogleCloudSecurityComplianceFramework> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `category` attribute.
  TfRef<List<String>> get category =>
      TfRef.attribute<List<String>>(this, 'category');

  /// Reference to `major_revision_id` attribute.
  TfRef<String> get majorRevisionId =>
      TfRef.attribute<String>(this, 'major_revision_id');

  /// Reference to `supported_cloud_providers` attribute.
  TfRef<List<String>> get supportedCloudProviders =>
      TfRef.attribute<List<String>>(this, 'supported_cloud_providers');

  /// Reference to `supported_enforcement_modes` attribute.
  TfRef<List<String>> get supportedEnforcementModes =>
      TfRef.attribute<List<String>>(this, 'supported_enforcement_modes');

  /// Reference to `supported_target_resource_types` attribute.
  TfRef<List<String>> get supportedTargetResourceTypes =>
      TfRef.attribute<List<String>>(this, 'supported_target_resource_types');

  /// Reference to `type` attribute.
  TfRef<String> get type => TfRef.attribute<String>(this, 'type');

  /// Reference to `deletion_policy` attribute.
  TfRef<String> get deletionPolicy =>
      TfRef.attribute<String>(this, 'deletion_policy');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `display_name` attribute.
  TfRef<String> get displayName =>
      TfRef.attribute<String>(this, 'display_name');

  /// Reference to `framework_id` attribute.
  TfRef<String> get frameworkId =>
      TfRef.attribute<String>(this, 'framework_id');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `organization` attribute.
  TfRef<String> get organization =>
      TfRef.attribute<String>(this, 'organization');

  /// Reference to `parent` attribute.
  TfRef<String> get parent => TfRef.attribute<String>(this, 'parent');
}
