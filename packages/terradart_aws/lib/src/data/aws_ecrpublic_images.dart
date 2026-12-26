// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../ecrpublic/aws_ecrpublic_repository.dart' show AwsEcrpublicRepository;

/// Sensitive field paths for `aws_ecrpublic_images`.
const Set<String> _awsEcrpublicImagesSensitive = <String>{};

/// Typed helper for the `image_ids` block of
/// `aws_ecrpublic_images` (derived from provider schema).
@immutable
final class DataEcrpublicImagesImageIds {
  const DataEcrpublicImagesImageIds({this.imageDigest, this.imageTag});

  final TfArg<String>? imageDigest;

  final TfArg<String>? imageTag;

  @internal
  Map<String, Object?> encode() => {
    'image_digest': ?imageDigest?.toTfJson(),
    'image_tag': ?imageTag?.toTfJson(),
  };
}

/// Factory wrapper for `aws_ecrpublic_images`.
///
/// Provides details about AWS ECR Public Images in a public repository.
final class DataAwsEcrpublicImages extends Data {
  DataAwsEcrpublicImages(
    super.localName, {
    TfArg<String>? region,
    TfArg<String>? registryId,
    required RefTo<AwsEcrpublicRepository> repositoryName,
    List<DataEcrpublicImagesImageIds>? imageIds,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'region': ?region,
           'registry_id': ?registryId,
           'repository_name': repositoryName.encodeAs('repository_name'),
           if (imageIds != null)
             'image_ids': TfArg.literal([for (final e in imageIds) e.encode()]),
         },
       );

  static const String tfType = 'aws_ecrpublic_images';

  @override
  Set<String> get sensitiveFields => _awsEcrpublicImagesSensitive;

  /// Reference to `images` attribute.
  TfRef<List<Map<String, Object?>>> get images =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'images');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `registry_id` attribute.
  TfRef<String> get registryId => TfRef.attribute<String>(this, 'registry_id');

  /// Reference to `repository_name` attribute.
  TfRef<String> get repositoryName =>
      TfRef.attribute<String>(this, 'repository_name');
}
