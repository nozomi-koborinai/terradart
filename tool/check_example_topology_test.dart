import 'package:test/test.dart';

import 'check_example_topology.dart';

void main() {
  group('topologyErrors', () {
    const lonely = {'google_x.main': 'google_x'};

    test('takes a wired example that no list names', () {
      expect(topologyErrors({}, {'a_quickstart': {}}), isEmpty);
    });

    test('takes an unwired example with a reason', () {
      expect(
        topologyErrors(
          {'a_quickstart': 'the resource is the whole example'},
          {'a_quickstart': lonely},
        ),
        isEmpty,
      );
    });

    test('fails on an unwired example that no list names', () {
      expect(topologyErrors({}, {'a_quickstart': lonely}), [
        allOf(
          startsWith('examples/a_quickstart: google_x.main '),
          contains('wire it through a `ref`'),
          contains('`exceptions`'),
        ),
      ]);
    });

    test('fails on an exception that is wired now', () {
      expect(
        topologyErrors({'a_quickstart': 'was unwired'}, {'a_quickstart': {}}),
        [allOf(contains('stale'), contains('remove the line'))],
      );
    });

    test('fails on an exception without a reason', () {
      expect(topologyErrors({'a_quickstart': ' '}, {'a_quickstart': lonely}), [
        contains('needs a reason'),
      ]);
    });

    test('fails on an exception for an example that is gone', () {
      expect(topologyErrors({'gone_quickstart': 'why'}, {}), [
        contains('gone_quickstart, which is not an example'),
      ]);
    });
  });
}
