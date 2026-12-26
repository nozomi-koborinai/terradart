// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../datazone/aws_datazone_domain.dart' show AwsDatazoneDomain;
import '../datazone/aws_datazone_project.dart' show AwsDatazoneProject;

/// Sensitive field paths for `aws_datazone_form_type`.
const Set<String> _awsDatazoneFormTypeSensitive = <String>{};

/// Datazone Form Type enum for `status`.
extension type const DatazoneFormTypeStatus._(TfArg<String> _)
    implements TfArg<String> {
  DatazoneFormTypeStatus.variable(String name) : this._(TfArg.variable(name));
  DatazoneFormTypeStatus.expression(String template)
    : this._(TfArg.expression(template));
  const DatazoneFormTypeStatus.arg(TfArg<String> arg) : this._(arg);

  static const enabled = DatazoneFormTypeStatus._(TfArgLiteral('ENABLED'));
  static const disabled = DatazoneFormTypeStatus._(TfArgLiteral('DISABLED'));

  static const List<DatazoneFormTypeStatus> values = [enabled, disabled];
}

/// Typed helper for the `model` block of
/// `aws_datazone_form_type` (derived from provider schema).
@immutable
final class DatazoneFormTypeModel {
  const DatazoneFormTypeModel({required this.smithy});

  final TfArg<String> smithy;

  @internal
  Map<String, Object?> encode() => {'smithy': smithy.toTfJson()};
}

/// Factory wrapper for `aws_datazone_form_type`.
final class AwsDatazoneFormType extends Resource {
  AwsDatazoneFormType(
    super.localName, {
    TfArg<String>? description,
    required RefTo<AwsDatazoneDomain> domainIdentifier,
    required TfArg<String> name,
    required RefTo<AwsDatazoneProject> owningProjectIdentifier,
    TfArg<String>? region,
    DatazoneFormTypeStatus? status,
    List<DatazoneFormTypeModel>? model,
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
           'status': ?status,
           if (model != null)
             'model': TfArg.literal([for (final e in model) e.encode()]),
         },
       );

  static const String tfType = 'aws_datazone_form_type';

  @override
  Set<String> get sensitiveFields => _awsDatazoneFormTypeSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsDatazoneFormType>`.
  RefTo<AwsDatazoneFormType> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `created_at` attribute.
  TfRef<String> get createdAt => TfRef.attribute<String>(this, 'created_at');

  /// Reference to `created_by` attribute.
  TfRef<String> get createdBy => TfRef.attribute<String>(this, 'created_by');

  /// Reference to `imports` attribute.
  TfRef<List<Map<String, Object?>>> get imports =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'imports');

  /// Reference to `origin_domain_id` attribute.
  TfRef<String> get originDomainId =>
      TfRef.attribute<String>(this, 'origin_domain_id');

  /// Reference to `origin_project_id` attribute.
  TfRef<String> get originProjectId =>
      TfRef.attribute<String>(this, 'origin_project_id');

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

  /// Reference to `status` attribute.
  TfRef<String> get status => TfRef.attribute<String>(this, 'status');
}
