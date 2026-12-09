// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
// ignore_for_file: prefer_relative_imports
import 'package:terradart_core/terradart_core.dart';
import '../pipeline/cloudflare_pipeline.dart';
import '../account/cloudflare_account.dart' show CloudflareAccount;

/// Sensitive field paths for `cloudflare_pipeline`.
const Set<String> _cloudflarePipelineSensitive = <String>{};

/// Factory wrapper for `cloudflare_pipeline`.
///
/// Accepted Permissions
///
/// - `Pipelines Read` - `Pipelines Write`
final class DataCloudflarePipeline extends Data {
  static const String tfType = 'cloudflare_pipeline';

  DataCloudflarePipeline(
    super.localName, {
    RefTo<CloudflareAccount>? accountId,
    required TfArg<String> pipelineId,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'account_id': ?accountId?.encodeAs('id'),
           'pipeline_id': pipelineId,
         },
       );

  @override
  Set<String> get sensitiveFields => _cloudflarePipelineSensitive;

  /// A reference to the `cloudflare_pipeline` this data source reads, for
  /// arguments typed `RefTo<CloudflarePipeline>`.
  RefTo<CloudflarePipeline> get ref =>
      RefTo.read(this); // ignore: invalid_use_of_internal_member

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `created_at` attribute.
  TfRef<String> get createdAt => TfRef.attribute<String>(this, 'created_at');

  /// Reference to `failure_reason` attribute.
  TfRef<String> get failureReason =>
      TfRef.attribute<String>(this, 'failure_reason');

  /// Reference to `modified_at` attribute.
  TfRef<String> get modifiedAt => TfRef.attribute<String>(this, 'modified_at');

  /// Reference to `outdated` attribute.
  TfRef<bool> get outdated => TfRef.attribute<bool>(this, 'outdated');

  /// Reference to `sql` attribute.
  TfRef<String> get sql => TfRef.attribute<String>(this, 'sql');

  /// Reference to `status` attribute.
  TfRef<String> get status => TfRef.attribute<String>(this, 'status');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `pipeline_id` attribute.
  TfRef<String> get pipelineId => TfRef.attribute<String>(this, 'pipeline_id');
}
