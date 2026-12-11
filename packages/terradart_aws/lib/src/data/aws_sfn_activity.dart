// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../sfn/aws_sfn_activity.dart';

/// Sensitive field paths for `aws_sfn_activity`.
const Set<String> _awsSfnActivitySensitive = <String>{};

/// Factory wrapper for `aws_sfn_activity`.
final class DataAwsSfnActivity extends Data {
  DataAwsSfnActivity(
    super.localName, {
    TfArg<String>? arn,
    TfArg<String>? name,
    TfArg<String>? region,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {'arn': ?arn, 'name': ?name, 'region': ?region},
       );

  static const String tfType = 'aws_sfn_activity';

  @override
  Set<String> get sensitiveFields => _awsSfnActivitySensitive;

  /// A reference to the `aws_sfn_activity` this data source reads, for
  /// arguments typed `RefTo<AwsSfnActivity>`.
  RefTo<AwsSfnActivity> get ref => refAs<AwsSfnActivity>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `creation_date` attribute.
  TfRef<String> get creationDate =>
      TfRef.attribute<String>(this, 'creation_date');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
