// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../iam/aws_iam_role.dart' show AwsIamRole;
import '../kinesis/aws_kinesis_stream.dart' show AwsKinesisStream;
import '../kinesis/aws_kinesis_video_stream.dart' show AwsKinesisVideoStream;
import '../kms/aws_kms_key.dart' show AwsKmsKey;
import '../rekognition/aws_rekognition_collection.dart'
    show AwsRekognitionCollection;
import '../s3/aws_s3_bucket.dart' show AwsS3Bucket;
import '../sns/aws_sns_topic.dart' show AwsSnsTopic;

/// Sensitive field paths for `aws_rekognition_stream_processor`.
const Set<String> _awsRekognitionStreamProcessorSensitive = <String>{};

/// Typed helper for the `data_sharing_preference` block of
/// `aws_rekognition_stream_processor` (derived from provider schema).
@immutable
final class RekognitionStreamProcessorDataSharingPreference {
  const RekognitionStreamProcessorDataSharingPreference({required this.optIn});

  final TfArg<bool> optIn;

  @internal
  Map<String, Object?> encode() => {'opt_in': optIn.toTfJson()};
}

/// Typed helper for the `input` block of
/// `aws_rekognition_stream_processor` (derived from provider schema).
@immutable
final class RekognitionStreamProcessorInput {
  const RekognitionStreamProcessorInput({required this.kinesisVideoStream});

  final RekognitionStreamProcessorKinesisVideoStream kinesisVideoStream;

  @internal
  Map<String, Object?> encode() => {
    'kinesis_video_stream': [kinesisVideoStream.encode()],
  };
}

/// Typed helper for the `input.kinesis_video_stream` block of
/// `aws_rekognition_stream_processor` (derived from provider schema).
@immutable
final class RekognitionStreamProcessorKinesisVideoStream {
  const RekognitionStreamProcessorKinesisVideoStream({required this.arn});

  final RefTo<AwsKinesisVideoStream> arn;

  @internal
  Map<String, Object?> encode() => {'arn': arn.encodeAs('arn').toTfJson()};
}

/// Typed helper for the `notification_channel` block of
/// `aws_rekognition_stream_processor` (derived from provider schema).
@immutable
final class RekognitionStreamProcessorNotificationChannel {
  const RekognitionStreamProcessorNotificationChannel({this.snsTopicArn});

  final RefTo<AwsSnsTopic>? snsTopicArn;

  @internal
  Map<String, Object?> encode() => {
    'sns_topic_arn': ?snsTopicArn?.encodeAs('arn').toTfJson(),
  };
}

/// Typed helper for the `output` block of
/// `aws_rekognition_stream_processor` (derived from provider schema).
@immutable
final class RekognitionStreamProcessorOutput {
  const RekognitionStreamProcessorOutput({this.destination});

  final RekognitionStreamProcessorOutputDestination? destination;

  @internal
  Map<String, Object?> encode() => {...?destination?.encode()};
}

/// At most one of `kinesis_data_stream`, `s3_destination` on the `output` block of `aws_rekognition_stream_processor`: the provider rejects
/// more than one, so each variant sets one of them and a
/// null choice sets none.
///
/// Pick one with a dot shorthand: `.kinesisDataStream(...)`.
sealed class RekognitionStreamProcessorOutputDestination {
  const RekognitionStreamProcessorOutputDestination();

  /// Sets `kinesis_data_stream`.
  const factory RekognitionStreamProcessorOutputDestination.kinesisDataStream(
    RekognitionStreamProcessorKinesisDataStream kinesisDataStream,
  ) = RekognitionStreamProcessorOutputDestinationKinesisDataStream;

  /// Sets `s3_destination`.
  const factory RekognitionStreamProcessorOutputDestination.s3Destination(
    RekognitionStreamProcessorS3Destination s3Destination,
  ) = RekognitionStreamProcessorOutputS3Destination;

  /// The Terraform argument this choice sets.
  @internal
  String get blockKey;

  @internal
  Map<String, Object?> encode();
}

