// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../iam/aws_iam_account_alias.dart';

/// Sensitive field paths for `aws_iam_account_alias`.
const Set<String> _awsIamAccountAliasSensitive = <String>{};

/// Factory wrapper for `aws_iam_account_alias`.
final class DataAwsIamAccountAlias extends Data {
  DataAwsIamAccountAlias(
    super.localName, {
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(terraformType: tfType, argMap: {});

  static const String tfType = 'aws_iam_account_alias';

  @override
  Set<String> get sensitiveFields => _awsIamAccountAliasSensitive;

  /// A reference to the `aws_iam_account_alias` this data source reads, for
  /// arguments typed `RefTo<AwsIamAccountAlias>`.
  RefTo<AwsIamAccountAlias> get ref => refAs<AwsIamAccountAlias>();

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `account_alias` attribute.
  TfRef<String> get accountAlias =>
      TfRef.attribute<String>(this, 'account_alias');
}
