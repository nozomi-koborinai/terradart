// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../nginx/azurerm_nginx_api_key.dart';
import '../nginx/azurerm_nginx_deployment.dart' show AzurermNginxDeployment;

/// Sensitive field paths for `azurerm_nginx_api_key`.
const Set<String> _azurermNginxApiKeySensitive = <String>{};

/// Factory wrapper for `azurerm_nginx_api_key`.
final class DataAzurermNginxApiKey extends Data {
  DataAzurermNginxApiKey(
    super.localName, {
    required TfArg<String> name,
    required RefTo<AzurermNginxDeployment> nginxDeploymentId,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'name': name,
           'nginx_deployment_id': nginxDeploymentId.encodeAs('id'),
         },
       );

  static const String tfType = 'azurerm_nginx_api_key';

  @override
  Set<String> get sensitiveFields => _azurermNginxApiKeySensitive;

  /// A reference to the `azurerm_nginx_api_key` this data source reads, for
  /// arguments typed `RefTo<AzurermNginxApiKey>`.
  RefTo<AzurermNginxApiKey> get ref => refAs<AzurermNginxApiKey>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `end_date_time` attribute.
  TfRef<String> get endDateTime =>
      TfRef.attribute<String>(this, 'end_date_time');

  /// Reference to `hint` attribute.
  TfRef<String> get hint => TfRef.attribute<String>(this, 'hint');

  /// Reference to `nginx_deployment_id` attribute.
  TfRef<String> get nginxDeploymentId =>
      TfRef.attribute<String>(this, 'nginx_deployment_id');
}
