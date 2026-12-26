// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../sfn/aws_sfn_alias.dart';
import '../sfn/aws_sfn_state_machine.dart' show AwsSfnStateMachine;

/// Sensitive field paths for `aws_sfn_alias`.
const Set<String> _awsSfnAliasSensitive = <String>{};

/// Factory wrapper for `aws_sfn_alias`.
final class DataAwsSfnAlias extends Data {
  DataAwsSfnAlias(
    super.localName, {
    TfArg<String>? description,
    required TfArg<String> name,
    TfArg<String>? region,
    required RefTo<AwsSfnStateMachine> statemachineArn,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'description': ?description,
           'name': name,
           'region': ?region,
           'statemachine_arn': statemachineArn.encodeAs('arn'),
         },
       );

  static const String tfType = 'aws_sfn_alias';

  @override
  Set<String> get sensitiveFields => _awsSfnAliasSensitive;

  /// A reference to the `aws_sfn_alias` this data source reads, for
  /// arguments typed `RefTo<AwsSfnAlias>`.
  RefTo<AwsSfnAlias> get ref => refAs<AwsSfnAlias>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `creation_date` attribute.
  TfRef<String> get creationDate =>
      TfRef.attribute<String>(this, 'creation_date');

  /// Reference to `routing_configuration` attribute.
  TfRef<List<Map<String, Object?>>> get routingConfiguration =>
      TfRef.attribute<List<Map<String, Object?>>>(
        this,
        'routing_configuration',
      );

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `statemachine_arn` attribute.
  TfRef<String> get statemachineArn =>
      TfRef.attribute<String>(this, 'statemachine_arn');
}
