// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../contact/google_contact_center_insights_qa_scorecard.dart'
    show GoogleContactCenterInsightsQaScorecard;
import '../contact/google_contact_center_insights_qa_scorecard_revision.dart'
    show GoogleContactCenterInsightsQaScorecardRevision;

/// Sensitive field paths for `google_contact_center_insights_qa_question`.
const Set<String> _googleContactCenterInsightsQaQuestionSensitive = <String>{};

/// Contact Center Insights Qa Question enum for `question_type`.
extension type const ContactCenterInsightsQaQuestionType._(TfArg<String> _)
    implements TfArg<String> {
  ContactCenterInsightsQaQuestionType.variable(String name)
    : this._(TfArg.variable(name));
  ContactCenterInsightsQaQuestionType.expression(String template)
    : this._(TfArg.expression(template));
  const ContactCenterInsightsQaQuestionType.arg(TfArg<String> arg)
    : this._(arg);

  static const customizable = ContactCenterInsightsQaQuestionType._(
    TfArgLiteral('CUSTOMIZABLE'),
  );
  static const predefined = ContactCenterInsightsQaQuestionType._(
    TfArgLiteral('PREDEFINED'),
  );

  static const List<ContactCenterInsightsQaQuestionType> values = [
    customizable,
    predefined,
  ];
}

/// Typed helper for the `answer_choices` block of
/// `google_contact_center_insights_qa_question` (derived from provider schema).
@immutable
final class ContactCenterInsightsQaQuestionAnswerChoices {
  const ContactCenterInsightsQaQuestionAnswerChoices({
    this.boolValue,
    this.key,
    this.naValue,
    this.numValue,
    this.score,
    this.strValue,
  });

  final TfArg<bool>? boolValue;

  final TfArg<String>? key;

  final TfArg<bool>? naValue;

  final TfArg<num>? numValue;

  final TfArg<num>? score;

  final TfArg<String>? strValue;

  @internal
  Map<String, Object?> encode() => {
    'bool_value': ?boolValue?.toTfJson(),
    'key': ?key?.toTfJson(),
    'na_value': ?naValue?.toTfJson(),
    'num_value': ?numValue?.toTfJson(),
    'score': ?score?.toTfJson(),
    'str_value': ?strValue?.toTfJson(),
  };
}

/// Typed helper for the `predefined_question_config` block of
/// `google_contact_center_insights_qa_question` (derived from provider schema).
@immutable
final class ContactCenterInsightsQaQuestionPredefinedQuestionConfig {
  const ContactCenterInsightsQaQuestionPredefinedQuestionConfig({this.type});

  final ContactCenterInsightsQaQuestionPredefinedQuestionConfigType? type;

  @internal
  Map<String, Object?> encode() => {'type': ?type?.toTfJson()};
}

/// `type` — derived from the provider schema description.
extension type const ContactCenterInsightsQaQuestionPredefinedQuestionConfigType._(
  TfArg<String> _
)
    implements TfArg<String> {
  ContactCenterInsightsQaQuestionPredefinedQuestionConfigType.variable(
    String name,
  ) : this._(TfArg.variable(name));
  ContactCenterInsightsQaQuestionPredefinedQuestionConfigType.expression(
    String template,
  ) : this._(TfArg.expression(template));
  const ContactCenterInsightsQaQuestionPredefinedQuestionConfigType.arg(
    TfArg<String> arg,
  ) : this._(arg);

  static const conversationOutcome =
      ContactCenterInsightsQaQuestionPredefinedQuestionConfigType._(
        TfArgLiteral('CONVERSATION_OUTCOME'),
      );
  static const conversationOutcomeEscalationInitiatorRole =
      ContactCenterInsightsQaQuestionPredefinedQuestionConfigType._(
        TfArgLiteral('CONVERSATION_OUTCOME_ESCALATION_INITIATOR_ROLE'),
      );
  static const conversationOutcomeAiAversion =
      ContactCenterInsightsQaQuestionPredefinedQuestionConfigType._(
        TfArgLiteral('CONVERSATION_OUTCOME_AI_AVERSION'),
      );
  static const conversationOutcomeEscalationReason =
      ContactCenterInsightsQaQuestionPredefinedQuestionConfigType._(
        TfArgLiteral('CONVERSATION_OUTCOME_ESCALATION_REASON'),
      );

  static const List<ContactCenterInsightsQaQuestionPredefinedQuestionConfigType>
  values = [
    conversationOutcome,
    conversationOutcomeEscalationInitiatorRole,
    conversationOutcomeAiAversion,
    conversationOutcomeEscalationReason,
  ];
}

