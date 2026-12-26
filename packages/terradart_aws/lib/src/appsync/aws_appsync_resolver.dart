// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../appsync/aws_appsync_function.dart' show AwsAppsyncFunction;
import '../appsync/aws_appsync_graphql_api.dart' show AwsAppsyncGraphqlApi;

/// Sensitive field paths for `aws_appsync_resolver`.
const Set<String> _awsAppsyncResolverSensitive = <String>{};

/// Appsync Resolver enum for `kind`.
extension type const AppsyncResolverKind._(TfArg<String> _)
    implements TfArg<String> {
  AppsyncResolverKind.variable(String name) : this._(TfArg.variable(name));
  AppsyncResolverKind.expression(String template)
    : this._(TfArg.expression(template));
  const AppsyncResolverKind.arg(TfArg<String> arg) : this._(arg);

  static const unit = AppsyncResolverKind._(TfArgLiteral('UNIT'));
  static const pipeline = AppsyncResolverKind._(TfArgLiteral('PIPELINE'));

  static const List<AppsyncResolverKind> values = [unit, pipeline];
}

/// At most one of `data_source`, `pipeline_config` on `aws_appsync_resolver`: the provider rejects
/// more than one, so each variant sets one of them and a
/// null choice sets none.
///
/// Pick one with a dot shorthand: `.dataSource(...)`.
sealed class AppsyncResolverBackend {
  const AppsyncResolverBackend();

  /// Sets `data_source`.
  const factory AppsyncResolverBackend.dataSource(TfArg<String> dataSource) =
      AppsyncResolverBackendDataSource;

  /// Sets `pipeline_config`.
  const factory AppsyncResolverBackend.pipelineConfig(
    AppsyncResolverPipelineConfig pipelineConfig,
  ) = AppsyncResolverBackendPipelineConfig;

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

/// The [AppsyncResolverBackend.dataSource] choice: sets `data_source`.
final class AppsyncResolverBackendDataSource extends AppsyncResolverBackend {
  const AppsyncResolverBackendDataSource(this.dataSource);

  final TfArg<String> dataSource;

  @internal
  @override
  String get blockKey => 'data_source';

  @internal
  @override
  Map<String, Object?> encode() => {'data_source': dataSource.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'data_source': dataSource};
}

/// The [AppsyncResolverBackend.pipelineConfig] choice: sets `pipeline_config`.
final class AppsyncResolverBackendPipelineConfig
    extends AppsyncResolverBackend {
  const AppsyncResolverBackendPipelineConfig(this.pipelineConfig);

  final AppsyncResolverPipelineConfig pipelineConfig;

  @internal
  @override
  String get blockKey => 'pipeline_config';

  @internal
  @override
  Map<String, Object?> encode() => {'pipeline_config': pipelineConfig.encode()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'pipeline_config': TfArg.literal(pipelineConfig.encode()),
  };
}

/// Typed helper for the `caching_config` block of
/// `aws_appsync_resolver` (derived from provider schema).
@immutable
final class AppsyncResolverCachingConfig {
  const AppsyncResolverCachingConfig({this.cachingKeys, this.ttl});

  final TfArg<List<String>>? cachingKeys;

  final TfArg<num>? ttl;

  @internal
  Map<String, Object?> encode() => {
    'caching_keys': ?cachingKeys?.toTfJson(),
    'ttl': ?ttl?.toTfJson(),
  };
}

/// Typed helper for the `pipeline_config` block of
/// `aws_appsync_resolver` (derived from provider schema).
@immutable
final class AppsyncResolverPipelineConfig {
  const AppsyncResolverPipelineConfig({this.functions});

  final TfArg<List<RefTo<AwsAppsyncFunction>>>? functions;

  @internal
  Map<String, Object?> encode() => {
    'functions': ?functions?.encodeAs('function_id').toTfJson(),
  };
}

/// Typed helper for the `runtime` block of
/// `aws_appsync_resolver` (derived from provider schema).
@immutable
final class AppsyncResolverRuntime {
  const AppsyncResolverRuntime({
    required this.name,
    required this.runtimeVersion,
  });

  final AppsyncResolverName name;

  final TfArg<String> runtimeVersion;

  @internal
  Map<String, Object?> encode() => {
    'name': name.toTfJson(),
    'runtime_version': runtimeVersion.toTfJson(),
  };
}

/// `name` — derived from the provider schema description.
extension type const AppsyncResolverName._(TfArg<String> _)
    implements TfArg<String> {
  AppsyncResolverName.variable(String name) : this._(TfArg.variable(name));
  AppsyncResolverName.expression(String template)
    : this._(TfArg.expression(template));
  const AppsyncResolverName.arg(TfArg<String> arg) : this._(arg);

  static const appsyncJs = AppsyncResolverName._(TfArgLiteral('APPSYNC_JS'));

  static const List<AppsyncResolverName> values = [appsyncJs];
}

/// Typed helper for the `sync_config` block of
/// `aws_appsync_resolver` (derived from provider schema).
@immutable
final class AppsyncResolverSyncConfig {
  const AppsyncResolverSyncConfig({
    this.conflictDetection,
    this.conflictHandler,
    this.lambdaConflictHandlerConfig,
  });

  final AppsyncResolverConflictDetection? conflictDetection;

  final AppsyncResolverConflictHandler? conflictHandler;

  final AppsyncResolverLambdaConflictHandlerConfig? lambdaConflictHandlerConfig;

