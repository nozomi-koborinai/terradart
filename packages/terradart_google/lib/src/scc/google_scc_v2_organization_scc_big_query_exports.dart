// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../bigquery/google_bigquery_dataset.dart' show GoogleBigqueryDataset;

/// Sensitive field paths for `google_scc_v2_organization_scc_big_query_exports`.
const Set<String> _googleSccV2OrganizationSccBigQueryExportsSensitive =
    <String>{};

/// Factory wrapper for `google_scc_v2_organization_scc_big_query_exports`.
///
/// A Cloud Security Command Center (Cloud SCC) Big Query Export Config. It
/// represents exporting Security Command Center data, including assets,
/// findings, and security marks using gcloud scc bqexports ~> **Note:** In
/// order to use Cloud SCC resources, your organization must be enrolled in [SCC
/// Standard/Premium](https://cloud.google.com/security-command-center/docs/quickstart-security-command-center).
/// Without doing so, you may run into errors during resource creation.
///
/// SCC v2 organization BigQuery exports (bulk) — leftover factory on the
/// apply-excluded path (synth + `terraform validate` only).
///
/// Needs an organization / folder / external artifact that
/// standalone terradart-validate cannot supply. Do not apply.
final class GoogleSccV2OrganizationSccBigQueryExports extends Resource {
  GoogleSccV2OrganizationSccBigQueryExports(
    super.localName, {
    required TfArg<String> bigQueryExportId,
    RefTo<GoogleBigqueryDataset>? dataset,
    TfArg<bool>? deletionNotificationsEnabled,
    TfArg<String>? deletionPolicy,
    TfArg<String>? description,
    TfArg<String>? filter,
    TfArg<String>? location,
    TfArg<String>? name,
    required TfArg<String> organization,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'big_query_export_id': bigQueryExportId,
           'dataset': ?dataset?.encodeAs('id'),
           'deletion_notifications_enabled': ?deletionNotificationsEnabled,
           'deletion_policy': ?deletionPolicy,
           'description': ?description,
           'filter': ?filter,
           'location': ?location,
           'name': ?name,
           'organization': organization,
         },
       );

  static const String tfType =
      'google_scc_v2_organization_scc_big_query_exports';

  @override
  Set<String> get sensitiveFields =>
      _googleSccV2OrganizationSccBigQueryExportsSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleSccV2OrganizationSccBigQueryExports>`.
  RefTo<GoogleSccV2OrganizationSccBigQueryExports> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `create_time` attribute.
  TfRef<String> get createTime => TfRef.attribute<String>(this, 'create_time');

  /// Reference to `most_recent_editor` attribute.
  TfRef<String> get mostRecentEditor =>
      TfRef.attribute<String>(this, 'most_recent_editor');

  /// Reference to `principal` attribute.
  TfRef<String> get principal => TfRef.attribute<String>(this, 'principal');

  /// Reference to `update_time` attribute.
  TfRef<String> get updateTime => TfRef.attribute<String>(this, 'update_time');

  /// Reference to `big_query_export_id` attribute.
  TfRef<String> get bigQueryExportId =>
      TfRef.attribute<String>(this, 'big_query_export_id');

  /// Reference to `dataset` attribute.
  TfRef<String> get dataset => TfRef.attribute<String>(this, 'dataset');

  /// Reference to `deletion_notifications_enabled` attribute.
  TfRef<bool> get deletionNotificationsEnabled =>
      TfRef.attribute<bool>(this, 'deletion_notifications_enabled');

  /// Reference to `deletion_policy` attribute.
  TfRef<String> get deletionPolicy =>
      TfRef.attribute<String>(this, 'deletion_policy');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `filter` attribute.
  TfRef<String> get filter => TfRef.attribute<String>(this, 'filter');

  /// Reference to `location` attribute.
  TfRef<String> get location => TfRef.attribute<String>(this, 'location');

  /// Reference to `organization` attribute.
  TfRef<String> get organization =>
      TfRef.attribute<String>(this, 'organization');
}
