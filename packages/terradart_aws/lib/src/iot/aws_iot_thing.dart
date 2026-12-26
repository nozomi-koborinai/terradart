// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../iot/aws_iot_thing_type.dart' show AwsIotThingType;

/// Sensitive field paths for `aws_iot_thing`.
const Set<String> _awsIotThingSensitive = <String>{};

/// Factory wrapper for `aws_iot_thing`.
final class AwsIotThing extends Resource {
  AwsIotThing(
    super.localName, {
    TfArg<Map<String, String>>? attributes,
    required TfArg<String> name,
    TfArg<String>? region,
    RefTo<AwsIotThingType>? thingTypeName,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'attributes': ?attributes,
           'name': name,
           'region': ?region,
           'thing_type_name': ?thingTypeName?.encodeAs('name'),
         },
       );

  static const String tfType = 'aws_iot_thing';

  @override
  Set<String> get sensitiveFields => _awsIotThingSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsIotThing>`.
  RefTo<AwsIotThing> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `default_client_id` attribute.
  TfRef<String> get defaultClientId =>
      TfRef.attribute<String>(this, 'default_client_id');

  /// Reference to `version` attribute.
  TfRef<num> get version => TfRef.attribute<num>(this, 'version');

  /// Reference to `attributes` attribute.
  TfRef<Map<String, String>> get attributes =>
      TfRef.attribute<Map<String, String>>(this, 'attributes');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `thing_type_name` attribute.
  TfRef<String> get thingTypeName =>
      TfRef.attribute<String>(this, 'thing_type_name');
}
