// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../waf/aws_waf_ipset.dart';

/// Sensitive field paths for `aws_waf_ipset`.
const Set<String> _awsWafIpsetSensitive = <String>{};

/// Factory wrapper for `aws_waf_ipset`.
final class DataAwsWafIpset extends Data {
  DataAwsWafIpset(
    super.localName, {
    required TfArg<String> name,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(terraformType: tfType, argMap: {'name': name});

  static const String tfType = 'aws_waf_ipset';

  @override
  Set<String> get sensitiveFields => _awsWafIpsetSensitive;

  /// A reference to the `aws_waf_ipset` this data source reads, for
  /// arguments typed `RefTo<AwsWafIpset>`.
  RefTo<AwsWafIpset> get ref => refAs<AwsWafIpset>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');
}
