// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../connect/aws_connect_instance.dart' show AwsConnectInstance;
import '../connect/aws_connect_vocabulary.dart';

/// Sensitive field paths for `aws_connect_vocabulary`.
const Set<String> _awsConnectVocabularySensitive = <String>{};

/// Exactly one of `name`, `vocabulary_id` on `data.aws_connect_vocabulary`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.name(...)`.
sealed class DataConnectVocabularyLookup {
  const DataConnectVocabularyLookup();

  /// Sets `name`.
  const factory DataConnectVocabularyLookup.name(TfArg<String> name) =
      DataConnectVocabularyLookupName;

  /// Sets `vocabulary_id`.
  const factory DataConnectVocabularyLookup.vocabularyId(
    TfArg<String> vocabularyId,
  ) = DataConnectVocabularyLookupVocabularyId;

  /// The Terraform argument this choice sets.
  @internal
  String get blockKey;

  @internal
  Map<String, Object?> encode();

  /// The resource arguments behind [encode], as the caller's
  /// [TfArg]s.
  @internal
  Map<String, TfArg<Object?>> get argMap;
}

/// The [DataConnectVocabularyLookup.name] choice: sets `name`.
final class DataConnectVocabularyLookupName
    extends DataConnectVocabularyLookup {
  const DataConnectVocabularyLookupName(this.name);

  final TfArg<String> name;

  @internal
  @override
  String get blockKey => 'name';

  @internal
  @override
  Map<String, Object?> encode() => {'name': name.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'name': name};
}

/// The [DataConnectVocabularyLookup.vocabularyId] choice: sets `vocabulary_id`.
final class DataConnectVocabularyLookupVocabularyId
    extends DataConnectVocabularyLookup {
  const DataConnectVocabularyLookupVocabularyId(this.vocabularyId);

  final TfArg<String> vocabularyId;

  @internal
  @override
  String get blockKey => 'vocabulary_id';

  @internal
  @override
  Map<String, Object?> encode() => {'vocabulary_id': vocabularyId.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'vocabulary_id': vocabularyId};
}

/// Factory wrapper for `aws_connect_vocabulary`.
final class DataAwsConnectVocabulary extends Data {
  DataAwsConnectVocabulary(
    super.localName, {
    required RefTo<AwsConnectInstance> instanceId,
    required DataConnectVocabularyLookup lookup,
    TfArg<String>? region,
    TfArg<Map<String, String>>? tags,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'instance_id': instanceId.encodeAs('id'),
           ...lookup.argMap,
           'region': ?region,
           'tags': ?tags,
         },
       );

  static const String tfType = 'aws_connect_vocabulary';

  @override
  Set<String> get sensitiveFields => _awsConnectVocabularySensitive;

  /// A reference to the `aws_connect_vocabulary` this data source reads, for
  /// arguments typed `RefTo<AwsConnectVocabulary>`.
  RefTo<AwsConnectVocabulary> get ref => refAs<AwsConnectVocabulary>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `content` attribute.
  TfRef<String> get content => TfRef.attribute<String>(this, 'content');

  /// Reference to `failure_reason` attribute.
  TfRef<String> get failureReason =>
      TfRef.attribute<String>(this, 'failure_reason');

  /// Reference to `language_code` attribute.
  TfRef<String> get languageCode =>
      TfRef.attribute<String>(this, 'language_code');

  /// Reference to `last_modified_time` attribute.
  TfRef<String> get lastModifiedTime =>
      TfRef.attribute<String>(this, 'last_modified_time');

  /// Reference to `state` attribute.
  TfRef<String> get state => TfRef.attribute<String>(this, 'state');

  /// Reference to `instance_id` attribute.
  TfRef<String> get instanceId => TfRef.attribute<String>(this, 'instance_id');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');

  /// Reference to `vocabulary_id` attribute.
  TfRef<String> get vocabularyId =>
      TfRef.attribute<String>(this, 'vocabulary_id');
}
