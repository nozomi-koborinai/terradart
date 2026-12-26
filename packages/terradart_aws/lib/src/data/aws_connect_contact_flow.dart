// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../connect/aws_connect_contact_flow.dart';
import '../connect/aws_connect_instance.dart' show AwsConnectInstance;

/// Sensitive field paths for `aws_connect_contact_flow`.
const Set<String> _awsConnectContactFlowSensitive = <String>{};

/// Factory wrapper for `aws_connect_contact_flow`.
final class DataAwsConnectContactFlow extends Data {
  DataAwsConnectContactFlow(
    super.localName, {
    TfArg<String>? contactFlowId,
    required RefTo<AwsConnectInstance> instanceId,
    TfArg<String>? name,
    TfArg<String>? region,
    TfArg<Map<String, String>>? tags,
    TfArg<String>? type,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'contact_flow_id': ?contactFlowId,
           'instance_id': instanceId.encodeAs('id'),
           'name': ?name,
           'region': ?region,
           'tags': ?tags,
           'type': ?type,
         },
       );

  static const String tfType = 'aws_connect_contact_flow';

  @override
  Set<String> get sensitiveFields => _awsConnectContactFlowSensitive;

  /// A reference to the `aws_connect_contact_flow` this data source reads, for
  /// arguments typed `RefTo<AwsConnectContactFlow>`.
  RefTo<AwsConnectContactFlow> get ref => refAs<AwsConnectContactFlow>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `content` attribute.
  TfRef<String> get content => TfRef.attribute<String>(this, 'content');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `contact_flow_id` attribute.
  TfRef<String> get contactFlowId =>
      TfRef.attribute<String>(this, 'contact_flow_id');

  /// Reference to `instance_id` attribute.
  TfRef<String> get instanceId => TfRef.attribute<String>(this, 'instance_id');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');

  /// Reference to `type` attribute.
  TfRef<String> get type => TfRef.attribute<String>(this, 'type');
}
