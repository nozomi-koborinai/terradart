// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../bigtable/google_bigtable_instance.dart' show GoogleBigtableInstance;
import '../bigtable/google_bigtable_instance_iam_policy.dart';

/// Sensitive field paths for `google_bigtable_instance_iam_policy`.
const Set<String> _googleBigtableInstanceIamPolicySensitive = <String>{};

/// Factory wrapper for `google_bigtable_instance_iam_policy`.
///
/// Read-only data source on the apply-excluded leftover path
/// (synth + `terraform validate` only). Do not apply.
final class DataGoogleBigtableInstanceIamPolicy extends Data {
  DataGoogleBigtableInstanceIamPolicy(
    super.localName, {
    required RefTo<GoogleBigtableInstance> instance,
    TfArg<String>? project,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {'instance': instance.encodeAs('name'), 'project': ?project},
       );

  static const String tfType = 'google_bigtable_instance_iam_policy';

  @override
  Set<String> get sensitiveFields => _googleBigtableInstanceIamPolicySensitive;

  /// A reference to the `google_bigtable_instance_iam_policy` this data source reads, for
  /// arguments typed `RefTo<GoogleBigtableInstanceIamPolicy>`.
  RefTo<GoogleBigtableInstanceIamPolicy> get ref =>
      refAs<GoogleBigtableInstanceIamPolicy>();

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `etag` attribute.
  TfRef<String> get etag => TfRef.attribute<String>(this, 'etag');

  /// Reference to `policy_data` attribute.
  TfRef<String> get policyData => TfRef.attribute<String>(this, 'policy_data');

  /// Reference to `instance` attribute.
  TfRef<String> get instance => TfRef.attribute<String>(this, 'instance');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');
}
