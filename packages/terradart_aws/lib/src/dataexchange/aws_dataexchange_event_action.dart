// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../dataexchange/aws_dataexchange_data_set.dart'
    show AwsDataexchangeDataSet;
import '../kms/aws_kms_key.dart' show AwsKmsKey;
import '../s3/aws_s3_bucket.dart' show AwsS3Bucket;

/// Sensitive field paths for `aws_dataexchange_event_action`.
const Set<String> _awsDataexchangeEventActionSensitive = <String>{};

/// Typed helper for the `action` block of
/// `aws_dataexchange_event_action` (derived from provider schema).
@immutable
final class DataexchangeEventAction {
  const DataexchangeEventAction({required this.exportRevisionToS3});

  final DataexchangeEventActionExportRevisionToS3 exportRevisionToS3;

  @internal
  Map<String, Object?> encode() => {
    'export_revision_to_s3': [exportRevisionToS3.encode()],
  };
}

/// Typed helper for the `action.export_revision_to_s3` block of
/// `aws_dataexchange_event_action` (derived from provider schema).
@immutable
final class DataexchangeEventActionExportRevisionToS3 {
  const DataexchangeEventActionExportRevisionToS3({
    this.encryption,
    required this.revisionDestination,
  });

  final DataexchangeEventActionEncryption? encryption;

  final DataexchangeEventActionRevisionDestination revisionDestination;

  @internal
  Map<String, Object?> encode() => {
    if (encryption != null) 'encryption': [encryption!.encode()],
    'revision_destination': [revisionDestination.encode()],
  };
}

/// Typed helper for the `action.export_revision_to_s3.encryption` block of
/// `aws_dataexchange_event_action` (derived from provider schema).
@immutable
final class DataexchangeEventActionEncryption {
  const DataexchangeEventActionEncryption({this.kmsKeyArn, this.type});

  final RefTo<AwsKmsKey>? kmsKeyArn;

  final DataexchangeEventActionType? type;

  @internal
  Map<String, Object?> encode() => {
    'kms_key_arn': ?kmsKeyArn?.encodeAs('arn').toTfJson(),
    'type': ?type?.toTfJson(),
  };
}

/// `type` — derived from the provider schema description.
extension type const DataexchangeEventActionType._(TfArg<String> _)
    implements TfArg<String> {
  DataexchangeEventActionType.variable(String name)
    : this._(TfArg.variable(name));
  DataexchangeEventActionType.expression(String template)
    : this._(TfArg.expression(template));
  const DataexchangeEventActionType.arg(TfArg<String> arg) : this._(arg);

  static const awsKms = DataexchangeEventActionType._(TfArgLiteral('aws:kms'));
  static const aes256 = DataexchangeEventActionType._(TfArgLiteral('AES256'));

  static const List<DataexchangeEventActionType> values = [awsKms, aes256];
}

/// Typed helper for the `action.export_revision_to_s3.revision_destination` block of
/// `aws_dataexchange_event_action` (derived from provider schema).
@immutable
final class DataexchangeEventActionRevisionDestination {
  const DataexchangeEventActionRevisionDestination({
    required this.bucket,
    this.keyPattern,
  });

  final RefTo<AwsS3Bucket> bucket;

  final TfArg<String>? keyPattern;

  @internal
  Map<String, Object?> encode() => {
    'bucket': bucket.encodeAs('id').toTfJson(),
    'key_pattern': ?keyPattern?.toTfJson(),
  };
}

/// Typed helper for the `event` block of
/// `aws_dataexchange_event_action` (derived from provider schema).
@immutable
final class DataexchangeEventActionEvent {
  const DataexchangeEventActionEvent({required this.revisionPublished});

  final DataexchangeEventActionRevisionPublished revisionPublished;

  @internal
  Map<String, Object?> encode() => {
    'revision_published': [revisionPublished.encode()],
  };
}

/// Typed helper for the `event.revision_published` block of
/// `aws_dataexchange_event_action` (derived from provider schema).
@immutable
final class DataexchangeEventActionRevisionPublished {
  const DataexchangeEventActionRevisionPublished({required this.dataSetId});

  final RefTo<AwsDataexchangeDataSet> dataSetId;

  @internal
  Map<String, Object?> encode() => {
    'data_set_id': dataSetId.encodeAs('id').toTfJson(),
  };
}

/// Factory wrapper for `aws_dataexchange_event_action`.
final class AwsDataexchangeEventAction extends Resource {
  AwsDataexchangeEventAction(
    super.localName, {
    TfArg<String>? region,
    required DataexchangeEventAction action,
    required DataexchangeEventActionEvent event,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'region': ?region,
           'action': TfArg.literal([action.encode()]),
           'event': TfArg.literal([event.encode()]),
         },
       );

  static const String tfType = 'aws_dataexchange_event_action';

  @override
  Set<String> get sensitiveFields => _awsDataexchangeEventActionSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsDataexchangeEventAction>`.
  RefTo<AwsDataexchangeEventAction> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `created_at` attribute.
  TfRef<String> get createdAt => TfRef.attribute<String>(this, 'created_at');

  /// Reference to `updated_at` attribute.
  TfRef<String> get updatedAt => TfRef.attribute<String>(this, 'updated_at');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
