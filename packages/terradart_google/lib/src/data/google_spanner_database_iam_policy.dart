// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../spanner/google_spanner_database.dart' show GoogleSpannerDatabase;
import '../spanner/google_spanner_database_iam_policy.dart';
import '../spanner/google_spanner_instance.dart' show GoogleSpannerInstance;

/// Sensitive field paths for `google_spanner_database_iam_policy`.
const Set<String> _googleSpannerDatabaseIamPolicySensitive = <String>{};

/// Factory wrapper for `google_spanner_database_iam_policy`.
///
/// Read-only data source on the apply-excluded leftover path
/// (synth + `terraform validate` only). Do not apply.
final class DataGoogleSpannerDatabaseIamPolicy extends Data {
  DataGoogleSpannerDatabaseIamPolicy(
    super.localName, {
    required RefTo<GoogleSpannerDatabase> database,
    required RefTo<GoogleSpannerInstance> instance,
    TfArg<String>? project,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'database': database.encodeAs('name'),
           'instance': instance.encodeAs('name'),
           'project': ?project,
         },
       );

  static const String tfType = 'google_spanner_database_iam_policy';

  @override
  Set<String> get sensitiveFields => _googleSpannerDatabaseIamPolicySensitive;

  /// A reference to the `google_spanner_database_iam_policy` this data source reads, for
  /// arguments typed `RefTo<GoogleSpannerDatabaseIamPolicy>`.
  RefTo<GoogleSpannerDatabaseIamPolicy> get ref =>
      refAs<GoogleSpannerDatabaseIamPolicy>();

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `etag` attribute.
  TfRef<String> get etag => TfRef.attribute<String>(this, 'etag');

  /// Reference to `policy_data` attribute.
  TfRef<String> get policyData => TfRef.attribute<String>(this, 'policy_data');

  /// Reference to `database` attribute.
  TfRef<String> get database => TfRef.attribute<String>(this, 'database');

  /// Reference to `instance` attribute.
  TfRef<String> get instance => TfRef.attribute<String>(this, 'instance');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');
}
