// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../ses/aws_ses_receipt_rule_set.dart' show AwsSesReceiptRuleSet;

/// Sensitive field paths for `aws_ses_active_receipt_rule_set`.
const Set<String> _awsSesActiveReceiptRuleSetSensitive = <String>{};

/// Factory wrapper for `aws_ses_active_receipt_rule_set`.
final class AwsSesActiveReceiptRuleSet extends Resource {
  AwsSesActiveReceiptRuleSet(
    super.localName, {
    TfArg<String>? region,
    required RefTo<AwsSesReceiptRuleSet> ruleSetName,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'region': ?region,
           'rule_set_name': ruleSetName.encodeAs('rule_set_name'),
         },
       );

  static const String tfType = 'aws_ses_active_receipt_rule_set';

  @override
  Set<String> get sensitiveFields => _awsSesActiveReceiptRuleSetSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsSesActiveReceiptRuleSet>`.
  RefTo<AwsSesActiveReceiptRuleSet> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `rule_set_name` attribute.
  TfRef<String> get ruleSetName =>
      TfRef.attribute<String>(this, 'rule_set_name');
}
