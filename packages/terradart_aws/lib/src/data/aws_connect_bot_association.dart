// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../connect/aws_connect_bot_association.dart';
import '../connect/aws_connect_instance.dart' show AwsConnectInstance;
import '../lex/aws_lex_bot.dart' show AwsLexBot;

/// Sensitive field paths for `aws_connect_bot_association`.
const Set<String> _awsConnectBotAssociationSensitive = <String>{};

/// Typed helper for the `lex_bot` block of
/// `aws_connect_bot_association` (derived from provider schema).
@immutable
final class DataConnectBotAssociationLexBot {
  const DataConnectBotAssociationLexBot({this.lexRegion, required this.name});

  final TfArg<String>? lexRegion;

  final RefTo<AwsLexBot> name;

  @internal
  Map<String, Object?> encode() => {
    'lex_region': ?lexRegion?.toTfJson(),
    'name': name.encodeAs('name').toTfJson(),
  };
}

/// Factory wrapper for `aws_connect_bot_association`.
final class DataAwsConnectBotAssociation extends Data {
  DataAwsConnectBotAssociation(
    super.localName, {
    required RefTo<AwsConnectInstance> instanceId,
    TfArg<String>? region,
    required DataConnectBotAssociationLexBot lexBot,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'instance_id': instanceId.encodeAs('id'),
           'region': ?region,
           'lex_bot': TfArg.literal(lexBot.encode()),
         },
       );

  static const String tfType = 'aws_connect_bot_association';

  @override
  Set<String> get sensitiveFields => _awsConnectBotAssociationSensitive;

  /// A reference to the `aws_connect_bot_association` this data source reads, for
  /// arguments typed `RefTo<AwsConnectBotAssociation>`.
  RefTo<AwsConnectBotAssociation> get ref => refAs<AwsConnectBotAssociation>();

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `instance_id` attribute.
  TfRef<String> get instanceId => TfRef.attribute<String>(this, 'instance_id');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
