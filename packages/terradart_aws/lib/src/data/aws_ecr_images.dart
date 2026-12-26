// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../ecr/aws_ecr_repository.dart' show AwsEcrRepository;

/// Sensitive field paths for `aws_ecr_images`.
const Set<String> _awsEcrImagesSensitive = <String>{};

/// Factory wrapper for `aws_ecr_images`.
final class DataAwsEcrImages extends Data {
  DataAwsEcrImages(
    super.localName, {
    TfArg<String>? region,
    TfArg<String>? registryId,
    required RefTo<AwsEcrRepository> repositoryName,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'region': ?region,
           'registry_id': ?registryId,
           'repository_name': repositoryName.encodeAs('name'),
         },
       );

  static const String tfType = 'aws_ecr_images';

  @override
  Set<String> get sensitiveFields => _awsEcrImagesSensitive;

  /// Reference to `image_ids` attribute.
  TfRef<List<Map<String, Object?>>> get imageIds =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'image_ids');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `registry_id` attribute.
  TfRef<String> get registryId => TfRef.attribute<String>(this, 'registry_id');

  /// Reference to `repository_name` attribute.
  TfRef<String> get repositoryName =>
      TfRef.attribute<String>(this, 'repository_name');
}
