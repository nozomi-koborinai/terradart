// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../rds/aws_rds_certificate.dart';

/// Sensitive field paths for `aws_rds_certificate`.
const Set<String> _awsRdsCertificateSensitive = <String>{};

/// At most one of `default_for_new_launches`, `latest_valid_till` on `data.aws_rds_certificate`: the provider rejects
/// more than one, so each variant sets one of them and a
/// null choice sets none.
///
/// Pick one with a dot shorthand: `.defaultForNewLaunches(...)`.
sealed class DataRdsCertificateSelection {
  const DataRdsCertificateSelection();

  /// Sets `default_for_new_launches`.
  const factory DataRdsCertificateSelection.defaultForNewLaunches(
    TfArg<bool> defaultForNewLaunches,
  ) = DataRdsCertificateSelectionDefaultForNewLaunches;

  /// Sets `latest_valid_till`.
  const factory DataRdsCertificateSelection.latestValidTill(
    TfArg<bool> latestValidTill,
  ) = DataRdsCertificateSelectionLatestValidTill;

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

/// The [DataRdsCertificateSelection.defaultForNewLaunches] choice: sets `default_for_new_launches`.
final class DataRdsCertificateSelectionDefaultForNewLaunches
    extends DataRdsCertificateSelection {
  const DataRdsCertificateSelectionDefaultForNewLaunches(
    this.defaultForNewLaunches,
  );

  final TfArg<bool> defaultForNewLaunches;

  @internal
  @override
  String get blockKey => 'default_for_new_launches';

  @internal
  @override
  Map<String, Object?> encode() => {
    'default_for_new_launches': defaultForNewLaunches.toTfJson(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'default_for_new_launches': defaultForNewLaunches,
  };
}

/// The [DataRdsCertificateSelection.latestValidTill] choice: sets `latest_valid_till`.
final class DataRdsCertificateSelectionLatestValidTill
    extends DataRdsCertificateSelection {
  const DataRdsCertificateSelectionLatestValidTill(this.latestValidTill);

  final TfArg<bool> latestValidTill;

  @internal
  @override
  String get blockKey => 'latest_valid_till';

  @internal
  @override
  Map<String, Object?> encode() => {
    'latest_valid_till': latestValidTill.toTfJson(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'latest_valid_till': latestValidTill,
  };
}

/// Factory wrapper for `aws_rds_certificate`.
final class DataAwsRdsCertificate extends Data {
  DataAwsRdsCertificate(
    super.localName, {
    DataRdsCertificateSelection? selection,
    TfArg<String>? region,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {...?selection?.argMap, 'region': ?region},
       );

  static const String tfType = 'aws_rds_certificate';

  @override
  Set<String> get sensitiveFields => _awsRdsCertificateSensitive;

  /// A reference to the `aws_rds_certificate` this data source reads, for
  /// arguments typed `RefTo<AwsRdsCertificate>`.
  RefTo<AwsRdsCertificate> get ref => refAs<AwsRdsCertificate>();

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `certificate_type` attribute.
  TfRef<String> get certificateType =>
      TfRef.attribute<String>(this, 'certificate_type');

  /// Reference to `customer_override` attribute.
  TfRef<bool> get customerOverride =>
      TfRef.attribute<bool>(this, 'customer_override');

  /// Reference to `customer_override_valid_till` attribute.
  TfRef<String> get customerOverrideValidTill =>
      TfRef.attribute<String>(this, 'customer_override_valid_till');

  /// Reference to `thumbprint` attribute.
  TfRef<String> get thumbprint => TfRef.attribute<String>(this, 'thumbprint');

  /// Reference to `valid_from` attribute.
  TfRef<String> get validFrom => TfRef.attribute<String>(this, 'valid_from');

  /// Reference to `valid_till` attribute.
  TfRef<String> get validTill => TfRef.attribute<String>(this, 'valid_till');

  /// Reference to `default_for_new_launches` attribute.
  TfRef<bool> get defaultForNewLaunches =>
      TfRef.attribute<bool>(this, 'default_for_new_launches');

  /// Reference to `latest_valid_till` attribute.
  TfRef<bool> get latestValidTill =>
      TfRef.attribute<bool>(this, 'latest_valid_till');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
