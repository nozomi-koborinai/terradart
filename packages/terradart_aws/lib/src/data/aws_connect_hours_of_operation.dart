// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../connect/aws_connect_hours_of_operation.dart';
import '../connect/aws_connect_instance.dart' show AwsConnectInstance;

/// Sensitive field paths for `aws_connect_hours_of_operation`.
const Set<String> _awsConnectHoursOfOperationSensitive = <String>{};

/// Factory wrapper for `aws_connect_hours_of_operation`.
final class DataAwsConnectHoursOfOperation extends Data {
  DataAwsConnectHoursOfOperation(
    super.localName, {
    TfArg<String>? hoursOfOperationId,
    required RefTo<AwsConnectInstance> instanceId,
    TfArg<String>? name,
    TfArg<String>? region,
    TfArg<Map<String, String>>? tags,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'hours_of_operation_id': ?hoursOfOperationId,
           'instance_id': instanceId.encodeAs('id'),
           'name': ?name,
           'region': ?region,
           'tags': ?tags,
         },
       );

  static const String tfType = 'aws_connect_hours_of_operation';

  @override
  Set<String> get sensitiveFields => _awsConnectHoursOfOperationSensitive;

  /// A reference to the `aws_connect_hours_of_operation` this data source reads, for
  /// arguments typed `RefTo<AwsConnectHoursOfOperation>`.
  RefTo<AwsConnectHoursOfOperation> get ref =>
      refAs<AwsConnectHoursOfOperation>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `config` attribute.
  TfRef<List<Map<String, Object?>>> get config =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'config');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `time_zone` attribute.
  TfRef<String> get timeZone => TfRef.attribute<String>(this, 'time_zone');

  /// Reference to `hours_of_operation_id` attribute.
  TfRef<String> get hoursOfOperationId =>
      TfRef.attribute<String>(this, 'hours_of_operation_id');

  /// Reference to `instance_id` attribute.
  TfRef<String> get instanceId => TfRef.attribute<String>(this, 'instance_id');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');
}
