import 'package:test/test.dart';

import 'check_example_topology.dart';

void main() {
  group('topologyErrors', () {
    const lonely = {'google_x.main': 'google_x'};

    List<String> errors({
      Set<String> strict = const {},
      Map<String, String> notStrict = const {},
      required Map<String, Map<String, String>> unwired,
    }) => topologyErrors((
      strict: strict,
      notStrict: notStrict,
      mustBeReferenced: const {'google_x'},
    ), unwired);

    test('takes a wired strict example and an unwired listed one', () {
      expect(
        errors(
          strict: {'a_quickstart'},
          notStrict: {'b_quickstart': 'the resource is the whole example'},
          unwired: {'a_quickstart': {}, 'b_quickstart': lonely},
        ),
        isEmpty,
      );
    });

    test('fails on an example in neither list', () {
      expect(errors(unwired: {'a_quickstart': {}, 'b_quickstart': lonely}), [
        allOf(startsWith('examples/a_quickstart: '), contains('`strict`')),
        allOf(
          startsWith('examples/b_quickstart: google_x.main '),
          contains('wire it'),
        ),
      ]);
    });

    test('fails on an unreferenced resource of a strict example', () {
      expect(
        errors(strict: {'a_quickstart'}, unwired: {'a_quickstart': lonely}),
        [contains('google_x.main is not referenced')],
      );
    });

    test('fails on a listed example that is wired now', () {
      expect(
        errors(
          notStrict: {'a_quickstart': 'was unwired'},
          unwired: {'a_quickstart': {}},
        ),
        [allOf(contains('stale'), contains('move it to `strict`'))],
      );
    });

    test('fails on a listed example without a reason', () {
      expect(
        errors(
          notStrict: {'a_quickstart': ' '},
          unwired: {'a_quickstart': lonely},
        ),
        [contains('needs a reason')],
      );
    });

    test('fails on an example in both lists and on one that is gone', () {
      expect(
        errors(
          strict: {'a_quickstart', 'gone_quickstart'},
          notStrict: {'a_quickstart': 'why', 'lost_quickstart': 'why'},
          unwired: {'a_quickstart': {}},
        ),
        [
          contains('gone_quickstart, which is not an example'),
          contains('keep one'),
          contains('lost_quickstart, which is not an example'),
        ],
      );
    });
  });
}
