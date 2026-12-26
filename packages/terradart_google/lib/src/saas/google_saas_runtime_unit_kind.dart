// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../saas/google_saas_runtime_release.dart' show GoogleSaasRuntimeRelease;
import '../saas/google_saas_runtime_saas.dart' show GoogleSaasRuntimeSaas;

/// Sensitive field paths for `google_saas_runtime_unit_kind`.
const Set<String> _googleSaasRuntimeUnitKindSensitive = <String>{};

/// Typed helper for the `app_params` block of
/// `google_saas_runtime_unit_kind` (derived from provider schema).
@immutable
final class SaasRuntimeUnitKindAppParams {
  const SaasRuntimeUnitKindAppParams({this.group, this.scope});

  final TfArg<String>? group;

  final SaasRuntimeUnitKindScope? scope;

  @internal
  Map<String, Object?> encode() => {
    'group': ?group?.toTfJson(),
    'scope': ?scope?.encode(),
  };
}

/// Typed helper for the `app_params.scope` block of
/// `google_saas_runtime_unit_kind` (derived from provider schema).
@immutable
final class SaasRuntimeUnitKindScope {
  const SaasRuntimeUnitKindScope({required this.type});

  final SaasRuntimeUnitKindType type;

  @internal
  Map<String, Object?> encode() => {'type': type.toTfJson()};
}

/// `type` — derived from the provider schema description.
extension type const SaasRuntimeUnitKindType._(TfArg<String> _)
    implements TfArg<String> {
  SaasRuntimeUnitKindType.variable(String name) : this._(TfArg.variable(name));
  SaasRuntimeUnitKindType.expression(String template)
    : this._(TfArg.expression(template));
  const SaasRuntimeUnitKindType.arg(TfArg<String> arg) : this._(arg);

  static const typeRegional = SaasRuntimeUnitKindType._(
    TfArgLiteral('TYPE_REGIONAL'),
  );
  static const typeGlobal = SaasRuntimeUnitKindType._(
    TfArgLiteral('TYPE_GLOBAL'),
  );

  static const List<SaasRuntimeUnitKindType> values = [
    typeRegional,
    typeGlobal,
  ];
}

/// Typed helper for the `application_template_component` block of
/// `google_saas_runtime_unit_kind` (derived from provider schema).
@immutable
final class SaasRuntimeUnitKindApplicationTemplateComponent {
  const SaasRuntimeUnitKindApplicationTemplateComponent({
    this.component,
    this.revision,
    this.compositeRef,
  });

  final TfArg<String>? component;

  final TfArg<String>? revision;

  final SaasRuntimeUnitKindCompositeRef? compositeRef;

  @internal
  Map<String, Object?> encode() => {
    'component': ?component?.toTfJson(),
    'revision': ?revision?.toTfJson(),
    'composite_ref': ?compositeRef?.encode(),
  };
}

/// Typed helper for the `application_template_component.composite_ref` block of
/// `google_saas_runtime_unit_kind` (derived from provider schema).
@immutable
final class SaasRuntimeUnitKindCompositeRef {
  const SaasRuntimeUnitKindCompositeRef({
    required this.applicationTemplate,
    this.revision,
  });

  final TfArg<String> applicationTemplate;

  final TfArg<String>? revision;

  @internal
  Map<String, Object?> encode() => {
    'application_template': applicationTemplate.toTfJson(),
    'revision': ?revision?.toTfJson(),
  };
}

/// Typed helper for the `dependencies` block of
/// `google_saas_runtime_unit_kind` (derived from provider schema).
@immutable
final class SaasRuntimeUnitKindDependencies {
  const SaasRuntimeUnitKindDependencies({
    required this.alias,
    required this.unitKind,
  });

  final TfArg<String> alias;

  final RefTo<GoogleSaasRuntimeUnitKind> unitKind;

  @internal
  Map<String, Object?> encode() => {
    'alias': alias.toTfJson(),
    'unit_kind': unitKind.encodeAs('id').toTfJson(),
  };
}

/// Typed helper for the `input_variable_mappings` block of
/// `google_saas_runtime_unit_kind` (derived from provider schema).
@immutable
final class SaasRuntimeUnitKindInputVariableMappings {
  const SaasRuntimeUnitKindInputVariableMappings({
    required this.variable,
    this.from,
    this.to,
  });

  final TfArg<String> variable;

  final SaasRuntimeUnitKindFrom? from;

  final SaasRuntimeUnitKindTo? to;

  @internal
  Map<String, Object?> encode() => {
    'variable': variable.toTfJson(),
    'from': ?from?.encode(),
    'to': ?to?.encode(),
  };
}

/// Typed helper for the `input_variable_mappings.from` block of
/// `google_saas_runtime_unit_kind` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class SaasRuntimeUnitKindFrom {
  const SaasRuntimeUnitKindFrom({
    required this.dependency,
    required this.outputVariable,
  });

  final TfArg<String> dependency;

  final TfArg<String> outputVariable;

  @internal
  Map<String, Object?> encode() => {
    'dependency': dependency.toTfJson(),
    'output_variable': outputVariable.toTfJson(),
  };
}

