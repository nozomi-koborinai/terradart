// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../kms/aws_kms_key.dart' show AwsKmsKey;
import '../location/aws_location_geofence_collection.dart';

/// Sensitive field paths for `aws_location_geofence_collection`.
const Set<String> _awsLocationGeofenceCollectionSensitive = <String>{};

/// Factory wrapper for `aws_location_geofence_collection`.
final class DataAwsLocationGeofenceCollection extends Data {
  DataAwsLocationGeofenceCollection(
    super.localName, {
    required TfArg<String> collectionName,
    RefTo<AwsKmsKey>? kmsKeyId,
    TfArg<String>? region,
    TfArg<Map<String, String>>? tags,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'collection_name': collectionName,
           'kms_key_id': ?kmsKeyId?.encodeAs('arn'),
           'region': ?region,
           'tags': ?tags,
         },
       );

  static const String tfType = 'aws_location_geofence_collection';

  @override
  Set<String> get sensitiveFields => _awsLocationGeofenceCollectionSensitive;

  /// A reference to the `aws_location_geofence_collection` this data source reads, for
  /// arguments typed `RefTo<AwsLocationGeofenceCollection>`.
  RefTo<AwsLocationGeofenceCollection> get ref =>
      refAs<AwsLocationGeofenceCollection>();

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `collection_arn` attribute.
  TfRef<String> get collectionArn =>
      TfRef.attribute<String>(this, 'collection_arn');

  /// Reference to `create_time` attribute.
  TfRef<String> get createTime => TfRef.attribute<String>(this, 'create_time');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `update_time` attribute.
  TfRef<String> get updateTime => TfRef.attribute<String>(this, 'update_time');

  /// Reference to `collection_name` attribute.
  TfRef<String> get collectionName =>
      TfRef.attribute<String>(this, 'collection_name');

  /// Reference to `kms_key_id` attribute.
  TfRef<String> get kmsKeyId => TfRef.attribute<String>(this, 'kms_key_id');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');
}
