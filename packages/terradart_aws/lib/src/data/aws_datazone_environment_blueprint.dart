// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../datazone/aws_datazone_domain.dart' show AwsDatazoneDomain;

/// Sensitive field paths for `aws_datazone_environment_blueprint`.
const Set<String> _awsDatazoneEnvironmentBlueprintSensitive = <String>{};

/// Factory wrapper for `aws_datazone_environment_blueprint`.
final class DataAwsDatazoneEnvironmentBlueprint extends Data {
  DataAwsDatazoneEnvironmentBlueprint(
    super.localName, {
    required RefTo<AwsDatazoneDomain> domainId,
    required TfArg<bool> managed,
    required TfArg<String> name,
    TfArg<String>? region,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'domain_id': domainId.encodeAs('id'),
           'managed': managed,
           'name': name,
           'region': ?region,
         },
       );

  static const String tfType = 'aws_datazone_environment_blueprint';

  @override
  Set<String> get sensitiveFields => _awsDatazoneEnvironmentBlueprintSensitive;

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `blueprint_provider` attribute.
  TfRef<String> get blueprintProvider =>
      TfRef.attribute<String>(this, 'blueprint_provider');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `domain_id` attribute.
  TfRef<String> get domainId => TfRef.attribute<String>(this, 'domain_id');

  /// Reference to `managed` attribute.
  TfRef<bool> get managed => TfRef.attribute<bool>(this, 'managed');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');
}
