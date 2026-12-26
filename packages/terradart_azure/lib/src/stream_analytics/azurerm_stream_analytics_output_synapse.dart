// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../resource/azurerm_resource_group.dart' show AzurermResourceGroup;
import '../stream_analytics/azurerm_stream_analytics_job.dart'
    show AzurermStreamAnalyticsJob;

/// Sensitive field paths for `azurerm_stream_analytics_output_synapse`.
const Set<String> _azurermStreamAnalyticsOutputSynapseSensitive = <String>{
  'password',
};

/// Factory wrapper for `azurerm_stream_analytics_output_synapse`.
///
/// Manages a Stream Analytics Output to an Azure Synapse Analytics Workspace.
final class AzurermStreamAnalyticsOutputSynapse extends Resource {
  AzurermStreamAnalyticsOutputSynapse(
    super.localName, {
    required TfArg<String> database,
    required TfArg<String> name,
    required Sensitive<String> password,
    required RefTo<AzurermResourceGroup> resourceGroupName,
    required TfArg<String> server,
    required RefTo<AzurermStreamAnalyticsJob> streamAnalyticsJobName,
    required TfArg<String> table,
    required TfArg<String> user,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'database': database,
           'name': name,
           'password': password,
           'resource_group_name': resourceGroupName.encodeAs('name'),
           'server': server,
           'stream_analytics_job_name': streamAnalyticsJobName.encodeAs('name'),
           'table': table,
           'user': user,
         },
       );

  static const String tfType = 'azurerm_stream_analytics_output_synapse';

  @override
  Set<String> get sensitiveFields =>
      _azurermStreamAnalyticsOutputSynapseSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermStreamAnalyticsOutputSynapse>`.
  RefTo<AzurermStreamAnalyticsOutputSynapse> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `database` attribute.
  TfRef<String> get database => TfRef.attribute<String>(this, 'database');

  /// Reference to `password` attribute.
  TfRef<String> get password => TfRef.attribute<String>(this, 'password');

  /// Reference to `resource_group_name` attribute.
  TfRef<String> get resourceGroupName =>
      TfRef.attribute<String>(this, 'resource_group_name');

  /// Reference to `server` attribute.
  TfRef<String> get server => TfRef.attribute<String>(this, 'server');

  /// Reference to `stream_analytics_job_name` attribute.
  TfRef<String> get streamAnalyticsJobName =>
      TfRef.attribute<String>(this, 'stream_analytics_job_name');

  /// Reference to `table` attribute.
  TfRef<String> get table => TfRef.attribute<String>(this, 'table');

  /// Reference to `user` attribute.
  TfRef<String> get user => TfRef.attribute<String>(this, 'user');
}
