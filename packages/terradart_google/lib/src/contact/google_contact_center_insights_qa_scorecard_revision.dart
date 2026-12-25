// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../contact/google_contact_center_insights_qa_scorecard.dart'
    show GoogleContactCenterInsightsQaScorecard;

/// Sensitive field paths for `google_contact_center_insights_qa_scorecard_revision`.
const Set<String> _googleContactCenterInsightsQaScorecardRevisionSensitive =
    <String>{};

/// Factory wrapper for `google_contact_center_insights_qa_scorecard_revision`.
///
/// A revision of a QaScorecard.
///
/// Revision of a Contact Center AI Insights QA scorecard.
///
/// Enable `contactcenterinsights.googleapis.com` via [GoogleProjectService]
/// before apply. Pass [qaScorecard] as the scorecard id segment (not the
/// full resource name). When [qaScorecardRevisionId] is omitted, the
/// provider adopts the scorecard's latest revision.
final class GoogleContactCenterInsightsQaScorecardRevision extends Resource {
  GoogleContactCenterInsightsQaScorecardRevision(
    super.localName, {
    required TfArg<String> location,
    required RefTo<GoogleContactCenterInsightsQaScorecard> qaScorecard,
    TfArg<String>? qaScorecardRevisionId,
    TfArg<String>? project,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'location': location,
           'qa_scorecard': qaScorecard.encodeAs('qa_scorecard_id'),
           'qa_scorecard_revision_id': ?qaScorecardRevisionId,
           'project': ?project,
         },
       );

  static const String tfType =
      'google_contact_center_insights_qa_scorecard_revision';

  @override
  Set<String> get sensitiveFields =>
      _googleContactCenterInsightsQaScorecardRevisionSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleContactCenterInsightsQaScorecardRevision>`.
  RefTo<GoogleContactCenterInsightsQaScorecardRevision> get ref =>
      RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `alternate_ids` attribute.
  TfRef<List<String>> get alternateIds =>
      TfRef.attribute<List<String>>(this, 'alternate_ids');

  /// Reference to `create_time` attribute.
  TfRef<String> get createTime => TfRef.attribute<String>(this, 'create_time');

  /// Reference to `snapshot` attribute.
  TfRef<List<Map<String, Object?>>> get snapshot =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'snapshot');

  /// Reference to `state` attribute.
  TfRef<String> get state => TfRef.attribute<String>(this, 'state');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');

  /// Reference to `qa_scorecard` attribute.
  TfRef<String> get qaScorecard =>
      TfRef.attribute<String>(this, 'qa_scorecard');

  /// Reference to `qa_scorecard_revision_id` attribute.
  TfRef<String> get qaScorecardRevisionId =>
      TfRef.attribute<String>(this, 'qa_scorecard_revision_id');
}
