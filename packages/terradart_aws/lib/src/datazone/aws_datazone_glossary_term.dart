// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../datazone/aws_datazone_domain.dart' show AwsDatazoneDomain;
import '../datazone/aws_datazone_glossary.dart' show AwsDatazoneGlossary;

/// Sensitive field paths for `aws_datazone_glossary_term`.
const Set<String> _awsDatazoneGlossaryTermSensitive = <String>{};

/// Datazone Glossary Term enum for `status`.
extension type const DatazoneGlossaryTermStatus._(TfArg<String> _)
    implements TfArg<String> {
  DatazoneGlossaryTermStatus.variable(String name)
    : this._(TfArg.variable(name));
  DatazoneGlossaryTermStatus.expression(String template)
    : this._(TfArg.expression(template));
  const DatazoneGlossaryTermStatus.arg(TfArg<String> arg) : this._(arg);

  static const enabled = DatazoneGlossaryTermStatus._(TfArgLiteral('ENABLED'));
  static const disabled = DatazoneGlossaryTermStatus._(
    TfArgLiteral('DISABLED'),
  );

  static const List<DatazoneGlossaryTermStatus> values = [enabled, disabled];
}

/// Typed helper for the `term_relations` block of
/// `aws_datazone_glossary_term` (derived from provider schema).
@immutable
final class DatazoneGlossaryTermRelations {
  const DatazoneGlossaryTermRelations({this.classifies, this.isA});

  final TfArg<List<RefTo<AwsDatazoneGlossaryTerm>>>? classifies;

  final TfArg<List<RefTo<AwsDatazoneGlossaryTerm>>>? isA;

  @internal
  Map<String, Object?> encode() => {
    'classifies': ?classifies?.encodeAs('id').toTfJson(),
    'is_a': ?isA?.encodeAs('id').toTfJson(),
  };
}

/// Factory wrapper for `aws_datazone_glossary_term`.
final class AwsDatazoneGlossaryTerm extends Resource {
  AwsDatazoneGlossaryTerm(
    super.localName, {
    RefTo<AwsDatazoneDomain>? domainIdentifier,
    required RefTo<AwsDatazoneGlossary> glossaryIdentifier,
    TfArg<String>? longDescription,
    required TfArg<String> name,
    TfArg<String>? region,
    TfArg<String>? shortDescription,
    DatazoneGlossaryTermStatus? status,
    List<DatazoneGlossaryTermRelations>? termRelations,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'domain_identifier': ?domainIdentifier?.encodeAs('id'),
           'glossary_identifier': glossaryIdentifier.encodeAs('id'),
           'long_description': ?longDescription,
           'name': name,
           'region': ?region,
           'short_description': ?shortDescription,
           'status': ?status,
           if (termRelations != null)
             'term_relations': TfArg.literal([
               for (final e in termRelations) e.encode(),
             ]),
         },
       );

  static const String tfType = 'aws_datazone_glossary_term';

  @override
  Set<String> get sensitiveFields => _awsDatazoneGlossaryTermSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsDatazoneGlossaryTerm>`.
  RefTo<AwsDatazoneGlossaryTerm> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `created_at` attribute.
  TfRef<String> get createdAt => TfRef.attribute<String>(this, 'created_at');

  /// Reference to `created_by` attribute.
  TfRef<String> get createdBy => TfRef.attribute<String>(this, 'created_by');

  /// Reference to `domain_identifier` attribute.
  TfRef<String> get domainIdentifier =>
      TfRef.attribute<String>(this, 'domain_identifier');

  /// Reference to `glossary_identifier` attribute.
  TfRef<String> get glossaryIdentifier =>
      TfRef.attribute<String>(this, 'glossary_identifier');

  /// Reference to `long_description` attribute.
  TfRef<String> get longDescription =>
      TfRef.attribute<String>(this, 'long_description');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `short_description` attribute.
  TfRef<String> get shortDescription =>
      TfRef.attribute<String>(this, 'short_description');

  /// Reference to `status` attribute.
  TfRef<String> get status => TfRef.attribute<String>(this, 'status');
}
