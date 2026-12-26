// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../athena/aws_athena_database.dart' show AwsAthenaDatabase;
import '../athena/aws_athena_workgroup.dart' show AwsAthenaWorkgroup;

/// Sensitive field paths for `aws_athena_named_query`.
const Set<String> _awsAthenaNamedQuerySensitive = <String>{};

/// Factory wrapper for `aws_athena_named_query`.
final class AwsAthenaNamedQuery extends Resource {
  AwsAthenaNamedQuery(
    super.localName, {
    required RefTo<AwsAthenaDatabase> database,
    TfArg<String>? description,
    required TfArg<String> name,
    required TfArg<String> query,
    TfArg<String>? region,
    RefTo<AwsAthenaWorkgroup>? workgroup,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'database': database.encodeAs('name'),
           'description': ?description,
           'name': name,
           'query': query,
           'region': ?region,
           'workgroup': ?workgroup?.encodeAs('id'),
         },
       );

  static const String tfType = 'aws_athena_named_query';

  @override
  Set<String> get sensitiveFields => _awsAthenaNamedQuerySensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsAthenaNamedQuery>`.
  RefTo<AwsAthenaNamedQuery> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `database` attribute.
  TfRef<String> get database => TfRef.attribute<String>(this, 'database');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `query` attribute.
  TfRef<String> get query => TfRef.attribute<String>(this, 'query');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `workgroup` attribute.
  TfRef<String> get workgroup => TfRef.attribute<String>(this, 'workgroup');
}
