// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../iam/aws_iam_policy.dart' show AwsIamPolicy;
import '../ssoadmin/aws_ssoadmin_permission_set.dart'
    show AwsSsoadminPermissionSet;

/// Sensitive field paths for `aws_ssoadmin_permissions_boundary_attachment`.
const Set<String> _awsSsoadminPermissionsBoundaryAttachmentSensitive =
    <String>{};

/// Typed helper for the `permissions_boundary` block of
/// `aws_ssoadmin_permissions_boundary_attachment` (derived from provider schema).
@immutable
final class SsoadminPermissionsBoundaryAttachmentPermissionsBoundary {
  const SsoadminPermissionsBoundaryAttachmentPermissionsBoundary({
    this.managedPolicyArn,
    this.customerManagedPolicyReference,
  });

  final TfArg<String>? managedPolicyArn;

  final SsoadminPermissionsBoundaryAttachmentCustomerManagedPolicyReference?
  customerManagedPolicyReference;

  @internal
  Map<String, Object?> encode() => {
    'managed_policy_arn': ?managedPolicyArn?.toTfJson(),
    'customer_managed_policy_reference': ?customerManagedPolicyReference
        ?.encode(),
  };
}

/// Typed helper for the `permissions_boundary.customer_managed_policy_reference` block of
/// `aws_ssoadmin_permissions_boundary_attachment` (derived from provider schema).
@immutable
final class SsoadminPermissionsBoundaryAttachmentCustomerManagedPolicyReference {
  const SsoadminPermissionsBoundaryAttachmentCustomerManagedPolicyReference({
    required this.name,
    this.path,
  });

  final RefTo<AwsIamPolicy> name;

  final TfArg<String>? path;

  @internal
  Map<String, Object?> encode() => {
    'name': name.encodeAs('name').toTfJson(),
    'path': ?path?.toTfJson(),
  };
}

/// Factory wrapper for `aws_ssoadmin_permissions_boundary_attachment`.
final class AwsSsoadminPermissionsBoundaryAttachment extends Resource {
  AwsSsoadminPermissionsBoundaryAttachment(
    super.localName, {
    required TfArg<String> instanceArn,
    required RefTo<AwsSsoadminPermissionSet> permissionSetArn,
    TfArg<String>? region,
    required SsoadminPermissionsBoundaryAttachmentPermissionsBoundary
    permissionsBoundary,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'instance_arn': instanceArn,
           'permission_set_arn': permissionSetArn.encodeAs('arn'),
           'region': ?region,
           'permissions_boundary': TfArg.literal(permissionsBoundary.encode()),
         },
       );

  static const String tfType = 'aws_ssoadmin_permissions_boundary_attachment';

  @override
  Set<String> get sensitiveFields =>
      _awsSsoadminPermissionsBoundaryAttachmentSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsSsoadminPermissionsBoundaryAttachment>`.
  RefTo<AwsSsoadminPermissionsBoundaryAttachment> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `instance_arn` attribute.
  TfRef<String> get instanceArn =>
      TfRef.attribute<String>(this, 'instance_arn');

  /// Reference to `permission_set_arn` attribute.
  TfRef<String> get permissionSetArn =>
      TfRef.attribute<String>(this, 'permission_set_arn');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