/// The [RekognitionStreamProcessorOutputDestination.kinesisDataStream] choice: sets `kinesis_data_stream`.
final class RekognitionStreamProcessorOutputDestinationKinesisDataStream
    extends RekognitionStreamProcessorOutputDestination {
  const RekognitionStreamProcessorOutputDestinationKinesisDataStream(
    this.kinesisDataStream,
  );

  final RekognitionStreamProcessorKinesisDataStream kinesisDataStream;

  @internal
  @override
  String get blockKey => 'kinesis_data_stream';

  @internal
  @override
  Map<String, Object?> encode() => {
    'kinesis_data_stream': [kinesisDataStream.encode()],
  };
}

/// The [RekognitionStreamProcessorOutputDestination.s3Destination] choice: sets `s3_destination`.
final class RekognitionStreamProcessorOutputS3Destination
    extends RekognitionStreamProcessorOutputDestination {
  const RekognitionStreamProcessorOutputS3Destination(this.s3Destination);

  final RekognitionStreamProcessorS3Destination s3Destination;

  @internal
  @override
  String get blockKey => 's3_destination';

  @internal
  @override
  Map<String, Object?> encode() => {
    's3_destination': [s3Destination.encode()],
  };
}

/// Typed helper for the `output.kinesis_data_stream` block of
/// `aws_rekognition_stream_processor` (derived from provider schema).
@immutable
final class RekognitionStreamProcessorKinesisDataStream {
  const RekognitionStreamProcessorKinesisDataStream({this.arn});

  final RefTo<AwsKinesisStream>? arn;

  @internal
  Map<String, Object?> encode() => {'arn': ?arn?.encodeAs('arn').toTfJson()};
}

/// Typed helper for the `output.s3_destination` block of
/// `aws_rekognition_stream_processor` (derived from provider schema).
@immutable
final class RekognitionStreamProcessorS3Destination {
  const RekognitionStreamProcessorS3Destination({this.bucket, this.keyPrefix});

  final RefTo<AwsS3Bucket>? bucket;

  final TfArg<String>? keyPrefix;

  @internal
  Map<String, Object?> encode() => {
    'bucket': ?bucket?.encodeAs('id').toTfJson(),
    'key_prefix': ?keyPrefix?.toTfJson(),
  };
}

/// At most one of `bounding_box`, `polygon` on the `regions_of_interest` block of `aws_rekognition_stream_processor`: the provider rejects
/// more than one, so each variant sets one of them and a
/// null choice sets none.
///
/// Pick one with a dot shorthand: `.boundingBox(...)`.
sealed class RekognitionStreamProcessorRegionsOfInterest {
  const RekognitionStreamProcessorRegionsOfInterest();

  /// Sets `bounding_box`.
  const factory RekognitionStreamProcessorRegionsOfInterest.boundingBox(
    RekognitionStreamProcessorBoundingBox boundingBox,
  ) = RekognitionStreamProcessorRegionsOfInterestBoundingBox;

  /// Sets `polygon`.
  const factory RekognitionStreamProcessorRegionsOfInterest.polygon(
    List<RekognitionStreamProcessorPolygon> polygon,
  ) = RekognitionStreamProcessorRegionsOfInterestPolygon;

  /// The Terraform argument this choice sets.
  @internal
  String get blockKey;

  @internal
  Map<String, Object?> encode();
}

/// The [RekognitionStreamProcessorRegionsOfInterest.boundingBox] choice: sets `bounding_box`.
final class RekognitionStreamProcessorRegionsOfInterestBoundingBox
    extends RekognitionStreamProcessorRegionsOfInterest {
  const RekognitionStreamProcessorRegionsOfInterestBoundingBox(
    this.boundingBox,
  );

  final RekognitionStreamProcessorBoundingBox boundingBox;

  @internal
  @override
  String get blockKey => 'bounding_box';

  @internal
  @override
  Map<String, Object?> encode() => {
    'bounding_box': [boundingBox.encode()],
  };
}

/// The [RekognitionStreamProcessorRegionsOfInterest.polygon] choice: sets `polygon`.
final class RekognitionStreamProcessorRegionsOfInterestPolygon
    extends RekognitionStreamProcessorRegionsOfInterest {
  const RekognitionStreamProcessorRegionsOfInterestPolygon(this.polygon);

  final List<RekognitionStreamProcessorPolygon> polygon;

  @internal
  @override
  String get blockKey => 'polygon';

  @internal
  @override
  Map<String, Object?> encode() => {
    'polygon': [for (final e in polygon) e.encode()],
  };
}

