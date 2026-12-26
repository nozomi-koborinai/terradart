// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../appsync/aws_appsync_graphql_api.dart' show AwsAppsyncGraphqlApi;

/// Sensitive field paths for `aws_appsync_type`.
const Set<String> _awsAppsyncTypeSensitive = <String>{};

/// Appsync Type enum for `format`.
extension type const AppsyncTypeFormat._(TfArg<String> _)
    implements TfArg<String> {
  AppsyncTypeFormat.variable(String name) : this._(TfArg.variable(name));
  AppsyncTypeFormat.expression(String template)
    : this._(TfArg.expression(template));
  const AppsyncTypeFormat.arg(TfArg<String> arg) : this._(arg);

  static const sdl = AppsyncTypeFormat._(TfArgLiteral('SDL'));
  static const json = AppsyncTypeFormat._(TfArgLiteral('JSON'));

  static const List<AppsyncTypeFormat> values = [sdl, json];
}

/// Factory wrapper for `aws_appsync_type`.
final class AwsAppsyncType extends Resource {
  AwsAppsyncType(
    super.localName, {
    required RefTo<AwsAppsyncGraphqlApi> apiId,
    required TfArg<String> definition,
    required AppsyncTypeFormat format,
    TfArg<String>? region,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'api_id': apiId.encodeAs('id'),
           'definition': definition,
           'format': format,
           'region': ?region,
         },
       );

  static const String tfType = 'aws_appsync_type';

  @override
  Set<String> get sensitiveFields => _awsAppsyncTypeSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsAppsyncType>`.
  RefTo<AwsAppsyncType> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `api_id` attribute.
  TfRef<String> get apiId => TfRef.attribute<String>(this, 'api_id');

  /// Reference to `definition` attribute.
  TfRef<String> get definition => TfRef.attribute<String>(this, 'definition');

  /// Reference to `format` attribute.
  TfRef<String> get format => TfRef.attribute<String>(this, 'format');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
