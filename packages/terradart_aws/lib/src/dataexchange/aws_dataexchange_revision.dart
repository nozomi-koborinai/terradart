// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../dataexchange/aws_dataexchange_data_set.dart'
    show AwsDataexchangeDataSet;

/// Sensitive field paths for `aws_dataexchange_revision`.
const Set<String> _awsDataexchangeRevisionSensitive = <String>{};

/// Factory wrapper for `aws_dataexchange_revision`.
final class AwsDataexchangeRevision extends Resource {
  AwsDataexchangeRevision(
    super.localName, {
    TfArg<String>? comment,
    required RefTo<AwsDataexchangeDataSet> dataSetId,
    TfArg<String>? region,
    TfArg<Map<String, String>>? tags,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'comment': ?comment,
           'data_set_id': dataSetId.encodeAs('id'),
           'region': ?region,
           'tags': ?tags,
         },
       );

  static const String tfType = 'aws_dataexchange_revision';

  @override
  Set<String> get sensitiveFields => _awsDataexchangeRevisionSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsDataexchangeRevision>`.
  RefTo<AwsDataexchangeRevision> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `revision_id` attribute.
  TfRef<String> get revisionId => TfRef.attribute<String>(this, 'revision_id');

  /// Reference to `comment` attribute.
  TfRef<String> get comment => TfRef.attribute<String>(this, 'comment');

  /// Reference to `data_set_id` attribute.
  TfRef<String> get dataSetId => TfRef.attribute<String>(this, 'data_set_id');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');
}
