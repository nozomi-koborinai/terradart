// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../iam/aws_iam_policy.dart' show AwsIamPolicy;
import '../ssoadmin/aws_ssoadmin_permission_set.dart'
    show AwsSsoadminPermissionSet;

/// Sensitive field paths for `aws_ssoadmin_customer_managed_policy_attachments_exclusive`.
const Set<String>
_awsSsoadminCustomerManagedPolicyAttachmentsExclusiveSensitive = <String>{};

/// Typed helper for the `customer_managed_policy_reference` block of
/// `aws_ssoadmin_customer_managed_policy_attachments_exclusive` (derived from provider schema).
@immutable
final class SsoadminCustomerManagedPolicyAttachmentsExclusiveCustomerManagedPolicyReference {
  const SsoadminCustomerManagedPolicyAttachmentsExclusiveCustomerManagedPolicyReference({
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

/// Factory wrapper for `aws_ssoadmin_customer_managed_policy_attachments_exclusive`.
final class AwsSsoadminCustomerManagedPolicyAttachmentsExclusive
    extends Resource {
  AwsSsoadminCustomerManagedPolicyAttachmentsExclusive(
    super.localName, {
    required TfArg<String> instanceArn,
    required RefTo<AwsSsoadminPermissionSet> permissionSetArn,
    TfArg<String>? region,
    List<
      SsoadminCustomerManagedPolicyAttachmentsExclusiveCustomerManagedPolicyReference
    >?
    customerManagedPolicyReference,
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
           if (customerManagedPolicyReference != null)
             'customer_managed_policy_reference': TfArg.literal([
               for (final e in customerManagedPolicyReference) e.encode(),
             ]),
         },
       );

  static const String tfType =
      'aws_ssoadmin_customer_managed_policy_attachments_exclusive';

  @override
  Set<String> get sensitiveFields =>
      _awsSsoadminCustomerManagedPolicyAttachmentsExclusiveSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsSsoadminCustomerManagedPolicyAttachmentsExclusive>`.
  RefTo<AwsSsoadminCustomerManagedPolicyAttachmentsExclusive> get ref =>
      RefTo.of(this);

  /// Reference to `instance_arn` attribute.
  TfRef<String> get instanceArn =>
      TfRef.attribute<String>(this, 'instance_arn');

  /// Reference to `permission_set_arn` attribute.
  TfRef<String> get permissionSetArn =>
      TfRef.attribute<String>(this, 'permission_set_arn');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
