// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;
import '../workflow/cloudflare_workflow.dart';

/// Sensitive field paths for `cloudflare_workflow`.
const Set<String> _cloudflareWorkflowSensitive = <String>{};

/// Exactly one of `workflow_name`, `filter` on `data.cloudflare_workflow`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.workflowName(...)`.
sealed class DataWorkflowLookup {
  const DataWorkflowLookup();

  /// Sets `workflow_name`.
  const factory DataWorkflowLookup.workflowName(TfArg<String> workflowName) =
      DataWorkflowLookupWorkflowName;

  /// Sets `filter`.
  const factory DataWorkflowLookup.filter(DataWorkflowFilter filter) =
      DataWorkflowLookupFilter;

  /// The Terraform argument this choice sets.
  @internal
  String get blockKey;

  @internal
  Map<String, Object?> encode();

  /// The resource arguments behind [encode], as the caller's
  /// [TfArg]s.
  @internal
  Map<String, TfArg<Object?>> get argMap;
}

/// The [DataWorkflowLookup.workflowName] choice: sets `workflow_name`.
final class DataWorkflowLookupWorkflowName extends DataWorkflowLookup {
  const DataWorkflowLookupWorkflowName(this.workflowName);

  final TfArg<String> workflowName;

  @internal
  @override
  String get blockKey => 'workflow_name';

  @internal
  @override
  Map<String, Object?> encode() => {'workflow_name': workflowName.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'workflow_name': workflowName};
}

/// The [DataWorkflowLookup.filter] choice: sets `filter`.
final class DataWorkflowLookupFilter extends DataWorkflowLookup {
  const DataWorkflowLookupFilter(this.filter);

  final DataWorkflowFilter filter;

  @internal
  @override
  String get blockKey => 'filter';

  @internal
  @override
  Map<String, Object?> encode() => {'filter': filter.encode()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'filter': TfArg.literal(filter.encode()),
  };
}

/// Typed helper for the `filter` block of
/// `cloudflare_workflow` (derived from provider schema).
@immutable
final class DataWorkflowFilter {
  const DataWorkflowFilter({this.search});

  final TfArg<String>? search;

  @internal
  Map<String, Object?> encode() => {'search': ?search?.toTfJson()};
}

/// Factory wrapper for `cloudflare_workflow`.
///
/// Accepted Permissions
///
/// - `Granular Workers Scripts Read` - `Individual Workers Admin` - `Individual
/// Workers Content Read-Only` - `Individual Workers Editor` - `Individual
/// Workers Metadata Read-Only` - `Workers Admin` - `Workers Content Read-Only`
/// - `Workers Editor` - `Workers Metadata Read-Only` - `Workers Scripts Read` -
/// `Workers Scripts Write` - `Workers Tail Read`
final class DataCloudflareWorkflow extends Data {
  DataCloudflareWorkflow(
    super.localName, {
    RefTo<CloudflareAccount>? accountId,
    required DataWorkflowLookup lookup,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {'account_id': ?accountId?.encodeAs('id'), ...lookup.argMap},
       );

  static const String tfType = 'cloudflare_workflow';

  @override
  Set<String> get sensitiveFields => _cloudflareWorkflowSensitive;

  /// A reference to the `cloudflare_workflow` this data source reads, for
  /// arguments typed `RefTo<CloudflareWorkflow>`.
  RefTo<CloudflareWorkflow> get ref => refAs<CloudflareWorkflow>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `class_name` attribute.
  TfRef<String> get className => TfRef.attribute<String>(this, 'class_name');

  /// Reference to `created_on` attribute.
  TfRef<String> get createdOn => TfRef.attribute<String>(this, 'created_on');

  /// Reference to `instances` attribute.
  TfRef<Map<String, num>> get instances =>
      TfRef.attribute<Map<String, num>>(this, 'instances');

  /// Reference to `jurisdiction` attribute.
  TfRef<String> get jurisdiction =>
      TfRef.attribute<String>(this, 'jurisdiction');

  /// Reference to `modified_on` attribute.
  TfRef<String> get modifiedOn => TfRef.attribute<String>(this, 'modified_on');

  /// Reference to `script_deleted` attribute.
  TfRef<bool> get scriptDeleted =>
      TfRef.attribute<bool>(this, 'script_deleted');

  /// Reference to `script_name` attribute.
  TfRef<String> get scriptName => TfRef.attribute<String>(this, 'script_name');

  /// Reference to `triggered_on` attribute.
  TfRef<String> get triggeredOn =>
      TfRef.attribute<String>(this, 'triggered_on');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `workflow_name` attribute.
  TfRef<String> get workflowName =>
      TfRef.attribute<String>(this, 'workflow_name');
}
