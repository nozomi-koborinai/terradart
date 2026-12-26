// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../datazone/aws_datazone_domain.dart' show AwsDatazoneDomain;
import '../datazone/aws_datazone_project.dart' show AwsDatazoneProject;

/// Sensitive field paths for `aws_datazone_asset_type`.
const Set<String> _awsDatazoneAssetTypeSensitive = <String>{};

/// Typed helper for the `forms_input` block of
/// `aws_datazone_asset_type` (derived from provider schema).
@immutable
final class DatazoneAssetTypeFormsInput {
  const DatazoneAssetTypeFormsInput({
    required this.mapBlockKey,
    this.required,
    required this.typeIdentifier,
    required this.typeRevision,
  });

  final TfArg<String> mapBlockKey;

  final TfArg<bool>? required;

  final TfArg<String> typeIdentifier;

  final TfArg<String> typeRevision;

  @internal
  Map<String, Object?> encode() => {
    'map_block_key': mapBlockKey.toTfJson(),
    'required': ?required?.toTfJson(),
    'type_identifier': typeIdentifier.toTfJson(),
    'type_revision': typeRevision.toTfJson(),
  };
}

/// Factory wrapper for `aws_datazone_asset_type`.
final class AwsDatazoneAssetType extends Resource {
  AwsDatazoneAssetType(
    super.localName, {
    TfArg<String>? description,
    required RefTo<AwsDatazoneDomain> domainIdentifier,
    required TfArg<String> name,
    required RefTo<AwsDatazoneProject> owningProjectIdentifier,
    TfArg<String>? region,
    List<DatazoneAssetTypeFormsInput>? formsInput,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'description': ?description,
           'domain_identifier': domainIdentifier.encodeAs('id'),
           'name': name,
           'owning_project_identifier': owningProjectIdentifier.encodeAs('id'),
           'region': ?region,
           if (formsInput != null)
             'forms_input': TfArg.literal([
               for (final e in formsInput) e.encode(),
             ]),
         },
       );

  static const String tfType = 'aws_datazone_asset_type';

  @override
  Set<String> get sensitiveFields => _awsDatazoneAssetTypeSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsDatazoneAssetType>`.
  RefTo<AwsDatazoneAssetType> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `created_at` attribute.
  TfRef<String> get createdAt => TfRef.attribute<String>(this, 'created_at');

  /// Reference to `created_by` attribute.
  TfRef<String> get createdBy => TfRef.attribute<String>(this, 'created_by');

  /// Reference to `revision` attribute.
  TfRef<String> get revision => TfRef.attribute<String>(this, 'revision');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `domain_identifier` attribute.
  TfRef<String> get domainIdentifier =>
      TfRef.attribute<String>(this, 'domain_identifier');

  /// Reference to `owning_project_identifier` attribute.
  TfRef<String> get owningProjectIdentifier =>
      TfRef.attribute<String>(this, 'owning_project_identifier');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
