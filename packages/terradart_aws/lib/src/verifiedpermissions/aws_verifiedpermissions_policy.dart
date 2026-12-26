// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../verifiedpermissions/aws_verifiedpermissions_policy_store.dart'
    show AwsVerifiedpermissionsPolicyStore;
import '../verifiedpermissions/aws_verifiedpermissions_policy_template.dart'
    show AwsVerifiedpermissionsPolicyTemplate;

/// Sensitive field paths for `aws_verifiedpermissions_policy`.
const Set<String> _awsVerifiedpermissionsPolicySensitive = <String>{};

/// Exactly one of `static`, `template_linked` on the `definition` block of `aws_verifiedpermissions_policy`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.static(...)`.
sealed class VerifiedpermissionsPolicyDefinition {
  const VerifiedpermissionsPolicyDefinition();

  /// Sets `static`.
  const factory VerifiedpermissionsPolicyDefinition.static(
    VerifiedpermissionsPolicyStatic static,
  ) = VerifiedpermissionsPolicyDefinitionStatic;

  /// Sets `template_linked`.
  const factory VerifiedpermissionsPolicyDefinition.templateLinked(
    VerifiedpermissionsPolicyTemplateLinked templateLinked,
  ) = VerifiedpermissionsPolicyDefinitionTemplateLinked;

  /// The Terraform argument this choice sets.
  @internal
  String get blockKey;

  @internal
  Map<String, Object?> encode();
}

/// The [VerifiedpermissionsPolicyDefinition.static] choice: sets `static`.
final class VerifiedpermissionsPolicyDefinitionStatic
    extends VerifiedpermissionsPolicyDefinition {
  const VerifiedpermissionsPolicyDefinitionStatic(this.static);

  final VerifiedpermissionsPolicyStatic static;

  @internal
  @override
  String get blockKey => 'static';

  @internal
  @override
  Map<String, Object?> encode() => {
    'static': [static.encode()],
  };
}

/// The [VerifiedpermissionsPolicyDefinition.templateLinked] choice: sets `template_linked`.
final class VerifiedpermissionsPolicyDefinitionTemplateLinked
    extends VerifiedpermissionsPolicyDefinition {
  const VerifiedpermissionsPolicyDefinitionTemplateLinked(this.templateLinked);

  final VerifiedpermissionsPolicyTemplateLinked templateLinked;

  @internal
  @override
  String get blockKey => 'template_linked';

  @internal
  @override
  Map<String, Object?> encode() => {
    'template_linked': [templateLinked.encode()],
  };
}

/// Typed helper for the `definition.static` block of
/// `aws_verifiedpermissions_policy` (derived from provider schema).
@immutable
final class VerifiedpermissionsPolicyStatic {
  const VerifiedpermissionsPolicyStatic({
    this.description,
    required this.statement,
  });

  final TfArg<String>? description;

  final TfArg<String> statement;

  @internal
  Map<String, Object?> encode() => {
    'description': ?description?.toTfJson(),
    'statement': statement.toTfJson(),
  };
}

/// Typed helper for the `definition.template_linked` block of
/// `aws_verifiedpermissions_policy` (derived from provider schema).
@immutable
final class VerifiedpermissionsPolicyTemplateLinked {
  const VerifiedpermissionsPolicyTemplateLinked({
    required this.policyTemplateId,
    this.principal,
    this.resource,
  });

  final RefTo<AwsVerifiedpermissionsPolicyTemplate> policyTemplateId;

  final VerifiedpermissionsPolicyPrincipal? principal;

  final VerifiedpermissionsPolicyResource? resource;

  @internal
  Map<String, Object?> encode() => {
    'policy_template_id': policyTemplateId
        .encodeAs('policy_template_id')
        .toTfJson(),
    if (principal != null) 'principal': [principal!.encode()],
    if (resource != null) 'resource': [resource!.encode()],
  };
}

/// Typed helper for the `definition.template_linked.principal` block of
/// `aws_verifiedpermissions_policy` (derived from provider schema).
@immutable
final class VerifiedpermissionsPolicyPrincipal {
  const VerifiedpermissionsPolicyPrincipal({
    required this.entityId,
    required this.entityType,
  });

  final TfArg<String> entityId;

  final TfArg<String> entityType;

  @internal
  Map<String, Object?> encode() => {
    'entity_id': entityId.toTfJson(),
    'entity_type': entityType.toTfJson(),
  };
}

/// Typed helper for the `definition.template_linked.resource` block of
/// `aws_verifiedpermissions_policy` (derived from provider schema).
@immutable
final class VerifiedpermissionsPolicyResource {
  const VerifiedpermissionsPolicyResource({
    required this.entityId,
    required this.entityType,
  });

  final TfArg<String> entityId;

  final TfArg<String> entityType;

  @internal
  Map<String, Object?> encode() => {
    'entity_id': entityId.toTfJson(),
    'entity_type': entityType.toTfJson(),
  };
}

/// Factory wrapper for `aws_verifiedpermissions_policy`.
final class AwsVerifiedpermissionsPolicy extends Resource {
  AwsVerifiedpermissionsPolicy(
    super.localName, {
    required RefTo<AwsVerifiedpermissionsPolicyStore> policyStoreId,
    TfArg<String>? region,
    required VerifiedpermissionsPolicyDefinition definition,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'policy_store_id': policyStoreId.encodeAs('id'),
           'region': ?region,
           'definition': TfArg.literal([definition.encode()]),
         },
       );

  static const String tfType = 'aws_verifiedpermissions_policy';

  @override
  Set<String> get sensitiveFields => _awsVerifiedpermissionsPolicySensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsVerifiedpermissionsPolicy>`.
  RefTo<AwsVerifiedpermissionsPolicy> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `created_date` attribute.
  TfRef<String> get createdDate =>
      TfRef.attribute<String>(this, 'created_date');

  /// Reference to `policy_id` attribute.
  TfRef<String> get policyId => TfRef.attribute<String>(this, 'policy_id');

  /// Reference to `policy_store_id` attribute.
  TfRef<String> get policyStoreId =>
      TfRef.attribute<String>(this, 'policy_store_id');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
