// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../guardduty/aws_guardduty_detector.dart' show AwsGuarddutyDetector;

/// Sensitive field paths for `aws_guardduty_finding_ids`.
const Set<String> _awsGuarddutyFindingIdsSensitive = <String>{};

/// Factory wrapper for `aws_guardduty_finding_ids`.
final class DataAwsGuarddutyFindingIds extends Data {
  DataAwsGuarddutyFindingIds(
    super.localName, {
    required RefTo<AwsGuarddutyDetector> detectorId,
    TfArg<String>? region,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {'detector_id': detectorId.encodeAs('id'), 'region': ?region},
       );

  static const String tfType = 'aws_guardduty_finding_ids';

  @override
  Set<String> get sensitiveFields => _awsGuarddutyFindingIdsSensitive;

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `finding_ids` attribute.
  TfRef<List<String>> get findingIds =>
      TfRef.attribute<List<String>>(this, 'finding_ids');

  /// Reference to `has_findings` attribute.
  TfRef<bool> get hasFindings => TfRef.attribute<bool>(this, 'has_findings');

  /// Reference to `detector_id` attribute.
  TfRef<String> get detectorId => TfRef.attribute<String>(this, 'detector_id');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
