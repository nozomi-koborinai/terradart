// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../lex/aws_lex_bot.dart' show AwsLexBot;
import '../lex/aws_lex_bot_alias.dart';

/// Sensitive field paths for `aws_lex_bot_alias`.
const Set<String> _awsLexBotAliasSensitive = <String>{};

/// Factory wrapper for `aws_lex_bot_alias`.
final class DataAwsLexBotAlias extends Data {
  DataAwsLexBotAlias(
    super.localName, {
    required RefTo<AwsLexBot> botName,
    required TfArg<String> name,
    TfArg<String>? region,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'bot_name': botName.encodeAs('name'),
           'name': name,
           'region': ?region,
         },
       );

  static const String tfType = 'aws_lex_bot_alias';

  @override
  Set<String> get sensitiveFields => _awsLexBotAliasSensitive;

  /// A reference to the `aws_lex_bot_alias` this data source reads, for
  /// arguments typed `RefTo<AwsLexBotAlias>`.
  RefTo<AwsLexBotAlias> get ref => refAs<AwsLexBotAlias>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `bot_version` attribute.
  TfRef<String> get botVersion => TfRef.attribute<String>(this, 'bot_version');

  /// Reference to `checksum` attribute.
  TfRef<String> get checksum => TfRef.attribute<String>(this, 'checksum');

  /// Reference to `created_date` attribute.
  TfRef<String> get createdDate =>
      TfRef.attribute<String>(this, 'created_date');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `last_updated_date` attribute.
  TfRef<String> get lastUpdatedDate =>
      TfRef.attribute<String>(this, 'last_updated_date');

  /// Reference to `bot_name` attribute.
  TfRef<String> get botName => TfRef.attribute<String>(this, 'bot_name');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
