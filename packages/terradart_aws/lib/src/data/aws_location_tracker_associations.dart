// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../location/aws_location_tracker.dart' show AwsLocationTracker;

/// Sensitive field paths for `aws_location_tracker_associations`.
const Set<String> _awsLocationTrackerAssociationsSensitive = <String>{};

/// Factory wrapper for `aws_location_tracker_associations`.
final class DataAwsLocationTrackerAssociations extends Data {
  DataAwsLocationTrackerAssociations(
    super.localName, {
    TfArg<String>? region,
    required RefTo<AwsLocationTracker> trackerName,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'region': ?region,
           'tracker_name': trackerName.encodeAs('tracker_name'),
         },
       );

  static const String tfType = 'aws_location_tracker_associations';

  @override
  Set<String> get sensitiveFields => _awsLocationTrackerAssociationsSensitive;

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `consumer_arns` attribute.
  TfRef<List<String>> get consumerArns =>
      TfRef.attribute<List<String>>(this, 'consumer_arns');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `tracker_name` attribute.
  TfRef<String> get trackerName =>
      TfRef.attribute<String>(this, 'tracker_name');
}
