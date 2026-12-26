// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../redis/azurerm_redis_cache.dart' show AzurermRedisCache;
import '../spring_cloud/azurerm_spring_cloud_app.dart'
    show AzurermSpringCloudApp;

/// Sensitive field paths for `azurerm_spring_cloud_app_redis_association`.
const Set<String> _azurermSpringCloudAppRedisAssociationSensitive = <String>{};

/// Factory wrapper for `azurerm_spring_cloud_app_redis_association`.
///
/// Associates a [Spring Cloud Application](spring_cloud_app.html) with a [Redis
/// Cache](redis_cache.html).
final class AzurermSpringCloudAppRedisAssociation extends Resource {
  AzurermSpringCloudAppRedisAssociation(
    super.localName, {
    required TfArg<String> name,
    required TfArg<String> redisAccessKey,
    required RefTo<AzurermRedisCache> redisCacheId,
    required RefTo<AzurermSpringCloudApp> springCloudAppId,
    TfArg<bool>? sslEnabled,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'name': name,
           'redis_access_key': redisAccessKey,
           'redis_cache_id': redisCacheId.encodeAs('id'),
           'spring_cloud_app_id': springCloudAppId.encodeAs('id'),
           'ssl_enabled': ?sslEnabled,
         },
       );

  static const String tfType = 'azurerm_spring_cloud_app_redis_association';

  @override
  Set<String> get sensitiveFields =>
      _azurermSpringCloudAppRedisAssociationSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AzurermSpringCloudAppRedisAssociation>`.
  RefTo<AzurermSpringCloudAppRedisAssociation> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `redis_access_key` attribute.
  TfRef<String> get redisAccessKey =>
      TfRef.attribute<String>(this, 'redis_access_key');

  /// Reference to `redis_cache_id` attribute.
  TfRef<String> get redisCacheId =>
      TfRef.attribute<String>(this, 'redis_cache_id');

  /// Reference to `spring_cloud_app_id` attribute.
  TfRef<String> get springCloudAppId =>
      TfRef.attribute<String>(this, 'spring_cloud_app_id');

  /// Reference to `ssl_enabled` attribute.
  TfRef<bool> get sslEnabled => TfRef.attribute<bool>(this, 'ssl_enabled');
}
