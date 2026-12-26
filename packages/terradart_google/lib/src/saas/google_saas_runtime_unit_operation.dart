// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../saas/google_saas_runtime_release.dart' show GoogleSaasRuntimeRelease;
import '../saas/google_saas_runtime_unit.dart' show GoogleSaasRuntimeUnit;

/// Sensitive field paths for `google_saas_runtime_unit_operation`.
const Set<String> _googleSaasRuntimeUnitOperationSensitive = <String>{};

/// Typed helper for the `deprovision` block of
/// `google_saas_runtime_unit_operation` (derived from provider schema).
@immutable
final class SaasRuntimeUnitOperationDeprovision {
  const SaasRuntimeUnitOperationDeprovision();

  @internal
  Map<String, Object?> encode() => {};
}

/// Typed helper for the `provision` block of
/// `google_saas_runtime_unit_operation` (derived from provider schema).
@immutable
final class SaasRuntimeUnitOperationProvision {
  const SaasRuntimeUnitOperationProvision({this.release, this.inputVariables});

  final RefTo<GoogleSaasRuntimeRelease>? release;

  final List<SaasRuntimeUnitOperationInputVariables>? inputVariables;

  @internal
  Map<String, Object?> encode() => {
    'release': ?release?.encodeAs('id').toTfJson(),
    if (inputVariables != null)
      'input_variables': [for (final e in inputVariables!) e.encode()],
  };
}

/// Typed helper for the `provision.input_variables` block of
/// `google_saas_runtime_unit_operation` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class SaasRuntimeUnitOperationInputVariables {
  const SaasRuntimeUnitOperationInputVariables({
    this.type,
    this.value,
    required this.variable,
  });

  final SaasRuntimeUnitOperationType? type;

  final TfArg<String>? value;

  final TfArg<String> variable;

  @internal
  Map<String, Object?> encode() => {
    'type': ?type?.toTfJson(),
    'value': ?value?.toTfJson(),
    'variable': variable.toTfJson(),
  };
}

/// `type` — derived from the provider schema description.
extension type const SaasRuntimeUnitOperationType._(TfArg<String> _)
    implements TfArg<String> {
  SaasRuntimeUnitOperationType.variable(String name)
    : this._(TfArg.variable(name));
  SaasRuntimeUnitOperationType.expression(String template)
    : this._(TfArg.expression(template));
  const SaasRuntimeUnitOperationType.arg(TfArg<String> arg) : this._(arg);

  static const string = SaasRuntimeUnitOperationType._(TfArgLiteral('STRING'));
  static const int = SaasRuntimeUnitOperationType._(TfArgLiteral('INT'));
  static const bool = SaasRuntimeUnitOperationType._(TfArgLiteral('BOOL'));
  static const struct = SaasRuntimeUnitOperationType._(TfArgLiteral('STRUCT'));
  static const list = SaasRuntimeUnitOperationType._(TfArgLiteral('LIST'));

  static const List<SaasRuntimeUnitOperationType> values = [
    string,
    int,
    bool,
    struct,
    list,
  ];
}

/// Typed helper for the `upgrade` block of
/// `google_saas_runtime_unit_operation` (derived from provider schema).
@immutable
final class SaasRuntimeUnitOperationUpgrade {
  const SaasRuntimeUnitOperationUpgrade({this.release, this.inputVariables});

  final RefTo<GoogleSaasRuntimeRelease>? release;

  final List<SaasRuntimeUnitOperationInputVariables>? inputVariables;

  @internal
  Map<String, Object?> encode() => {
    'release': ?release?.encodeAs('id').toTfJson(),
    if (inputVariables != null)
      'input_variables': [for (final e in inputVariables!) e.encode()],
  };
}

/// Factory wrapper for `google_saas_runtime_unit_operation`.
///
/// A UnitOperation encapsulates the intent to change or interact with a Unit.
/// Operations such as provisioning, upgrading, or deprovisioning a Unit are
/// triggered by creating a UnitOperation resource.
///
/// No input can change in place. A change replaces the resource, which starts
/// a new operation on the unit.
final class GoogleSaasRuntimeUnitOperation extends Resource {
  GoogleSaasRuntimeUnitOperation(
    super.localName, {
    required TfArg<String> unitOperationId,
    required TfArg<String> location,
    required RefTo<GoogleSaasRuntimeUnit> unit,
    SaasRuntimeUnitOperationProvision? provision,
    SaasRuntimeUnitOperationUpgrade? upgrade,
    SaasRuntimeUnitOperationDeprovision? deprovision,
    TfArg<bool>? waitForCompletion,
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
           'unit_operation_id': unitOperationId,
           'location': location,
           'unit': unit.encodeAs('id'),
           if (provision != null)
             'provision': TfArg.literal(provision.encode()),
           if (upgrade != null) 'upgrade': TfArg.literal(upgrade.encode()),
           if (deprovision != null)
             'deprovision': TfArg.literal(deprovision.encode()),
           'wait_for_completion': ?waitForCompletion,
           'labels': ?labels,
           'annotations': ?annotations,
           'deletion_policy': ?deletionPolicy,
           'project': ?project,
         },
       );

  static const String tfType = 'google_saas_runtime_unit_operation';

  @override
  Set<String> get sensitiveFields => _googleSaasRuntimeUnitOperationSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleSaasRuntimeUnitOperation>`.
  RefTo<GoogleSaasRuntimeUnitOperation> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `conditions` attribute.
  TfRef<List<Map<String, Object?>>> get conditions =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'conditions');

  /// Reference to `create_time` attribute.
  TfRef<String> get createTime => TfRef.attribute<String>(this, 'create_time');

  /// Reference to `effective_annotations` attribute.
  TfRef<Map<String, String>> get effectiveAnnotations =>
      TfRef.attribute<Map<String, String>>(this, 'effective_annotations');

  /// Reference to `effective_labels` attribute.
  TfRef<Map<String, String>> get effectiveLabels =>
      TfRef.attribute<Map<String, String>>(this, 'effective_labels');

  /// Reference to `engine_state` attribute.
  TfRef<String> get engineState =>
      TfRef.attribute<String>(this, 'engine_state');

  /// Reference to `error_category` attribute.
  TfRef<String> get errorCategory =>
      TfRef.attribute<String>(this, 'error_category');

  /// Reference to `etag` attribute.
  TfRef<String> get etag => TfRef.attribute<String>(this, 'etag');

  /// Reference to `state` attribute.
  TfRef<String> get state => TfRef.attribute<String>(this, 'state');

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

  /// Reference to `unit` attribute.
  TfRef<String> get unit => TfRef.attribute<String>(this, 'unit');

  /// Reference to `unit_operation_id` attribute.
  TfRef<String> get unitOperationId =>
      TfRef.attribute<String>(this, 'unit_operation_id');

  /// Reference to `wait_for_completion` attribute.
  TfRef<bool> get waitForCompletion =>
      TfRef.attribute<bool>(this, 'wait_for_completion');
}
