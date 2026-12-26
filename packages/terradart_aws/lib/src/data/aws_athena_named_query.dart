// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../athena/aws_athena_named_query.dart';
import '../athena/aws_athena_workgroup.dart' show AwsAthenaWorkgroup;

/// Sensitive field paths for `aws_athena_named_query`.
const Set<String> _awsAthenaNamedQuerySensitive = <String>{};

/// Factory wrapper for `aws_athena_named_query`.
final class DataAwsAthenaNamedQuery extends Data {
  DataAwsAthenaNamedQuery(
    super.localName, {
    required TfArg<String> name,
    TfArg<String>? region,
    RefTo<AwsAthenaWorkgroup>? workgroup,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'name': name,
           'region': ?region,
           'workgroup': ?workgroup?.encodeAs('id'),
         },
       );

  static const String tfType = 'aws_athena_named_query';

  @override
  Set<String> get sensitiveFields => _awsAthenaNamedQuerySensitive;

  /// A reference to the `aws_athena_named_query` this data source reads, for
  /// arguments typed `RefTo<AwsAthenaNamedQuery>`.
  RefTo<AwsAthenaNamedQuery> get ref => refAs<AwsAthenaNamedQuery>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `database` attribute.
  TfRef<String> get database => TfRef.attribute<String>(this, 'database');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `querystring` attribute.
  TfRef<String> get querystring => TfRef.attribute<String>(this, 'querystring');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `workgroup` attribute.
  TfRef<String> get workgroup => TfRef.attribute<String>(this, 'workgroup');
}
