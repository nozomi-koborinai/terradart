// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../schemas/aws_schemas_registry.dart' show AwsSchemasRegistry;

/// Sensitive field paths for `aws_schemas_registry_policy`.
const Set<String> _awsSchemasRegistryPolicySensitive = <String>{};

/// Factory wrapper for `aws_schemas_registry_policy`.
final class AwsSchemasRegistryPolicy extends Resource {
  AwsSchemasRegistryPolicy(
    super.localName, {
    required TfArg<String> policy,
    TfArg<String>? region,
    required RefTo<AwsSchemasRegistry> registryName,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'policy': policy,
           'region': ?region,
           'registry_name': registryName.encodeAs('name'),
         },
       );

  static const String tfType = 'aws_schemas_registry_policy';

  @override
  Set<String> get sensitiveFields => _awsSchemasRegistryPolicySensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsSchemasRegistryPolicy>`.
  RefTo<AwsSchemasRegistryPolicy> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `policy` attribute.
  TfRef<String> get policy => TfRef.attribute<String>(this, 'policy');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `registry_name` attribute.
  TfRef<String> get registryName =>
      TfRef.attribute<String>(this, 'registry_name');
}