  @internal
  Map<String, Object?> encode() => {
    'conflict_detection': ?conflictDetection?.toTfJson(),
    'conflict_handler': ?conflictHandler?.toTfJson(),
    'lambda_conflict_handler_config': ?lambdaConflictHandlerConfig?.encode(),
  };
}

/// `conflict_detection` — derived from the provider schema description.
extension type const AppsyncResolverConflictDetection._(TfArg<String> _)
    implements TfArg<String> {
  AppsyncResolverConflictDetection.variable(String name)
    : this._(TfArg.variable(name));
  AppsyncResolverConflictDetection.expression(String template)
    : this._(TfArg.expression(template));
  const AppsyncResolverConflictDetection.arg(TfArg<String> arg) : this._(arg);

  static const version = AppsyncResolverConflictDetection._(
    TfArgLiteral('VERSION'),
  );
  static const none = AppsyncResolverConflictDetection._(TfArgLiteral('NONE'));

  static const List<AppsyncResolverConflictDetection> values = [version, none];
}

/// `conflict_handler` — derived from the provider schema description.
extension type const AppsyncResolverConflictHandler._(TfArg<String> _)
    implements TfArg<String> {
  AppsyncResolverConflictHandler.variable(String name)
    : this._(TfArg.variable(name));
  AppsyncResolverConflictHandler.expression(String template)
    : this._(TfArg.expression(template));
  const AppsyncResolverConflictHandler.arg(TfArg<String> arg) : this._(arg);

  static const optimisticConcurrency = AppsyncResolverConflictHandler._(
    TfArgLiteral('OPTIMISTIC_CONCURRENCY'),
  );
  static const lambda = AppsyncResolverConflictHandler._(
    TfArgLiteral('LAMBDA'),
  );
  static const automerge = AppsyncResolverConflictHandler._(
    TfArgLiteral('AUTOMERGE'),
  );
  static const none = AppsyncResolverConflictHandler._(TfArgLiteral('NONE'));

  static const List<AppsyncResolverConflictHandler> values = [
    optimisticConcurrency,
    lambda,
    automerge,
    none,
  ];
}

/// Typed helper for the `sync_config.lambda_conflict_handler_config` block of
/// `aws_appsync_resolver` (derived from provider schema).
@immutable
final class AppsyncResolverLambdaConflictHandlerConfig {
  const AppsyncResolverLambdaConflictHandlerConfig({
    this.lambdaConflictHandlerArn,
  });

  final TfArg<String>? lambdaConflictHandlerArn;

  @internal
  Map<String, Object?> encode() => {
    'lambda_conflict_handler_arn': ?lambdaConflictHandlerArn?.toTfJson(),
  };
}

/// Factory wrapper for `aws_appsync_resolver`.
final class AwsAppsyncResolver extends Resource {
  AwsAppsyncResolver(
    super.localName, {
    required RefTo<AwsAppsyncGraphqlApi> apiId,
    TfArg<String>? code,
    AppsyncResolverBackend? backend,
    required TfArg<String> field,
    AppsyncResolverKind? kind,
    TfArg<num>? maxBatchSize,
    TfArg<String>? region,
    TfArg<String>? requestTemplate,
    TfArg<String>? responseTemplate,
    required TfArg<String> type,
    AppsyncResolverCachingConfig? cachingConfig,
    AppsyncResolverRuntime? runtime,
    AppsyncResolverSyncConfig? syncConfig,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'api_id': apiId.encodeAs('id'),
           'code': ?code,
           ...?backend?.argMap,
           'field': field,
           'kind': ?kind,
           'max_batch_size': ?maxBatchSize,
           'region': ?region,
           'request_template': ?requestTemplate,
           'response_template': ?responseTemplate,
           'type': type,
           if (cachingConfig != null)
             'caching_config': TfArg.literal(cachingConfig.encode()),
           if (runtime != null) 'runtime': TfArg.literal(runtime.encode()),
           if (syncConfig != null)
             'sync_config': TfArg.literal(syncConfig.encode()),
         },
       );

  static const String tfType = 'aws_appsync_resolver';

  @override
  Set<String> get sensitiveFields => _awsAppsyncResolverSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsAppsyncResolver>`.
  RefTo<AwsAppsyncResolver> get ref => RefTo.of(this);

  /// Reference to `kind` attribute.
  TfRef<String> get kindAttr => TfRef.attribute<String>(this, 'kind');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `api_id` attribute.
  TfRef<String> get apiId => TfRef.attribute<String>(this, 'api_id');

  /// Reference to `code` attribute.
  TfRef<String> get code => TfRef.attribute<String>(this, 'code');

  /// Reference to `data_source` attribute.
  TfRef<String> get dataSource => TfRef.attribute<String>(this, 'data_source');

  /// Reference to `field` attribute.
  TfRef<String> get field => TfRef.attribute<String>(this, 'field');

  /// Reference to `max_batch_size` attribute.
  TfRef<num> get maxBatchSize => TfRef.attribute<num>(this, 'max_batch_size');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `request_template` attribute.
  TfRef<String> get requestTemplate =>
      TfRef.attribute<String>(this, 'request_template');

  /// Reference to `response_template` attribute.
  TfRef<String> get responseTemplate =>
      TfRef.attribute<String>(this, 'response_template');

  /// Reference to `type` attribute.
  TfRef<String> get type => TfRef.attribute<String>(this, 'type');
}
