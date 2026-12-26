// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../wafv2/aws_wafv2_regex_pattern_set.dart';

/// Sensitive field paths for `aws_wafv2_regex_pattern_set`.
const Set<String> _awsWafv2RegexPatternSetSensitive = <String>{};

/// Data Wafv2 Regex Pattern Set enum for `scope`.
extension type const DataWafv2RegexPatternSetScope._(TfArg<String> _)
    implements TfArg<String> {
  DataWafv2RegexPatternSetScope.variable(String name)
    : this._(TfArg.variable(name));
  DataWafv2RegexPatternSetScope.expression(String template)
    : this._(TfArg.expression(template));
  const DataWafv2RegexPatternSetScope.arg(TfArg<String> arg) : this._(arg);

  static const cloudfront = DataWafv2RegexPatternSetScope._(
    TfArgLiteral('CLOUDFRONT'),
  );
  static const regional = DataWafv2RegexPatternSetScope._(
    TfArgLiteral('REGIONAL'),
  );

  static const List<DataWafv2RegexPatternSetScope> values = [
    cloudfront,
    regional,
  ];
}

/// Factory wrapper for `aws_wafv2_regex_pattern_set`.
final class DataAwsWafv2RegexPatternSet extends Data {
  DataAwsWafv2RegexPatternSet(
    super.localName, {
    required TfArg<String> name,
    TfArg<String>? region,
    required DataWafv2RegexPatternSetScope scope,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {'name': name, 'region': ?region, 'scope': scope},
       );

  static const String tfType = 'aws_wafv2_regex_pattern_set';

  @override
  Set<String> get sensitiveFields => _awsWafv2RegexPatternSetSensitive;

  /// A reference to the `aws_wafv2_regex_pattern_set` this data source reads, for
  /// arguments typed `RefTo<AwsWafv2RegexPatternSet>`.
  RefTo<AwsWafv2RegexPatternSet> get ref => refAs<AwsWafv2RegexPatternSet>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `regular_expression` attribute.
  TfRef<List<Map<String, Object?>>> get regularExpression =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'regular_expression');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `scope` attribute.
  TfRef<String> get scope => TfRef.attribute<String>(this, 'scope');
}
