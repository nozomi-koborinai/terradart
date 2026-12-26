// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../iot/aws_iot_thing.dart' show AwsIotThing;

/// Sensitive field paths for `aws_iot_thing_principal_attachment`.
const Set<String> _awsIotThingPrincipalAttachmentSensitive = <String>{};

/// Iot Thing Principal Attachment Thing Principal enum for `thing_principal_type`.
extension type const IotThingPrincipalAttachmentThingPrincipalType._(
  TfArg<String> _
)
    implements TfArg<String> {
  IotThingPrincipalAttachmentThingPrincipalType.variable(String name)
    : this._(TfArg.variable(name));
  IotThingPrincipalAttachmentThingPrincipalType.expression(String template)
    : this._(TfArg.expression(template));
  const IotThingPrincipalAttachmentThingPrincipalType.arg(TfArg<String> arg)
    : this._(arg);

  static const exclusiveThing = IotThingPrincipalAttachmentThingPrincipalType._(
    TfArgLiteral('EXCLUSIVE_THING'),
  );
  static const nonExclusiveThing =
      IotThingPrincipalAttachmentThingPrincipalType._(
        TfArgLiteral('NON_EXCLUSIVE_THING'),
      );

  static const List<IotThingPrincipalAttachmentThingPrincipalType> values = [
    exclusiveThing,
    nonExclusiveThing,
  ];
}

/// Factory wrapper for `aws_iot_thing_principal_attachment`.
final class AwsIotThingPrincipalAttachment extends Resource {
  AwsIotThingPrincipalAttachment(
    super.localName, {
    required TfArg<String> principal,
    TfArg<String>? region,
    required RefTo<AwsIotThing> thing,
    IotThingPrincipalAttachmentThingPrincipalType? thingPrincipalType,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'principal': principal,
           'region': ?region,
           'thing': thing.encodeAs('name'),
           'thing_principal_type': ?thingPrincipalType,
         },
       );

  static const String tfType = 'aws_iot_thing_principal_attachment';

  @override
  Set<String> get sensitiveFields => _awsIotThingPrincipalAttachmentSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsIotThingPrincipalAttachment>`.
  RefTo<AwsIotThingPrincipalAttachment> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `principal` attribute.
  TfRef<String> get principal => TfRef.attribute<String>(this, 'principal');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `thing` attribute.
  TfRef<String> get thing => TfRef.attribute<String>(this, 'thing');

  /// Reference to `thing_principal_type` attribute.
  TfRef<String> get thingPrincipalType =>
      TfRef.attribute<String>(this, 'thing_principal_type');
}
