// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../verifiedpermissions/aws_verifiedpermissions_policy_store.dart'
    show AwsVerifiedpermissionsPolicyStore;

/// Sensitive field paths for `aws_verifiedpermissions_policy_template`.
const Set<String> _awsVerifiedpermissionsPolicyTemplateSensitive = <String>{};

/// Factory wrapper for `aws_verifiedpermissions_policy_template`.
final class AwsVerifiedpermissionsPolicyTemplate extends Resource {
  AwsVerifiedpermissionsPolicyTemplate(
    super.localName, {
    TfArg<String>? description,
    required RefTo<AwsVerifiedpermissionsPolicyStore> policyStoreId,
    TfArg<String>? region,
    required TfArg<String> statement,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'description': ?description,
           'policy_store_id': policyStoreId.encodeAs('id'),
           'region': ?region,
           'statement': statement,
         },
       );

  static const String tfType = 'aws_verifiedpermissions_policy_template';

  @override
  Set<String> get sensitiveFields =>
      _awsVerifiedpermissionsPolicyTemplateSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsVerifiedpermissionsPolicyTemplate>`.
  RefTo<AwsVerifiedpermissionsPolicyTemplate> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `created_date` attribute.
  TfRef<String> get createdDate =>
      TfRef.attribute<String>(this, 'created_date');

  /// Reference to `policy_template_id` attribute.
  TfRef<String> get policyTemplateId =>
      TfRef.attribute<String>(this, 'policy_template_id');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `policy_store_id` attribute.
  TfRef<String> get policyStoreId =>
      TfRef.attribute<String>(this, 'policy_store_id');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `statement` attribute.
  TfRef<String> get statement => TfRef.attribute<String>(this, 'statement');
}