/// Typed helper for the `qa_question_data_options` block of
/// `google_contact_center_insights_qa_question` (derived from provider schema).
@immutable
final class ContactCenterInsightsQaQuestionDataOptions {
  const ContactCenterInsightsQaQuestionDataOptions({
    this.conversationDataOptions,
  });

  final ContactCenterInsightsQaQuestionConversationDataOptions?
  conversationDataOptions;

  @internal
  Map<String, Object?> encode() => {
    'conversation_data_options': ?conversationDataOptions?.encode(),
  };
}

/// Typed helper for the `qa_question_data_options.conversation_data_options` block of
/// `google_contact_center_insights_qa_question` (derived from provider schema).
@immutable
final class ContactCenterInsightsQaQuestionConversationDataOptions {
  const ContactCenterInsightsQaQuestionConversationDataOptions({
    this.includeDialogflowInteractionData,
  });

  final TfArg<bool>? includeDialogflowInteractionData;

  @internal
  Map<String, Object?> encode() => {
    'include_dialogflow_interaction_data': ?includeDialogflowInteractionData
        ?.toTfJson(),
  };
}

/// Typed helper for the `tuning_metadata` block of
/// `google_contact_center_insights_qa_question` (derived from provider schema).
@immutable
final class ContactCenterInsightsQaQuestionTuningMetadata {
  const ContactCenterInsightsQaQuestionTuningMetadata({
    this.datasetValidationWarnings,
    this.totalValidLabelCount,
    this.tuningError,
  });

  final List<ContactCenterInsightsQaQuestionDatasetValidationWarnings>?
  datasetValidationWarnings;

  final TfArg<String>? totalValidLabelCount;

  final TfArg<String>? tuningError;

  @internal
  Map<String, Object?> encode() => {
    'dataset_validation_warnings': ?datasetValidationWarnings?.toTfJson(),
    'total_valid_label_count': ?totalValidLabelCount?.toTfJson(),
    'tuning_error': ?tuningError?.toTfJson(),
  };
}

/// `dataset_validation_warnings` — derived from the provider schema description.
extension type const ContactCenterInsightsQaQuestionDatasetValidationWarnings._(
  TfArg<String> _
)
    implements TfArg<String> {
  ContactCenterInsightsQaQuestionDatasetValidationWarnings.variable(String name)
    : this._(TfArg.variable(name));
  ContactCenterInsightsQaQuestionDatasetValidationWarnings.expression(
    String template,
  ) : this._(TfArg.expression(template));
  const ContactCenterInsightsQaQuestionDatasetValidationWarnings.arg(
    TfArg<String> arg,
  ) : this._(arg);
  ContactCenterInsightsQaQuestionDatasetValidationWarnings.allOf(
    TfArg<List<String>> whole,
  ) : this._(TfArgAll(whole));

  static const tooManyInvalidFeedbackLabels =
      ContactCenterInsightsQaQuestionDatasetValidationWarnings._(
        TfArgLiteral('TOO_MANY_INVALID_FEEDBACK_LABELS'),
      );
  static const insufficientFeedbackLabels =
      ContactCenterInsightsQaQuestionDatasetValidationWarnings._(
        TfArgLiteral('INSUFFICIENT_FEEDBACK_LABELS'),
      );
  static const insufficientFeedbackLabelsPerAnswer =
      ContactCenterInsightsQaQuestionDatasetValidationWarnings._(
        TfArgLiteral('INSUFFICIENT_FEEDBACK_LABELS_PER_ANSWER'),
      );
  static const allFeedbackLabelsHaveTheSameAnswer =
      ContactCenterInsightsQaQuestionDatasetValidationWarnings._(
        TfArgLiteral('ALL_FEEDBACK_LABELS_HAVE_THE_SAME_ANSWER'),
      );

  static const List<ContactCenterInsightsQaQuestionDatasetValidationWarnings>
  values = [
    tooManyInvalidFeedbackLabels,
    insufficientFeedbackLabels,
    insufficientFeedbackLabelsPerAnswer,
    allFeedbackLabelsHaveTheSameAnswer,
  ];
}

