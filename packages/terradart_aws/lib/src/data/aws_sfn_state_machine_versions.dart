// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../sfn/aws_sfn_state_machine.dart' show AwsSfnStateMachine;

/// Sensitive field paths for `aws_sfn_state_machine_versions`.
const Set<String> _awsSfnStateMachineVersionsSensitive = <String>{};

/// Factory wrapper for `aws_sfn_state_machine_versions`.
final class DataAwsSfnStateMachineVersions extends Data {
  DataAwsSfnStateMachineVersions(
    super.localName, {
    TfArg<String>? region,
    required RefTo<AwsSfnStateMachine> statemachineArn,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'region': ?region,
           'statemachine_arn': statemachineArn.encodeAs('arn'),
         },
       );

  static const String tfType = 'aws_sfn_state_machine_versions';

  @override
  Set<String> get sensitiveFields => _awsSfnStateMachineVersionsSensitive;

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `statemachine_versions` attribute.
  TfRef<List<String>> get statemachineVersions =>
      TfRef.attribute<List<String>>(this, 'statemachine_versions');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `statemachine_arn` attribute.
  TfRef<String> get statemachineArn =>
      TfRef.attribute<String>(this, 'statemachine_arn');
}