/// Typed helper for the `regions_of_interest.bounding_box` block of
/// `aws_rekognition_stream_processor` (derived from provider schema).
@immutable
final class RekognitionStreamProcessorBoundingBox {
  const RekognitionStreamProcessorBoundingBox({
    this.height,
    this.left,
    this.top,
    this.width,
  });

  final TfArg<num>? height;

  final TfArg<num>? left;

  final TfArg<num>? top;

  final TfArg<num>? width;

  @internal
  Map<String, Object?> encode() => {
    'height': ?height?.toTfJson(),
    'left': ?left?.toTfJson(),
    'top': ?top?.toTfJson(),
    'width': ?width?.toTfJson(),
  };
}

/// Typed helper for the `regions_of_interest.polygon` block of
/// `aws_rekognition_stream_processor` (derived from provider schema).
@immutable
final class RekognitionStreamProcessorPolygon {
  const RekognitionStreamProcessorPolygon({this.x, this.y});

  final TfArg<num>? x;

  final TfArg<num>? y;

  @internal
  Map<String, Object?> encode() => {'x': ?x?.toTfJson(), 'y': ?y?.toTfJson()};
}

/// Typed helper for the `settings` block of
/// `aws_rekognition_stream_processor` (derived from provider schema).
@immutable
final class RekognitionStreamProcessorSettings {
  const RekognitionStreamProcessorSettings({this.analysis});

  final RekognitionStreamProcessorSettingsAnalysis? analysis;

  @internal
  Map<String, Object?> encode() => {...?analysis?.encode()};
}

/// At most one of `connected_home`, `face_search` on the `settings` block of `aws_rekognition_stream_processor`: the provider rejects
/// more than one, so each variant sets one of them and a
/// null choice sets none.
///
/// Pick one with a dot shorthand: `.connectedHome(...)`.
sealed class RekognitionStreamProcessorSettingsAnalysis {
  const RekognitionStreamProcessorSettingsAnalysis();

  /// Sets `connected_home`.
  const factory RekognitionStreamProcessorSettingsAnalysis.connectedHome(
    RekognitionStreamProcessorConnectedHome connectedHome,
  ) = RekognitionStreamProcessorSettingsAnalysisConnectedHome;

  /// Sets `face_search`.
  const factory RekognitionStreamProcessorSettingsAnalysis.faceSearch(
    RekognitionStreamProcessorFaceSearch faceSearch,
  ) = RekognitionStreamProcessorSettingsAnalysisFaceSearch;

  /// The Terraform argument this choice sets.
  @internal
  String get blockKey;

  @internal
  Map<String, Object?> encode();
}

/// The [RekognitionStreamProcessorSettingsAnalysis.connectedHome] choice: sets `connected_home`.
final class RekognitionStreamProcessorSettingsAnalysisConnectedHome
    extends RekognitionStreamProcessorSettingsAnalysis {
  const RekognitionStreamProcessorSettingsAnalysisConnectedHome(
    this.connectedHome,
  );

  final RekognitionStreamProcessorConnectedHome connectedHome;

  @internal
  @override
  String get blockKey => 'connected_home';

  @internal
  @override
  Map<String, Object?> encode() => {
    'connected_home': [connectedHome.encode()],
  };
}

/// The [RekognitionStreamProcessorSettingsAnalysis.faceSearch] choice: sets `face_search`.
final class RekognitionStreamProcessorSettingsAnalysisFaceSearch
    extends RekognitionStreamProcessorSettingsAnalysis {
  const RekognitionStreamProcessorSettingsAnalysisFaceSearch(this.faceSearch);

  final RekognitionStreamProcessorFaceSearch faceSearch;

  @internal
  @override
  String get blockKey => 'face_search';

  @internal
  @override
  Map<String, Object?> encode() => {
    'face_search': [faceSearch.encode()],
  };
}

/// Typed helper for the `settings.connected_home` block of
/// `aws_rekognition_stream_processor` (derived from provider schema).
@immutable
final class RekognitionStreamProcessorConnectedHome {
  const RekognitionStreamProcessorConnectedHome({
    this.labels,
    this.minConfidence,
  });

  final List<RekognitionStreamProcessorLabels>? labels;

  final TfArg<num>? minConfidence;

  @internal
  Map<String, Object?> encode() => {
    'labels': ?labels?.toTfJson(),
    'min_confidence': ?minConfidence?.toTfJson(),
  };
}

