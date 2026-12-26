// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../dataproc/google_dataproc_metastore_service.dart'
    show GoogleDataprocMetastoreService;
import '../iam/iam_principal.dart' show IamPrincipal;

/// Sensitive field paths for `google_dataproc_metastore_database_iam_binding`.
const Set<String> _googleDataprocMetastoreDatabaseIamBindingSensitive =
    <String>{};

/// Typed helper for the `condition` block of
/// `google_dataproc_metastore_database_iam_binding` (derived from provider schema).
@immutable
final class DataprocMetastoreDatabaseIamBindingCondition {
  const DataprocMetastoreDatabaseIamBindingCondition({
    this.description,
    required this.expression,
    required this.title,
  });

  final TfArg<String>? description;

  final TfArg<String> expression;

  final TfArg<String> title;

  @internal
  Map<String, Object?> encode() => {
    'description': ?description?.toTfJson(),
    'expression': expression.toTfJson(),
    'title': title.toTfJson(),
  };
}

/// Factory wrapper for `google_dataproc_metastore_database_iam_binding`.
///
/// Authoritative IAM binding for a single `role` on a Dataproc Metastore database.
///
/// Replaces the entire member list for that role, overwriting grants made
/// outside Terraform. Prefer [GoogleDataprocMetastoreDatabaseIamMember] for additive grants.
final class GoogleDataprocMetastoreDatabaseIamBinding extends Resource {
  GoogleDataprocMetastoreDatabaseIamBinding(
    super.localName, {
    required RefTo<GoogleDataprocMetastoreService> serviceId,
    required TfArg<String> database,
    required TfArg<String> role,
    required List<IamPrincipal> members,
    TfArg<String>? location,
    DataprocMetastoreDatabaseIamBindingCondition? condition,
    TfArg<String>? project,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'service_id': serviceId.encodeAs('service_id'),
           'database': database,
           'role': role,
           'members': members.encode(),
           'location': ?location,
           if (condition != null)
             'condition': TfArg.literal(condition.encode()),
           'project': ?project,
         },
       );

  static const String tfType = 'google_dataproc_metastore_database_iam_binding';

  @override
  Set<String> get sensitiveFields =>
      _googleDataprocMetastoreDatabaseIamBindingSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleDataprocMetastoreDatabaseIamBinding>`.
  RefTo<GoogleDataprocMetastoreDatabaseIamBinding> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `etag` attribute.
  TfRef<String> get etag => TfRef.attribute<String>(this, 'etag');

  /// Reference to `database` attribute.
  TfRef<String> get database => TfRef.attribute<String>(this, 'database');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `members` attribute.
  TfRef<List<String>> get members =>
      TfRef.attribute<List<String>>(this, 'members');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');

  /// Reference to `role` attribute.
  TfRef<String> get role => TfRef.attribute<String>(this, 'role');

  /// Reference to `service_id` attribute.
  TfRef<String> get serviceId => TfRef.attribute<String>(this, 'service_id');
}
