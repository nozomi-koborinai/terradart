// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../container_analysis/google_container_analysis_note.dart'
    show GoogleContainerAnalysisNote;
import '../container_analysis/google_container_analysis_note_iam_policy.dart';

/// Sensitive field paths for `google_container_analysis_note_iam_policy`.
const Set<String> _googleContainerAnalysisNoteIamPolicySensitive = <String>{};

/// Factory wrapper for `google_container_analysis_note_iam_policy`.
///
/// Read-only data source on the apply-excluded leftover path
/// (synth + `terraform validate` only). Do not apply.
final class DataGoogleContainerAnalysisNoteIamPolicy extends Data {
  DataGoogleContainerAnalysisNoteIamPolicy(
    super.localName, {
    required RefTo<GoogleContainerAnalysisNote> note,
    TfArg<String>? project,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {'note': note.encodeAs('name'), 'project': ?project},
       );

  static const String tfType = 'google_container_analysis_note_iam_policy';

  @override
  Set<String> get sensitiveFields =>
      _googleContainerAnalysisNoteIamPolicySensitive;

  /// A reference to the `google_container_analysis_note_iam_policy` this data source reads, for
  /// arguments typed `RefTo<GoogleContainerAnalysisNoteIamPolicy>`.
  RefTo<GoogleContainerAnalysisNoteIamPolicy> get ref =>
      refAs<GoogleContainerAnalysisNoteIamPolicy>();

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `etag` attribute.
  TfRef<String> get etag => TfRef.attribute<String>(this, 'etag');

  /// Reference to `policy_data` attribute.
  TfRef<String> get policyData => TfRef.attribute<String>(this, 'policy_data');

  /// Reference to `note` attribute.
  TfRef<String> get note => TfRef.attribute<String>(this, 'note');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');
}
