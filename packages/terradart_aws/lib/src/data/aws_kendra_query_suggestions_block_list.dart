// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../kendra/aws_kendra_index.dart' show AwsKendraIndex;
import '../kendra/aws_kendra_query_suggestions_block_list.dart';

/// Sensitive field paths for `aws_kendra_query_suggestions_block_list`.
const Set<String> _awsKendraQuerySuggestionsBlockListSensitive = <String>{};

/// Factory wrapper for `aws_kendra_query_suggestions_block_list`.
final class DataAwsKendraQuerySuggestionsBlockList extends Data {
  DataAwsKendraQuerySuggestionsBlockList(
    super.localName, {
    required RefTo<AwsKendraIndex> indexId,
    required TfArg<String> querySuggestionsBlockListId,
    TfArg<String>? region,
    TfArg<Map<String, String>>? tags,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'index_id': indexId.encodeAs('id'),
           'query_suggestions_block_list_id': querySuggestionsBlockListId,
           'region': ?region,
           'tags': ?tags,
         },
       );

  static const String tfType = 'aws_kendra_query_suggestions_block_list';

  @override
  Set<String> get sensitiveFields =>
      _awsKendraQuerySuggestionsBlockListSensitive;

  /// A reference to the `aws_kendra_query_suggestions_block_list` this data source reads, for
  /// arguments typed `RefTo<AwsKendraQuerySuggestionsBlockList>`.
  RefTo<AwsKendraQuerySuggestionsBlockList> get ref =>
      refAs<AwsKendraQuerySuggestionsBlockList>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `created_at` attribute.
  TfRef<String> get createdAt => TfRef.attribute<String>(this, 'created_at');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `error_message` attribute.
  TfRef<String> get errorMessage =>
      TfRef.attribute<String>(this, 'error_message');

  /// Reference to `file_size_bytes` attribute.
  TfRef<num> get fileSizeBytes => TfRef.attribute<num>(this, 'file_size_bytes');

  /// Reference to `item_count` attribute.
  TfRef<num> get itemCount => TfRef.attribute<num>(this, 'item_count');

  /// Reference to `role_arn` attribute.
  TfRef<String> get roleArn => TfRef.attribute<String>(this, 'role_arn');

  /// Reference to `source_s3_path` attribute.
  TfRef<List<Map<String, Object?>>> get sourceS3Path =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'source_s3_path');

  /// Reference to `status` attribute.
  TfRef<String> get status => TfRef.attribute<String>(this, 'status');

  /// Reference to `updated_at` attribute.
  TfRef<String> get updatedAt => TfRef.attribute<String>(this, 'updated_at');

  /// Reference to `index_id` attribute.
  TfRef<String> get indexId => TfRef.attribute<String>(this, 'index_id');

  /// Reference to `query_suggestions_block_list_id` attribute.
  TfRef<String> get querySuggestionsBlockListId =>
      TfRef.attribute<String>(this, 'query_suggestions_block_list_id');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');
}
