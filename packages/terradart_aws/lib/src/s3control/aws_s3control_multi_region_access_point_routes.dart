// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../s3/aws_s3_bucket.dart' show AwsS3Bucket;
import '../s3control/aws_s3control_multi_region_access_point.dart'
    show AwsS3controlMultiRegionAccessPoint;

/// Sensitive field paths for `aws_s3control_multi_region_access_point_routes`.
const Set<String> _awsS3controlMultiRegionAccessPointRoutesSensitive =
    <String>{};

/// Typed helper for the `route` block of
/// `aws_s3control_multi_region_access_point_routes` (derived from provider schema).
@immutable
final class S3controlMultiRegionAccessPointRoutesRoute {
  const S3controlMultiRegionAccessPointRoutesRoute({
    required this.bucket,
    required this.region,
    required this.trafficDialPercentage,
  });

  final RefTo<AwsS3Bucket> bucket;

  final TfArg<String> region;

  final TfArg<num> trafficDialPercentage;

  @internal
  Map<String, Object?> encode() => {
    'bucket': bucket.encodeAs('id').toTfJson(),
    'region': region.toTfJson(),
    'traffic_dial_percentage': trafficDialPercentage.toTfJson(),
  };
}

/// Factory wrapper for `aws_s3control_multi_region_access_point_routes`.
final class AwsS3controlMultiRegionAccessPointRoutes extends Resource {
  AwsS3controlMultiRegionAccessPointRoutes(
    super.localName, {
    TfArg<String>? accountId,
    required RefTo<AwsS3controlMultiRegionAccessPoint> mrap,
    TfArg<String>? region,
    List<S3controlMultiRegionAccessPointRoutesRoute>? route,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'account_id': ?accountId,
           'mrap': mrap.encodeAs('arn'),
           'region': ?region,
           if (route != null)
             'route': TfArg.literal([for (final e in route) e.encode()]),
         },
       );

  static const String tfType = 'aws_s3control_multi_region_access_point_routes';

  @override
  Set<String> get sensitiveFields =>
      _awsS3controlMultiRegionAccessPointRoutesSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsS3controlMultiRegionAccessPointRoutes>`.
  RefTo<AwsS3controlMultiRegionAccessPointRoutes> get ref => RefTo.of(this);

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `mrap` attribute.
  TfRef<String> get mrap => TfRef.attribute<String>(this, 'mrap');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
