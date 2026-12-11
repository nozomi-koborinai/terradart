// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../waf/aws_waf_web_acl.dart';

/// Sensitive field paths for `aws_waf_web_acl`.
const Set<String> _awsWafWebAclSensitive = <String>{};

/// Factory wrapper for `aws_waf_web_acl`.
final class DataAwsWafWebAcl extends Data {
  DataAwsWafWebAcl(
    super.localName, {
    required TfArg<String> name,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(terraformType: tfType, argMap: {'name': name});

  static const String tfType = 'aws_waf_web_acl';

  @override
  Set<String> get sensitiveFields => _awsWafWebAclSensitive;

  /// A reference to the `aws_waf_web_acl` this data source reads, for
  /// arguments typed `RefTo<AwsWafWebAcl>`.
  RefTo<AwsWafWebAcl> get ref => refAs<AwsWafWebAcl>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');
}
