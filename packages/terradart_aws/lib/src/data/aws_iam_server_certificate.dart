// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../iam/aws_iam_server_certificate.dart';

/// Sensitive field paths for `aws_iam_server_certificate`.
const Set<String> _awsIamServerCertificateSensitive = <String>{};

/// At most one of `name`, `name_prefix` on `data.aws_iam_server_certificate`: the provider rejects
/// more than one, so each variant sets one of them and a
/// null choice sets none.
///
/// Pick one with a dot shorthand: `.name(...)`.
sealed class DataIamServerCertificateName {
  const DataIamServerCertificateName();

  /// Sets `name`.
  const factory DataIamServerCertificateName.name(TfArg<String> name) =
      DataIamServerCertificateNameChoice;

  /// Sets `name_prefix`.
  const factory DataIamServerCertificateName.namePrefix(
    TfArg<String> namePrefix,
  ) = DataIamServerCertificateNamePrefix;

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

/// The [DataIamServerCertificateName.name] choice: sets `name`.
final class DataIamServerCertificateNameChoice
    extends DataIamServerCertificateName {
  const DataIamServerCertificateNameChoice(this.name);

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

/// The [DataIamServerCertificateName.namePrefix] choice: sets `name_prefix`.
final class DataIamServerCertificateNamePrefix
    extends DataIamServerCertificateName {
  const DataIamServerCertificateNamePrefix(this.namePrefix);

  final TfArg<String> namePrefix;

  @internal
  @override
  String get blockKey => 'name_prefix';

  @internal
  @override
  Map<String, Object?> encode() => {'name_prefix': namePrefix.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'name_prefix': namePrefix};
}

/// Factory wrapper for `aws_iam_server_certificate`.
final class DataAwsIamServerCertificate extends Data {
  DataAwsIamServerCertificate(
    super.localName, {
    TfArg<bool>? latest,
    DataIamServerCertificateName? name,
    TfArg<String>? pathPrefix,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'latest': ?latest,
           ...?name?.argMap,
           'path_prefix': ?pathPrefix,
         },
       );

  static const String tfType = 'aws_iam_server_certificate';

  @override
  Set<String> get sensitiveFields => _awsIamServerCertificateSensitive;

  /// A reference to the `aws_iam_server_certificate` this data source reads, for
  /// arguments typed `RefTo<AwsIamServerCertificate>`.
  RefTo<AwsIamServerCertificate> get ref => refAs<AwsIamServerCertificate>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `certificate_body` attribute.
  TfRef<String> get certificateBody =>
      TfRef.attribute<String>(this, 'certificate_body');

  /// Reference to `certificate_chain` attribute.
  TfRef<String> get certificateChain =>
      TfRef.attribute<String>(this, 'certificate_chain');

  /// Reference to `expiration_date` attribute.
  TfRef<String> get expirationDate =>
      TfRef.attribute<String>(this, 'expiration_date');

  /// Reference to `path` attribute.
  TfRef<String> get path => TfRef.attribute<String>(this, 'path');

  /// Reference to `upload_date` attribute.
  TfRef<String> get uploadDate => TfRef.attribute<String>(this, 'upload_date');

  /// Reference to `latest` attribute.
  TfRef<bool> get latest => TfRef.attribute<bool>(this, 'latest');

  /// Reference to `name_prefix` attribute.
  TfRef<String> get namePrefix => TfRef.attribute<String>(this, 'name_prefix');

  /// Reference to `path_prefix` attribute.
  TfRef<String> get pathPrefix => TfRef.attribute<String>(this, 'path_prefix');
}
