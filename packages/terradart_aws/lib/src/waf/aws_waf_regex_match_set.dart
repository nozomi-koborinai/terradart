// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../waf/aws_waf_regex_pattern_set.dart' show AwsWafRegexPatternSet;

/// Sensitive field paths for `aws_waf_regex_match_set`.
const Set<String> _awsWafRegexMatchSetSensitive = <String>{};

/// Typed helper for the `regex_match_tuple` block of
/// `aws_waf_regex_match_set` (derived from provider schema).
@immutable
final class WafRegexMatchSetRegexMatchTuple {
  const WafRegexMatchSetRegexMatchTuple({
    required this.regexPatternSetId,
    required this.textTransformation,
    required this.fieldToMatch,
  });

  final RefTo<AwsWafRegexPatternSet> regexPatternSetId;

  final TfArg<String> textTransformation;

  final WafRegexMatchSetFieldToMatch fieldToMatch;

  @internal
  Map<String, Object?> encode() => {
    'regex_pattern_set_id': regexPatternSetId.encodeAs('id').toTfJson(),
    'text_transformation': textTransformation.toTfJson(),
    'field_to_match': fieldToMatch.encode(),
  };
}

/// Typed helper for the `regex_match_tuple.field_to_match` block of
/// `aws_waf_regex_match_set` (derived from provider schema).
@immutable
final class WafRegexMatchSetFieldToMatch {
  const WafRegexMatchSetFieldToMatch({this.data, required this.type});

  final TfArg<String>? data;

  final TfArg<String> type;

  @internal
  Map<String, Object?> encode() => {
    'data': ?data?.toTfJson(),
    'type': type.toTfJson(),
  };
}

/// Factory wrapper for `aws_waf_regex_match_set`.
final class AwsWafRegexMatchSet extends Resource {
  AwsWafRegexMatchSet(
    super.localName, {
    required TfArg<String> name,
    List<WafRegexMatchSetRegexMatchTuple>? regexMatchTuple,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'name': name,
           if (regexMatchTuple != null)
             'regex_match_tuple': TfArg.literal([
               for (final e in regexMatchTuple) e.encode(),
             ]),
         },
       );

  static const String tfType = 'aws_waf_regex_match_set';

  @override
  Set<String> get sensitiveFields => _awsWafRegexMatchSetSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsWafRegexMatchSet>`.
  RefTo<AwsWafRegexMatchSet> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');
}