/// Factory wrapper for `google_contact_center_insights_qa_question`.
///
/// A single question to be scored by the Insights QA feature.
///
/// QA question under a Contact Center AI Insights scorecard revision.
///
/// Enable `contactcenterinsights.googleapis.com` via [GoogleProjectService]
/// before apply. [qaScorecard] and [revision] are path id segments (not full
/// resource names). Pair with [GoogleContactCenterInsightsQaScorecardRevision]
/// for a runnable scorecard → revision → question chain.
final class GoogleContactCenterInsightsQaQuestion extends Resource {
  GoogleContactCenterInsightsQaQuestion(
    super.localName, {
    required TfArg<String> location,
    required RefTo<GoogleContactCenterInsightsQaScorecard> qaScorecard,
    required RefTo<GoogleContactCenterInsightsQaScorecardRevision> revision,
    TfArg<String>? questionBody,
    ContactCenterInsightsQaQuestionType? questionType,
    TfArg<String>? abbreviation,
    TfArg<String>? answerInstructions,
    List<ContactCenterInsightsQaQuestionAnswerChoices>? answerChoices,
    TfArg<num>? order,
    TfArg<List<String>>? tags,
    ContactCenterInsightsQaQuestionPredefinedQuestionConfig?
    predefinedQuestionConfig,
    ContactCenterInsightsQaQuestionDataOptions? qaQuestionDataOptions,
    ContactCenterInsightsQaQuestionTuningMetadata? tuningMetadata,
    TfArg<String>? project,
    TfArg<String>? deletionPolicy,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'location': location,
           'qa_scorecard': qaScorecard.encodeAs('qa_scorecard_id'),
           'revision': revision.encodeAs('qa_scorecard_revision_id'),
           'question_body': ?questionBody,
           'question_type': ?questionType,
           'abbreviation': ?abbreviation,
           'answer_instructions': ?answerInstructions,
           if (answerChoices != null)
             'answer_choices': TfArg.literal([
               for (final e in answerChoices) e.encode(),
             ]),
           'order': ?order,
           'tags': ?tags,
           if (predefinedQuestionConfig != null)
             'predefined_question_config': TfArg.literal(
               predefinedQuestionConfig.encode(),
             ),
           if (qaQuestionDataOptions != null)
             'qa_question_data_options': TfArg.literal(
               qaQuestionDataOptions.encode(),
             ),
           if (tuningMetadata != null)
             'tuning_metadata': TfArg.literal(tuningMetadata.encode()),
           'project': ?project,
           'deletion_policy': ?deletionPolicy,
         },
       );

  static const String tfType = 'google_contact_center_insights_qa_question';

  @override
  Set<String> get sensitiveFields =>
      _googleContactCenterInsightsQaQuestionSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleContactCenterInsightsQaQuestion>`.
  RefTo<GoogleContactCenterInsightsQaQuestion> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `create_time` attribute.
  TfRef<String> get createTime => TfRef.attribute<String>(this, 'create_time');

  /// Reference to `update_time` attribute.
  TfRef<String> get updateTime => TfRef.attribute<String>(this, 'update_time');

  /// Reference to `abbreviation` attribute.
  TfRef<String> get abbreviation =>
      TfRef.attribute<String>(this, 'abbreviation');

  /// Reference to `answer_instructions` attribute.
  TfRef<String> get answerInstructions =>
      TfRef.attribute<String>(this, 'answer_instructions');

  /// Reference to `deletion_policy` attribute.
  TfRef<String> get deletionPolicy =>
      TfRef.attribute<String>(this, 'deletion_policy');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `order` attribute.
  TfRef<num> get order => TfRef.attribute<num>(this, 'order');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');

  /// Reference to `qa_scorecard` attribute.
  TfRef<String> get qaScorecard =>
      TfRef.attribute<String>(this, 'qa_scorecard');

  /// Reference to `question_body` attribute.
  TfRef<String> get questionBody =>
      TfRef.attribute<String>(this, 'question_body');

  /// Reference to `question_type` attribute.
  TfRef<String> get questionType =>
      TfRef.attribute<String>(this, 'question_type');

  /// Reference to `revision` attribute.
  TfRef<String> get revision => TfRef.attribute<String>(this, 'revision');

  /// Reference to `tags` attribute.
  TfRef<List<String>> get tags => TfRef.attribute<List<String>>(this, 'tags');
}
