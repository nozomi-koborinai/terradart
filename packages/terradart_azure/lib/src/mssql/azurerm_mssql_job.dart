// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../mssql/azurerm_mssql_job_agent.dart' show AzurermMssqlJobAgent;

/// Sensitive field paths for `azurerm_mssql_job`.
const Set<String> _azurermMssqlJobSensitive = <String>{};

/// Factory wrapper for `azurerm_mssql_job`.
final class AzurermMssqlJob extends Resource {
  AzurermMssqlJob(
    super.localName, {
    TfArg<String>? description,
    required RefTo<AzurermMssqlJobAgent> jobAgentId,
    required TfArg<String> name,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'description': ?description,
           'job_agent_id': jobAgentId.encodeAs('id'),
           'name': name,
         },
       );

  static const String tfType = 'azurerm_mssql_job';

  @override
  Set<String> get sensitiveFields => _azurermMssqlJobSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermMssqlJob>`.
  RefTo<AzurermMssqlJob> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `job_agent_id` attribute.
  TfRef<String> get jobAgentId => TfRef.attribute<String>(this, 'job_agent_id');
}
