// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../connect/aws_connect_instance.dart' show AwsConnectInstance;
import '../connect/aws_connect_quick_connect.dart';

/// Sensitive field paths for `aws_connect_quick_connect`.
const Set<String> _awsConnectQuickConnectSensitive = <String>{};

/// Factory wrapper for `aws_connect_quick_connect`.
final class DataAwsConnectQuickConnect extends Data {
  DataAwsConnectQuickConnect(
    super.localName, {
    required RefTo<AwsConnectInstance> instanceId,
    TfArg<String>? name,
    TfArg<String>? quickConnectId,
    TfArg<String>? region,
    TfArg<Map<String, String>>? tags,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'instance_id': instanceId.encodeAs('id'),
           'name': ?name,
           'quick_connect_id': ?quickConnectId,
           'region': ?region,
           'tags': ?tags,
         },
       );

  static const String tfType = 'aws_connect_quick_connect';

  @override
  Set<String> get sensitiveFields => _awsConnectQuickConnectSensitive;

  /// A reference to the `aws_connect_quick_connect` this data source reads, for
  /// arguments typed `RefTo<AwsConnectQuickConnect>`.
  RefTo<AwsConnectQuickConnect> get ref => refAs<AwsConnectQuickConnect>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `quick_connect_config` attribute.
  TfRef<List<Map<String, Object?>>> get quickConnectConfig =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'quick_connect_config');

  /// Reference to `instance_id` attribute.
  TfRef<String> get instanceId => TfRef.attribute<String>(this, 'instance_id');

  /// Reference to `quick_connect_id` attribute.
  TfRef<String> get quickConnectId =>
      TfRef.attribute<String>(this, 'quick_connect_id');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');
}
