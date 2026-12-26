// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../wafv2/aws_wafv2_web_acl.dart' show AwsWafv2WebAcl;

/// Sensitive field paths for `aws_wafv2_web_acl_association`.
const Set<String> _awsWafv2WebAclAssociationSensitive = <String>{};

/// Factory wrapper for `aws_wafv2_web_acl_association`.
final class AwsWafv2WebAclAssociation extends Resource {
  AwsWafv2WebAclAssociation(
    super.localName, {
    TfArg<String>? region,
    required TfArg<String> resourceArn,
    required RefTo<AwsWafv2WebAcl> webAclArn,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'region': ?region,
           'resource_arn': resourceArn,
           'web_acl_arn': webAclArn.encodeAs('arn'),
         },
       );

  static const String tfType = 'aws_wafv2_web_acl_association';

  @override
  Set<String> get sensitiveFields => _awsWafv2WebAclAssociationSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsWafv2WebAclAssociation>`.
  RefTo<AwsWafv2WebAclAssociation> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `resource_arn` attribute.
  TfRef<String> get resourceArn =>
      TfRef.attribute<String>(this, 'resource_arn');

  /// Reference to `web_acl_arn` attribute.
  TfRef<String> get webAclArn => TfRef.attribute<String>(this, 'web_acl_arn');
}
