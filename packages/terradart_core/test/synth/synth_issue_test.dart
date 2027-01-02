import 'dart:io';

import 'package:terradart_core/src/synth/synth_issue.dart';
import 'package:test/test.dart';

void main() {
  const cases = <(SynthIssue, String, Map<String, Object>)>[
    (NoProviders(), 'no_providers', {}),
    (
      MissingProvider(address: 'a.b', provider: 'a'),
      'missing_provider',
      {'provider': 'a', 'unregisteredInstance': false},
    ),
    (
      ProviderConflict(provider: 'a', reason: 'r'),
      'provider_conflict',
      {'provider': 'a'},
    ),
    (
      UndeclaredVariable(address: 'a.b', name: 'n'),
      'undeclared_variable',
      {'name': 'n'},
    ),
    (
      UnregisteredReference(address: 'a.b', target: 'a.c'),
      'unregistered_reference',
      {'target': 'a.c'},
    ),
    (
      SensitiveLiteral(address: 'a.b', field: 'f'),
      'sensitive_literal',
      {'field': 'f'},
    ),
    (
      SensitiveOutput(name: 'n', reads: 'var.s'),
      'sensitive_output',
      {'name': 'n', 'reads': 'var.s'},
    ),
    (
      InvalidTimeout(address: 'a.b', operation: 'create', value: '-5m'),
      'invalid_timeout',
      {'operation': 'create', 'value': '-5m'},
    ),
    (InvalidLifecycle(address: 'a.b', reason: 'r'), 'invalid_lifecycle', {}),
    (
      InvalidMoveTarget(from: 'a.b', to: 'a.c'),
      'invalid_move_target',
      {'from': 'a.b', 'to': 'a.c'},
    ),
    (
      UnresolvableConstant(name: 'n', reason: 'r'),
      'unresolvable_constant',
      {'name': 'n'},
    ),
    (
      InvalidDartDefineOutput(name: 'n', reason: 'r'),
      'invalid_dart_define_output',
      {'name': 'n'},
    ),
  ];

  test('every kind of issue encodes its code and facts', () {
    for (final (issue, code, facts) in cases) {
      expect(encodeSynthIssue(issue), {
        'code': code,
        'address': issue.address,
        'message': issue.message,
        ...facts,
      });
    }
  });

  test('the cases cover every kind of issue', () {
    final source = File('lib/src/synth/synth_issue.dart').readAsStringSync();
    final declared = RegExp(
      r'class (\w+) extends SynthIssue',
    ).allMatches(source).map((m) => m[1]).toSet();
    expect({
      for (final (issue, _, _) in cases) '${issue.runtimeType}',
    }, declared);
  });
}
