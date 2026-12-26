// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../datazone/aws_datazone_domain.dart' show AwsDatazoneDomain;
import '../datazone/aws_datazone_glossary_term.dart'
    show AwsDatazoneGlossaryTerm;

/// Sensitive field paths for `aws_datazone_project`.
const Set<String> _awsDatazoneProjectSensitive = <String>{};

/// Factory wrapper for `aws_datazone_project`.
final class AwsDatazoneProject extends Resource {
  AwsDatazoneProject(
    super.localName, {
    TfArg<String>? description,
    required RefTo<AwsDatazoneDomain> domainIdentifier,
    TfArg<List<RefTo<AwsDatazoneGlossaryTerm>>>? glossaryTerms,
    required TfArg<String> name,
    TfArg<String>? region,
    TfArg<bool>? skipDeletionCheck,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'description': ?description,
           'domain_identifier': domainIdentifier.encodeAs('id'),
           'glossary_terms': ?glossaryTerms?.encodeAs('id'),
           'name': name,
           'region': ?region,
           'skip_deletion_check': ?skipDeletionCheck,
         },
       );

  static const String tfType = 'aws_datazone_project';

  @override
  Set<String> get sensitiveFields => _awsDatazoneProjectSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsDatazoneProject>`.
  RefTo<AwsDatazoneProject> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `created_at` attribute.
  TfRef<String> get createdAt => TfRef.attribute<String>(this, 'created_at');

  /// Reference to `created_by` attribute.
  TfRef<String> get createdBy => TfRef.attribute<String>(this, 'created_by');

  /// Reference to `failure_reasons` attribute.
  TfRef<List<Map<String, Object?>>> get failureReasons =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'failure_reasons');

  /// Reference to `last_updated_at` attribute.
  TfRef<String> get lastUpdatedAt =>
      TfRef.attribute<String>(this, 'last_updated_at');

  /// Reference to `project_status` attribute.
  TfRef<String> get projectStatus =>
      TfRef.attribute<String>(this, 'project_status');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `domain_identifier` attribute.
  TfRef<String> get domainIdentifier =>
      TfRef.attribute<String>(this, 'domain_identifier');

  /// Reference to `glossary_terms` attribute.
  TfRef<List<String>> get glossaryTerms =>
      TfRef.attribute<List<String>>(this, 'glossary_terms');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `skip_deletion_check` attribute.
  TfRef<bool> get skipDeletionCheck =>
      TfRef.attribute<bool>(this, 'skip_deletion_check');
}