/// Typed helper for the `input_variable_mappings.to` block of
/// `google_saas_runtime_unit_kind` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class SaasRuntimeUnitKindTo {
  const SaasRuntimeUnitKindTo({
    required this.dependency,
    this.ignoreForLookup,
    required this.inputVariable,
  });

  final TfArg<String> dependency;

  final TfArg<bool>? ignoreForLookup;

  final TfArg<String> inputVariable;

  @internal
  Map<String, Object?> encode() => {
    'dependency': dependency.toTfJson(),
    'ignore_for_lookup': ?ignoreForLookup?.toTfJson(),
    'input_variable': inputVariable.toTfJson(),
  };
}

/// Typed helper for the `output_variable_mappings` block of
/// `google_saas_runtime_unit_kind` (derived from provider schema).
@immutable
final class SaasRuntimeUnitKindOutputVariableMappings {
  const SaasRuntimeUnitKindOutputVariableMappings({
    required this.variable,
    this.from,
    this.to,
  });

  final TfArg<String> variable;

  final SaasRuntimeUnitKindFrom? from;

  final SaasRuntimeUnitKindTo? to;

  @internal
  Map<String, Object?> encode() => {
    'variable': variable.toTfJson(),
    'from': ?from?.encode(),
    'to': ?to?.encode(),
  };
}

/// Factory wrapper for `google_saas_runtime_unit_kind`.
///
/// A UnitKind serves as a template or type definition for a group of Units.
/// Units that belong to the same UnitKind are managed together, follow the same
/// release model, and are typically updated together through rollouts.
final class GoogleSaasRuntimeUnitKind extends Resource {
  GoogleSaasRuntimeUnitKind(
    super.localName, {
    required TfArg<String> unitKindId,
    required TfArg<String> location,
    required RefTo<GoogleSaasRuntimeSaas> saas,
    RefTo<GoogleSaasRuntimeRelease>? defaultRelease,
    List<SaasRuntimeUnitKindDependencies>? dependencies,
    List<SaasRuntimeUnitKindInputVariableMappings>? inputVariableMappings,
    List<SaasRuntimeUnitKindOutputVariableMappings>? outputVariableMappings,
    SaasRuntimeUnitKindAppParams? appParams,
    SaasRuntimeUnitKindApplicationTemplateComponent?
    applicationTemplateComponent,
    TfArg<Map<String, String>>? labels,
    TfArg<Map<String, String>>? annotations,
    TfArg<String>? deletionPolicy,
    TfArg<String>? project,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'unit_kind_id': unitKindId,
           'location': location,
           'saas': saas.encodeAs('id'),
           'default_release': ?defaultRelease?.encodeAs('id'),
           if (dependencies != null)
             'dependencies': TfArg.literal([
               for (final e in dependencies) e.encode(),
             ]),
           if (inputVariableMappings != null)
             'input_variable_mappings': TfArg.literal([
               for (final e in inputVariableMappings) e.encode(),
             ]),
           if (outputVariableMappings != null)
             'output_variable_mappings': TfArg.literal([
               for (final e in outputVariableMappings) e.encode(),
             ]),
           if (appParams != null)
             'app_params': TfArg.literal(appParams.encode()),
           if (applicationTemplateComponent != null)
             'application_template_component': TfArg.literal(
               applicationTemplateComponent.encode(),
             ),
           'labels': ?labels,
           'annotations': ?annotations,
           'deletion_policy': ?deletionPolicy,
           'project': ?project,
         },
       );

  static const String tfType = 'google_saas_runtime_unit_kind';

  @override
  Set<String> get sensitiveFields => _googleSaasRuntimeUnitKindSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleSaasRuntimeUnitKind>`.
  RefTo<GoogleSaasRuntimeUnitKind> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `create_time` attribute.
  TfRef<String> get createTime => TfRef.attribute<String>(this, 'create_time');

  /// Reference to `effective_annotations` attribute.
  TfRef<Map<String, String>> get effectiveAnnotations =>
      TfRef.attribute<Map<String, String>>(this, 'effective_annotations');

  /// Reference to `effective_labels` attribute.
  TfRef<Map<String, String>> get effectiveLabels =>
      TfRef.attribute<Map<String, String>>(this, 'effective_labels');

  /// Reference to `etag` attribute.
  TfRef<String> get etag => TfRef.attribute<String>(this, 'etag');

  /// Reference to `terraform_labels` attribute.
  TfRef<Map<String, String>> get terraformLabels =>
      TfRef.attribute<Map<String, String>>(this, 'terraform_labels');

  /// Reference to `uid` attribute.
  TfRef<String> get uid => TfRef.attribute<String>(this, 'uid');

  /// Reference to `update_time` attribute.
  TfRef<String> get updateTime => TfRef.attribute<String>(this, 'update_time');

  /// Reference to `annotations` attribute.
  TfRef<Map<String, String>> get annotations =>
      TfRef.attribute<Map<String, String>>(this, 'annotations');

  /// Reference to `default_release` attribute.
  TfRef<String> get defaultRelease =>
      TfRef.attribute<String>(this, 'default_release');

  /// Reference to `deletion_policy` attribute.
  TfRef<String> get deletionPolicy =>
      TfRef.attribute<String>(this, 'deletion_policy');

  /// Reference to `labels` attribute.
  TfRef<Map<String, String>> get labels =>
      TfRef.attribute<Map<String, String>>(this, 'labels');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');

  /// Reference to `saas` attribute.
  TfRef<String> get saas => TfRef.attribute<String>(this, 'saas');

  /// Reference to `unit_kind_id` attribute.
  TfRef<String> get unitKindId => TfRef.attribute<String>(this, 'unit_kind_id');
}