/// `labels` — derived from the provider schema description.
extension type const RekognitionStreamProcessorLabels._(TfArg<String> _)
    implements TfArg<String> {
  RekognitionStreamProcessorLabels.variable(String name)
    : this._(TfArg.variable(name));
  RekognitionStreamProcessorLabels.expression(String template)
    : this._(TfArg.expression(template));
  const RekognitionStreamProcessorLabels.arg(TfArg<String> arg) : this._(arg);
  RekognitionStreamProcessorLabels.allOf(TfArg<List<String>> whole)
    : this._(TfArgAll(whole));

  static const person = RekognitionStreamProcessorLabels._(
    TfArgLiteral('PERSON'),
  );
  static const pet = RekognitionStreamProcessorLabels._(TfArgLiteral('PET'));
  static const package = RekognitionStreamProcessorLabels._(
    TfArgLiteral('PACKAGE'),
  );
  static const all = RekognitionStreamProcessorLabels._(TfArgLiteral('ALL'));

  static const List<RekognitionStreamProcessorLabels> values = [
    person,
    pet,
    package,
    all,
  ];
}

/// Typed helper for the `settings.face_search` block of
/// `aws_rekognition_stream_processor` (derived from provider schema).
@immutable
final class RekognitionStreamProcessorFaceSearch {
  const RekognitionStreamProcessorFaceSearch({
    required this.collectionId,
    this.faceMatchThreshold,
  });

  final RefTo<AwsRekognitionCollection> collectionId;

  final TfArg<num>? faceMatchThreshold;

  @internal
  Map<String, Object?> encode() => {
    'collection_id': collectionId.encodeAs('id').toTfJson(),
    'face_match_threshold': ?faceMatchThreshold?.toTfJson(),
  };
}

/// Factory wrapper for `aws_rekognition_stream_processor`.
final class AwsRekognitionStreamProcessor extends Resource {
  AwsRekognitionStreamProcessor(
    super.localName, {
    RefTo<AwsKmsKey>? kmsKeyId,
    required TfArg<String> name,
    TfArg<String>? region,
    required RefTo<AwsIamRole> roleArn,
    TfArg<Map<String, String>>? tags,
    RekognitionStreamProcessorDataSharingPreference? dataSharingPreference,
    required RekognitionStreamProcessorInput input,
    RekognitionStreamProcessorNotificationChannel? notificationChannel,
    required RekognitionStreamProcessorOutput output,
    List<RekognitionStreamProcessorRegionsOfInterest>? regionsOfInterest,
    required RekognitionStreamProcessorSettings settings,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'kms_key_id': ?kmsKeyId?.encodeAs('arn'),
           'name': name,
           'region': ?region,
           'role_arn': roleArn.encodeAs('arn'),
           'tags': ?tags,
           if (dataSharingPreference != null)
             'data_sharing_preference': TfArg.literal([
               dataSharingPreference.encode(),
             ]),
           'input': TfArg.literal([input.encode()]),
           if (notificationChannel != null)
             'notification_channel': TfArg.literal([
               notificationChannel.encode(),
             ]),
           'output': TfArg.literal([output.encode()]),
           if (regionsOfInterest != null)
             'regions_of_interest': TfArg.literal([
               for (final e in regionsOfInterest) e.encode(),
             ]),
           'settings': TfArg.literal([settings.encode()]),
         },
       );

  static const String tfType = 'aws_rekognition_stream_processor';

  @override
  Set<String> get sensitiveFields => _awsRekognitionStreamProcessorSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsRekognitionStreamProcessor>`.
  RefTo<AwsRekognitionStreamProcessor> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `stream_processor_arn` attribute.
  TfRef<String> get streamProcessorArn =>
      TfRef.attribute<String>(this, 'stream_processor_arn');

  /// Reference to `tags_all` attribute.
  TfRef<Map<String, String>> get tagsAll =>
      TfRef.attribute<Map<String, String>>(this, 'tags_all');

  /// Reference to `kms_key_id` attribute.
  TfRef<String> get kmsKeyId => TfRef.attribute<String>(this, 'kms_key_id');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `role_arn` attribute.
  TfRef<String> get roleArn => TfRef.attribute<String>(this, 'role_arn');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');
}
