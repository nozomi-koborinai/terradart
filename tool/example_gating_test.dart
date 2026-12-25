import 'dart:io';

import 'package:test/test.dart';
import 'package:yaml/yaml.dart';

import 'example_gating.dart';
import 'example_synth_gates.dart';
import 'lane_surface.dart';
import 'quickstart_slugs.dart';
import 'wrap_lanes.dart';

const _section = '# Example\n\n## Before you apply\n\nNeeds a folder.\n';

void main() {
  group('gated types', () {
    final gates = ApplyGates.parse('''
types:
  google_folder: needs an organization
  google_alloydb_*: billed by the hour
known_violations:
  old_quickstart:
    google_folder: used it before this check
''');

    List<String> check(
      Map<String, dynamic> synth, {
      String slug = 'new_quickstart',
      String readme = '# Example\n',
    }) {
      final errors = <String>[];
      checkExampleGating(
        slug: slug,
        synth: synth,
        readme: readme,
        gates: gates,
        errors: errors,
      );
      return errors;
    }

    Map<String, dynamic> using(String type, {String block = 'resource'}) => {
      block: <String, dynamic>{
        type: {'a': <String, dynamic>{}},
      },
    };

    test('need a README with the section', () {
      expect(check(using('google_folder')), [
        allOf(
          contains('examples/new_quickstart: google_folder'),
          contains('needs an organization'),
        ),
      ]);
      expect(check(using('google_folder'), readme: _section), isEmpty);
      expect(check(using('google_pubsub_topic')), isEmpty);
    });

    test('cover data sources, IAM adjuncts and globs', () {
      expect(check(using('google_folder', block: 'data')), hasLength(1));
      expect(check(using('google_folder_iam_member')), hasLength(1));
      expect(check(using('google_alloydb_cluster')), hasLength(1));
      expect(check(using('google_folder_contact')), isEmpty);
    });

    test('the section says something, and a coverage stack says never', () {
      expect(
        check(
          using('google_folder'),
          readme: '# Example\n\n## Before you apply\n\n## Run\n\nSynth it.\n',
        ),
        [contains('is empty')],
      );
      const leftover = 'google_leftover_quickstart';
      expect(check(const {}, slug: leftover, readme: _section), [
        contains('Never apply'),
      ]);
      expect(
        check(
          const {},
          slug: leftover,
          readme: '$_section\n**Never apply** this stack.\n',
        ),
        isEmpty,
      );
    });

    test('a known violation passes until it is fixed', () {
      const old = 'old_quickstart';
      expect(check(using('google_folder'), slug: old), isEmpty);
      expect(check(using('google_pubsub_topic'), slug: old), [
        contains('stale known_violations entry'),
      ]);
      expect(check(using('google_folder'), slug: old, readme: _section), [
        contains('stale known_violations entry'),
      ]);
    });

    test('an entry needs a reason and has to name something', () {
      expect(
        () => ApplyGates.parse('types:\n  google_folder:\n'),
        throwsFormatException,
      );
      final errors = <String>[];
      checkApplyGateEntries(
        gates: gates,
        catalogTypes: {'google_folder', 'google_pubsub_topic'},
        slugs: {'new_quickstart'},
        errors: errors,
      );
      expect(errors, [
        contains('google_alloydb_* gates no catalog type'),
        contains('names no example: old_quickstart'),
      ]);
    });
  });

  test('$applyGatesPath names catalog types and examples', () {
    final errors = <String>[];
    checkApplyGateEntries(
      gates: loadApplyGates(),
      catalogTypes: {
        for (final path in laneCatalogPaths(
          parseWrapLanes(File(providersPath).readAsStringSync()),
        ))
          for (final entry in parseCatalogEntries(
            File(path).readAsStringSync(),
          ))
            entry.tfType,
      },
      slugs: quickstartSlugs().toSet(),
      errors: errors,
    );
    expect(errors, isEmpty, reason: errors.join('\n'));
  });

  group('apply-time example debt', () {
    List<String> check(Map<String, String> debt, List<String> capped) {
      final errors = <String>[];
      checkApplyTimeDebt(debt: debt, capped: capped, errors: errors);
      return errors;
    }

    test('a new entry fails, whatever words the reason uses', () {
      for (final reason in [
        'never_apply: needs a cluster',
        r'gcp-cost: $0.065/h',
        'billed hourly',
        'needs an entitlement',
        'requires an organization',
        'cannot be applied on a standalone project',
        'create failed 400 on terradart-validate',
      ]) {
        expect(check({'GoogleFoo': reason}, []), [
          contains('GoogleFoo has an apply-time reason'),
        ], reason: reason);
      }
    });

    test('a synth, validate or machine-checked reason passes', () {
      for (final reason in [
        'provider bug: every configuration fails validate',
        'synth rejects a literal in the sensitive secret_data field',
        'iam-adjunct-debt: sibling GoogleOrganizationIamMember, organization',
        'awaiting-example: google_billing_foo added in hashicorp/google 9.0.0',
      ]) {
        expect(check({'GoogleFoo': reason}, []), isEmpty, reason: reason);
      }
    });

    test('a paid-down entry leaves the cap', () {
      expect(check({'GoogleFoo': 'billed hourly'}, ['GoogleFoo']), isEmpty);
      expect(check({}, ['GoogleFoo']), [contains('delete it here too')]);
    });

    test('tool/example_debt.yaml stays within $applyTimeDebtPath', () {
      final errors = <String>[];
      final debt = exampleDebt(errors);
      final cap =
          loadYaml(File(applyTimeDebtPath).readAsStringSync()) as YamlMap;
      checkApplyTimeDebt(
        debt: debt,
        capped: (cap['factories'] as YamlList).cast<String>(),
        errors: errors,
      );
      expect(errors, isEmpty, reason: errors.join('\n'));
    });
  });
}
