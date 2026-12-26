// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../lakeformation/aws_lakeformation_lf_tag.dart'
    show AwsLakeformationLfTag;

/// Sensitive field paths for `aws_lakeformation_lf_tag_expression`.
const Set<String> _awsLakeformationLfTagExpressionSensitive = <String>{};

/// Typed helper for the `expression` block of
/// `aws_lakeformation_lf_tag_expression` (derived from provider schema).
@immutable
final class LakeformationLfTagExpression {
  const LakeformationLfTagExpression({
    required this.tagKey,
    required this.tagValues,
  });

  final RefTo<AwsLakeformationLfTag> tagKey;

  final TfArg<List<String>> tagValues;

  @internal
  Map<String, Object?> encode() => {
    'tag_key': tagKey.encodeAs('key').toTfJson(),
    'tag_values': tagValues.toTfJson(),
  };
}

/// Factory wrapper for `aws_lakeformation_lf_tag_expression`.
///
/// Manages an AWS Lake Formation Tag Expression.
final class AwsLakeformationLfTagExpression extends Resource {
  AwsLakeformationLfTagExpression(
    super.localName, {
    TfArg<String>? catalogId,
    TfArg<String>? description,
    required TfArg<String> name,
    TfArg<String>? region,
    List<LakeformationLfTagExpression>? expression,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'catalog_id': ?catalogId,
           'description': ?description,
           'name': name,
           'region': ?region,
           if (expression != null)
             'expression': TfArg.literal([
               for (final e in expression) e.encode(),
             ]),
         },
       );

  static const String tfType = 'aws_lakeformation_lf_tag_expression';

  @override
  Set<String> get sensitiveFields => _awsLakeformationLfTagExpressionSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsLakeformationLfTagExpression>`.
  RefTo<AwsLakeformationLfTagExpression> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `catalog_id` attribute.
  TfRef<String> get catalogId => TfRef.attribute<String>(this, 'catalog_id');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
