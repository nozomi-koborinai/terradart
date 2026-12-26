// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;
import '../queues/cloudflare_queue.dart' show CloudflareQueue;
import '../workflow/cloudflare_workflow.dart' show CloudflareWorkflow;

/// Sensitive field paths for `cloudflare_workers_script`.
const Set<String> _cloudflareWorkersScriptSensitive = <String>{
  'assets.jwt',
  'bindings.key_base64',
  'bindings.key_jwk',
  'bindings.text',
};

/// Workers Script Bindings enum for `bindings_inherit`.
extension type const WorkersScriptBindingsInherit._(TfArg<String> _)
    implements TfArg<String> {
  WorkersScriptBindingsInherit.variable(String name)
    : this._(TfArg.variable(name));
  WorkersScriptBindingsInherit.expression(String template)
    : this._(TfArg.expression(template));
  const WorkersScriptBindingsInherit.arg(TfArg<String> arg) : this._(arg);

  static const strict = WorkersScriptBindingsInherit._(TfArgLiteral('strict'));

  static const List<WorkersScriptBindingsInherit> values = [strict];
}

/// Workers Script Content enum for `content_type`.
extension type const WorkersScriptContentType._(TfArg<String> _)
    implements TfArg<String> {
  WorkersScriptContentType.variable(String name) : this._(TfArg.variable(name));
  WorkersScriptContentType.expression(String template)
    : this._(TfArg.expression(template));
  const WorkersScriptContentType.arg(TfArg<String> arg) : this._(arg);

  static const applicationJavascriptModule = WorkersScriptContentType._(
    TfArgLiteral('application/javascript+module'),
  );
  static const applicationJavascript = WorkersScriptContentType._(
    TfArgLiteral('application/javascript'),
  );
  static const textJavascriptModule = WorkersScriptContentType._(
    TfArgLiteral('text/javascript+module'),
  );
  static const textJavascript = WorkersScriptContentType._(
    TfArgLiteral('text/javascript'),
  );
  static const textXPython = WorkersScriptContentType._(
    TfArgLiteral('text/x-python'),
  );

  static const List<WorkersScriptContentType> values = [
    applicationJavascriptModule,
    applicationJavascript,
    textJavascriptModule,
    textJavascript,
    textXPython,
  ];
}

/// Workers Script Usage enum for `usage_model`.
extension type const WorkersScriptUsageModel._(TfArg<String> _)
    implements TfArg<String> {
  WorkersScriptUsageModel.variable(String name) : this._(TfArg.variable(name));
  WorkersScriptUsageModel.expression(String template)
    : this._(TfArg.expression(template));
  const WorkersScriptUsageModel.arg(TfArg<String> arg) : this._(arg);

  static const standard = WorkersScriptUsageModel._(TfArgLiteral('standard'));
  static const bundled = WorkersScriptUsageModel._(TfArgLiteral('bundled'));
  static const unbound = WorkersScriptUsageModel._(TfArgLiteral('unbound'));

  static const List<WorkersScriptUsageModel> values = [
    standard,
    bundled,
    unbound,
  ];
}

/// At most one of `content`, `content_file` on `cloudflare_workers_script`: the provider rejects
/// more than one, so each variant sets one of them and a
/// null choice sets none.
///
/// Pick one with a dot shorthand: `.content(...)`.
sealed class WorkersScriptContent {
  const WorkersScriptContent();

  /// Sets `content`.
  const factory WorkersScriptContent.content(TfArg<String> content) =
      WorkersScriptContentChoice;

  /// Sets `content_file`.
  const factory WorkersScriptContent.contentFile(TfArg<String> contentFile) =
      WorkersScriptContentFile;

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

/// The [WorkersScriptContent.content] choice: sets `content`.
final class WorkersScriptContentChoice extends WorkersScriptContent {
  const WorkersScriptContentChoice(this.content);

  final TfArg<String> content;

  @internal
  @override
  String get blockKey => 'content';

  @internal
  @override
  Map<String, Object?> encode() => {'content': content.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'content': content};
}

/// The [WorkersScriptContent.contentFile] choice: sets `content_file`.
final class WorkersScriptContentFile extends WorkersScriptContent {
  const WorkersScriptContentFile(this.contentFile);

  final TfArg<String> contentFile;

  @internal
  @override
  String get blockKey => 'content_file';

  @internal
  @override
  Map<String, Object?> encode() => {'content_file': contentFile.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'content_file': contentFile};
}

/// Typed helper for the `annotations` block of
/// `cloudflare_workers_script` (derived from provider schema).
@immutable
final class WorkersScriptAnnotations {
  const WorkersScriptAnnotations({this.workersMessage, this.workersTag});

  final TfArg<String>? workersMessage;

  final TfArg<String>? workersTag;

  @internal
  Map<String, Object?> encode() => {
    'workers_message': ?workersMessage?.toTfJson(),
    'workers_tag': ?workersTag?.toTfJson(),
  };
}

/// Typed helper for the `assets` block of
/// `cloudflare_workers_script` (derived from provider schema).
@immutable
final class WorkersScriptAssets {
  const WorkersScriptAssets({this.source, this.config});

  final WorkersScriptSource? source;

  final WorkersScriptConfig? config;

  @internal
  Map<String, Object?> encode() => {
    ...?source?.encode(),
    'config': ?config?.encode(),
  };
}

/// At most one of `directory`, `jwt` on the `assets` block of `cloudflare_workers_script`: the provider rejects
/// more than one, so each variant sets one of them and a
/// null choice sets none.
///
/// Pick one with a dot shorthand: `.directory(...)`.
sealed class WorkersScriptSource {
  const WorkersScriptSource();

  /// Sets `directory`.
  const factory WorkersScriptSource.directory(TfArg<String> directory) =
      WorkersScriptSourceDirectory;

  /// Sets `jwt`.
  const factory WorkersScriptSource.jwt(Sensitive<String> jwt) =
      WorkersScriptSourceJwt;

  /// The Terraform argument this choice sets.
  @internal
  String get blockKey;

  @internal
  Map<String, Object?> encode();
}

/// The [WorkersScriptSource.directory] choice: sets `directory`.
final class WorkersScriptSourceDirectory extends WorkersScriptSource {
  const WorkersScriptSourceDirectory(this.directory);

  final TfArg<String> directory;

  @internal
  @override
  String get blockKey => 'directory';

  @internal
  @override
  Map<String, Object?> encode() => {'directory': directory.toTfJson()};
}

/// The [WorkersScriptSource.jwt] choice: sets `jwt`.
final class WorkersScriptSourceJwt extends WorkersScriptSource {
  const WorkersScriptSourceJwt(this.jwt);

  final Sensitive<String> jwt;

  @internal
  @override
  String get blockKey => 'jwt';

  @internal
  @override
  Map<String, Object?> encode() => {'jwt': jwt.toTfJson()};
}

/// Typed helper for the `assets.config` block of
/// `cloudflare_workers_script` (derived from provider schema).
@immutable
final class WorkersScriptConfig {
  const WorkersScriptConfig({
    this.basePath,
    this.headers,
    this.htmlHandling,
    this.notFoundHandling,
    this.redirects,
    this.runWorkerFirst,
    this.serveDirectly,
  });

  final TfArg<String>? basePath;

  final TfArg<String>? headers;

  final WorkersScriptHtmlHandling? htmlHandling;

  final WorkersScriptNotFoundHandling? notFoundHandling;

  final TfArg<String>? redirects;

  final TfArg<Object?>? runWorkerFirst;

  final TfArg<bool>? serveDirectly;

  @internal
  Map<String, Object?> encode() => {
    'base_path': ?basePath?.toTfJson(),
    'headers': ?headers?.toTfJson(),
    'html_handling': ?htmlHandling?.toTfJson(),
    'not_found_handling': ?notFoundHandling?.toTfJson(),
    'redirects': ?redirects?.toTfJson(),
    'run_worker_first': ?runWorkerFirst?.toTfJson(),
    'serve_directly': ?serveDirectly?.toTfJson(),
  };
}

/// `html_handling` — derived from the provider schema description.
extension type const WorkersScriptHtmlHandling._(TfArg<String> _)
    implements TfArg<String> {
  WorkersScriptHtmlHandling.variable(String name)
    : this._(TfArg.variable(name));
  WorkersScriptHtmlHandling.expression(String template)
    : this._(TfArg.expression(template));
  const WorkersScriptHtmlHandling.arg(TfArg<String> arg) : this._(arg);

  static const autoTrailingSlash = WorkersScriptHtmlHandling._(
    TfArgLiteral('auto-trailing-slash'),
  );
  static const forceTrailingSlash = WorkersScriptHtmlHandling._(
    TfArgLiteral('force-trailing-slash'),
  );
  static const dropTrailingSlash = WorkersScriptHtmlHandling._(
    TfArgLiteral('drop-trailing-slash'),
  );
  static const none = WorkersScriptHtmlHandling._(TfArgLiteral('none'));

  static const List<WorkersScriptHtmlHandling> values = [
    autoTrailingSlash,
    forceTrailingSlash,
    dropTrailingSlash,
    none,
  ];
}

/// `not_found_handling` — derived from the provider schema description.
extension type const WorkersScriptNotFoundHandling._(TfArg<String> _)
    implements TfArg<String> {
  WorkersScriptNotFoundHandling.variable(String name)
    : this._(TfArg.variable(name));
  WorkersScriptNotFoundHandling.expression(String template)
    : this._(TfArg.expression(template));
  const WorkersScriptNotFoundHandling.arg(TfArg<String> arg) : this._(arg);

  static const none = WorkersScriptNotFoundHandling._(TfArgLiteral('none'));
  static const v404Page = WorkersScriptNotFoundHandling._(
    TfArgLiteral('404-page'),
  );
  static const singlePageApplication = WorkersScriptNotFoundHandling._(
    TfArgLiteral('single-page-application'),
  );

  static const List<WorkersScriptNotFoundHandling> values = [
    none,
    v404Page,
    singlePageApplication,
  ];
}

/// Typed helper for the `bindings` block of
/// `cloudflare_workers_script` (derived from provider schema).
@immutable
final class WorkersScriptBindings {
  const WorkersScriptBindings({
    this.algorithm,
    this.allowedDestinationAddresses,
    this.allowedSenderAddresses,
    this.appId,
    this.bucketName,
    this.certificateId,
    this.className,
    this.databaseId,
    this.dataset,
    this.destinationAddress,
    this.dispatchNamespace,
    this.entrypoint,
    this.environment,
    this.format,
    this.id,
    this.indexName,
    this.instanceName,
    this.json,
    this.jurisdiction,
    this.keyBase64,
    this.keyJwk,
    required this.name,
    this.namespace,
    this.namespaceId,
    this.networkId,
    this.oldName,
    this.part,
    this.pipeline,
    this.queueName,
    this.scriptName,
    this.secretName,
    this.service,
    this.serviceId,
    this.storeId,
    this.stream,
    this.text,
    this.tunnelId,
    required this.type,
    this.usages,
    this.versionId,
    this.workflowName,
    this.outbound,
    this.retry,
    this.simple,
  });

  final TfArg<String>? algorithm;

  final TfArg<List<String>>? allowedDestinationAddresses;

  final TfArg<List<String>>? allowedSenderAddresses;

  final TfArg<String>? appId;

  final TfArg<String>? bucketName;

  final TfArg<String>? certificateId;

  final TfArg<String>? className;

  final TfArg<String>? databaseId;

  final TfArg<String>? dataset;

  final TfArg<String>? destinationAddress;

  final TfArg<String>? dispatchNamespace;

  final TfArg<String>? entrypoint;

  final TfArg<String>? environment;

  final WorkersScriptFormat? format;

  final TfArg<String>? id;

  final TfArg<String>? indexName;

  final TfArg<String>? instanceName;

  final TfArg<String>? json;

  final WorkersScriptJurisdiction? jurisdiction;

  final Sensitive<String>? keyBase64;

  final Sensitive<String>? keyJwk;

  final TfArg<String> name;

  final TfArg<String>? namespace;

  final TfArg<String>? namespaceId;

  final TfArg<String>? networkId;

  final TfArg<String>? oldName;

  final TfArg<String>? part;

  final TfArg<String>? pipeline;

  final RefTo<CloudflareQueue>? queueName;

  final TfArg<String>? scriptName;

  final TfArg<String>? secretName;

  final TfArg<String>? service;

  final TfArg<String>? serviceId;

  final TfArg<String>? storeId;

  final TfArg<String>? stream;

  final Sensitive<String>? text;

  final TfArg<String>? tunnelId;

  final WorkersScriptType type;

  final List<WorkersScriptUsages>? usages;

  final TfArg<String>? versionId;

  final RefTo<CloudflareWorkflow>? workflowName;

  final WorkersScriptOutbound? outbound;

  final WorkersScriptRetry? retry;

  final WorkersScriptSimple? simple;

  @internal
  Map<String, Object?> encode() => {
    'algorithm': ?algorithm?.toTfJson(),
    'allowed_destination_addresses': ?allowedDestinationAddresses?.toTfJson(),
    'allowed_sender_addresses': ?allowedSenderAddresses?.toTfJson(),
    'app_id': ?appId?.toTfJson(),
    'bucket_name': ?bucketName?.toTfJson(),
    'certificate_id': ?certificateId?.toTfJson(),
    'class_name': ?className?.toTfJson(),
    'database_id': ?databaseId?.toTfJson(),
    'dataset': ?dataset?.toTfJson(),
    'destination_address': ?destinationAddress?.toTfJson(),
    'dispatch_namespace': ?dispatchNamespace?.toTfJson(),
    'entrypoint': ?entrypoint?.toTfJson(),
    'environment': ?environment?.toTfJson(),
    'format': ?format?.toTfJson(),
    'id': ?id?.toTfJson(),
    'index_name': ?indexName?.toTfJson(),
    'instance_name': ?instanceName?.toTfJson(),
    'json': ?json?.toTfJson(),
    'jurisdiction': ?jurisdiction?.toTfJson(),
    'key_base64': ?keyBase64?.toTfJson(),
    'key_jwk': ?keyJwk?.toTfJson(),
    'name': name.toTfJson(),
    'namespace': ?namespace?.toTfJson(),
    'namespace_id': ?namespaceId?.toTfJson(),
    'network_id': ?networkId?.toTfJson(),
    'old_name': ?oldName?.toTfJson(),
    'part': ?part?.toTfJson(),
    'pipeline': ?pipeline?.toTfJson(),
    'queue_name': ?queueName?.encodeAs('queue_name').toTfJson(),
    'script_name': ?scriptName?.toTfJson(),
    'secret_name': ?secretName?.toTfJson(),
    'service': ?service?.toTfJson(),
    'service_id': ?serviceId?.toTfJson(),
    'store_id': ?storeId?.toTfJson(),
    'stream': ?stream?.toTfJson(),
    'text': ?text?.toTfJson(),
    'tunnel_id': ?tunnelId?.toTfJson(),
    'type': type.toTfJson(),
    'usages': ?usages?.toTfJson(),
    'version_id': ?versionId?.toTfJson(),
    'workflow_name': ?workflowName?.encodeAs('name').toTfJson(),
    'outbound': ?outbound?.encode(),
    'retry': ?retry?.encode(),
    'simple': ?simple?.encode(),
  };
}

/// `format` — derived from the provider schema description.
extension type const WorkersScriptFormat._(TfArg<String> _)
    implements TfArg<String> {
  WorkersScriptFormat.variable(String name) : this._(TfArg.variable(name));
  WorkersScriptFormat.expression(String template)
    : this._(TfArg.expression(template));
  const WorkersScriptFormat.arg(TfArg<String> arg) : this._(arg);

  static const raw = WorkersScriptFormat._(TfArgLiteral('raw'));
  static const pkcs8 = WorkersScriptFormat._(TfArgLiteral('pkcs8'));
  static const spki = WorkersScriptFormat._(TfArgLiteral('spki'));
  static const jwk = WorkersScriptFormat._(TfArgLiteral('jwk'));

  static const List<WorkersScriptFormat> values = [raw, pkcs8, spki, jwk];
}

/// `jurisdiction` — derived from the provider schema description.
extension type const WorkersScriptJurisdiction._(TfArg<String> _)
    implements TfArg<String> {
  WorkersScriptJurisdiction.variable(String name)
    : this._(TfArg.variable(name));
  WorkersScriptJurisdiction.expression(String template)
    : this._(TfArg.expression(template));
  const WorkersScriptJurisdiction.arg(TfArg<String> arg) : this._(arg);

  static const eu = WorkersScriptJurisdiction._(TfArgLiteral('eu'));
  static const fedramp = WorkersScriptJurisdiction._(TfArgLiteral('fedramp'));
  static const fedrampHigh = WorkersScriptJurisdiction._(
    TfArgLiteral('fedramp-high'),
  );
  static const us = WorkersScriptJurisdiction._(TfArgLiteral('us'));

  static const List<WorkersScriptJurisdiction> values = [
    eu,
    fedramp,
    fedrampHigh,
    us,
  ];
}

/// `type` — derived from the provider schema description.
extension type const WorkersScriptType._(TfArg<String> _)
    implements TfArg<String> {
  WorkersScriptType.variable(String name) : this._(TfArg.variable(name));
  WorkersScriptType.expression(String template)
    : this._(TfArg.expression(template));
  const WorkersScriptType.arg(TfArg<String> arg) : this._(arg);

  static const ai = WorkersScriptType._(TfArgLiteral('ai'));
  static const aiSearch = WorkersScriptType._(TfArgLiteral('ai_search'));
  static const aiSearchNamespace = WorkersScriptType._(
    TfArgLiteral('ai_search_namespace'),
  );
  static const messaging = WorkersScriptType._(TfArgLiteral('messaging'));
  static const analyticsEngine = WorkersScriptType._(
    TfArgLiteral('analytics_engine'),
  );
  static const artifacts = WorkersScriptType._(TfArgLiteral('artifacts'));
  static const assets = WorkersScriptType._(TfArgLiteral('assets'));
  static const browser = WorkersScriptType._(TfArgLiteral('browser'));
  static const d1 = WorkersScriptType._(TfArgLiteral('d1'));
  static const dataBlob = WorkersScriptType._(TfArgLiteral('data_blob'));
  static const dispatchNamespace = WorkersScriptType._(
    TfArgLiteral('dispatch_namespace'),
  );
  static const durableObjectNamespace = WorkersScriptType._(
    TfArgLiteral('durable_object_namespace'),
  );
  static const hyperdrive = WorkersScriptType._(TfArgLiteral('hyperdrive'));
  static const inherit = WorkersScriptType._(TfArgLiteral('inherit'));
  static const images = WorkersScriptType._(TfArgLiteral('images'));
  static const json = WorkersScriptType._(TfArgLiteral('json'));
  static const kvNamespace = WorkersScriptType._(TfArgLiteral('kv_namespace'));
  static const media = WorkersScriptType._(TfArgLiteral('media'));
  static const mtlsCertificate = WorkersScriptType._(
    TfArgLiteral('mtls_certificate'),
  );
  static const plainText = WorkersScriptType._(TfArgLiteral('plain_text'));
  static const pipelines = WorkersScriptType._(TfArgLiteral('pipelines'));
  static const k2 = WorkersScriptType._(TfArgLiteral('k2'));
  static const queue = WorkersScriptType._(TfArgLiteral('queue'));
  static const ratelimit = WorkersScriptType._(TfArgLiteral('ratelimit'));
  static const r2Bucket = WorkersScriptType._(TfArgLiteral('r2_bucket'));
  static const secretText = WorkersScriptType._(TfArgLiteral('secret_text'));
  static const sendEmail = WorkersScriptType._(TfArgLiteral('send_email'));
  static const service = WorkersScriptType._(TfArgLiteral('service'));
  static const tailConsumer = WorkersScriptType._(
    TfArgLiteral('tail_consumer'),
  );
  static const textBlob = WorkersScriptType._(TfArgLiteral('text_blob'));
  static const vectorize = WorkersScriptType._(TfArgLiteral('vectorize'));
  static const versionMetadata = WorkersScriptType._(
    TfArgLiteral('version_metadata'),
  );
  static const secretsStoreSecret = WorkersScriptType._(
    TfArgLiteral('secrets_store_secret'),
  );
  static const flagship = WorkersScriptType._(TfArgLiteral('flagship'));
  static const secretKey = WorkersScriptType._(TfArgLiteral('secret_key'));
  static const workflow = WorkersScriptType._(TfArgLiteral('workflow'));
  static const wasmModule = WorkersScriptType._(TfArgLiteral('wasm_module'));
  static const vpcService = WorkersScriptType._(TfArgLiteral('vpc_service'));
  static const vpcNetwork = WorkersScriptType._(TfArgLiteral('vpc_network'));
  static const workerLoader = WorkersScriptType._(
    TfArgLiteral('worker_loader'),
  );

  static const List<WorkersScriptType> values = [
    ai,
    aiSearch,
    aiSearchNamespace,
    messaging,
    analyticsEngine,
    artifacts,
    assets,
    browser,
    d1,
    dataBlob,
    dispatchNamespace,
    durableObjectNamespace,
    hyperdrive,
    inherit,
    images,
    json,
    kvNamespace,
    media,
    mtlsCertificate,
    plainText,
    pipelines,
    k2,
    queue,
    ratelimit,
    r2Bucket,
    secretText,
    sendEmail,
    service,
    tailConsumer,
    textBlob,
    vectorize,
    versionMetadata,
    secretsStoreSecret,
    flagship,
    secretKey,
    workflow,
    wasmModule,
    vpcService,
    vpcNetwork,
    workerLoader,
  ];
}

/// `usages` — derived from the provider schema description.
extension type const WorkersScriptUsages._(TfArg<String> _)
    implements TfArg<String> {
  WorkersScriptUsages.variable(String name) : this._(TfArg.variable(name));
  WorkersScriptUsages.expression(String template)
    : this._(TfArg.expression(template));
  const WorkersScriptUsages.arg(TfArg<String> arg) : this._(arg);
  WorkersScriptUsages.allOf(TfArg<List<String>> whole)
    : this._(TfArgAll(whole));

  static const encrypt = WorkersScriptUsages._(TfArgLiteral('encrypt'));
  static const decrypt = WorkersScriptUsages._(TfArgLiteral('decrypt'));
  static const sign = WorkersScriptUsages._(TfArgLiteral('sign'));
  static const verify = WorkersScriptUsages._(TfArgLiteral('verify'));
  static const deriveKey = WorkersScriptUsages._(TfArgLiteral('deriveKey'));
  static const deriveBits = WorkersScriptUsages._(TfArgLiteral('deriveBits'));
  static const wrapKey = WorkersScriptUsages._(TfArgLiteral('wrapKey'));
  static const unwrapKey = WorkersScriptUsages._(TfArgLiteral('unwrapKey'));

  static const List<WorkersScriptUsages> values = [
    encrypt,
    decrypt,
    sign,
    verify,
    deriveKey,
    deriveBits,
    wrapKey,
    unwrapKey,
  ];
}

/// Typed helper for the `bindings.outbound` block of
/// `cloudflare_workers_script` (derived from provider schema).
@immutable
final class WorkersScriptOutbound {
  const WorkersScriptOutbound({this.params, this.worker});

  final List<WorkersScriptParams>? params;

  final WorkersScriptWorker? worker;

  @internal
  Map<String, Object?> encode() => {
    if (params != null) 'params': [for (final e in params!) e.encode()],
    'worker': ?worker?.encode(),
  };
}

/// Typed helper for the `bindings.outbound.params` block of
/// `cloudflare_workers_script` (derived from provider schema).
@immutable
final class WorkersScriptParams {
  const WorkersScriptParams({required this.name});

  final TfArg<String> name;

  @internal
  Map<String, Object?> encode() => {'name': name.toTfJson()};
}

/// Typed helper for the `bindings.outbound.worker` block of
/// `cloudflare_workers_script` (derived from provider schema).
@immutable
final class WorkersScriptWorker {
  const WorkersScriptWorker({this.entrypoint, this.environment, this.service});

  final TfArg<String>? entrypoint;

  final TfArg<String>? environment;

  final TfArg<String>? service;

  @internal
  Map<String, Object?> encode() => {
    'entrypoint': ?entrypoint?.toTfJson(),
    'environment': ?environment?.toTfJson(),
    'service': ?service?.toTfJson(),
  };
}

/// Typed helper for the `bindings.retry` block of
/// `cloudflare_workers_script` (derived from provider schema).
@immutable
final class WorkersScriptRetry {
  const WorkersScriptRetry({this.maxAttempts, this.timeoutMs});

  final TfArg<num>? maxAttempts;

  final TfArg<num>? timeoutMs;

  @internal
  Map<String, Object?> encode() => {
    'max_attempts': ?maxAttempts?.toTfJson(),
    'timeout_ms': ?timeoutMs?.toTfJson(),
  };
}

/// Typed helper for the `bindings.simple` block of
/// `cloudflare_workers_script` (derived from provider schema).
@immutable
final class WorkersScriptSimple {
  const WorkersScriptSimple({
    required this.limit,
    this.mitigationTimeout,
    required this.period,
  });

  final TfArg<num> limit;

  final TfArg<num>? mitigationTimeout;

  final TfArg<num> period;

  @internal
  Map<String, Object?> encode() => {
    'limit': limit.toTfJson(),
    'mitigation_timeout': ?mitigationTimeout?.toTfJson(),
    'period': period.toTfJson(),
  };
}

/// Typed helper for the `cache_options` block of
/// `cloudflare_workers_script` (derived from provider schema).
@immutable
final class WorkersScriptCacheOptions {
  const WorkersScriptCacheOptions({this.crossVersionCache, this.enabled});

  final TfArg<bool>? crossVersionCache;

  final TfArg<bool>? enabled;

  @internal
  Map<String, Object?> encode() => {
    'cross_version_cache': ?crossVersionCache?.toTfJson(),
    'enabled': ?enabled?.toTfJson(),
  };
}

/// Typed helper for the `code_update_strategy` block of
/// `cloudflare_workers_script` (derived from provider schema).
@immutable
final class WorkersScriptCodeUpdateStrategy {
  const WorkersScriptCodeUpdateStrategy({this.maxDelay, required this.mode});

  final TfArg<num>? maxDelay;

  final WorkersScriptCodeUpdateStrategyMode mode;

  @internal
  Map<String, Object?> encode() => {
    'max_delay': ?maxDelay?.toTfJson(),
    'mode': mode.toTfJson(),
  };
}

/// `mode` — derived from the provider schema description.
extension type const WorkersScriptCodeUpdateStrategyMode._(TfArg<String> _)
    implements TfArg<String> {
  WorkersScriptCodeUpdateStrategyMode.variable(String name)
    : this._(TfArg.variable(name));
  WorkersScriptCodeUpdateStrategyMode.expression(String template)
    : this._(TfArg.expression(template));
  const WorkersScriptCodeUpdateStrategyMode.arg(TfArg<String> arg)
    : this._(arg);

  static const immediate = WorkersScriptCodeUpdateStrategyMode._(
    TfArgLiteral('immediate'),
  );
  static const deferred = WorkersScriptCodeUpdateStrategyMode._(
    TfArgLiteral('deferred'),
  );

  static const List<WorkersScriptCodeUpdateStrategyMode> values = [
    immediate,
    deferred,
  ];
}

/// Typed helper for the `exports` block of
/// `cloudflare_workers_script` (derived from provider schema).
@immutable
final class WorkersScriptExports {
  const WorkersScriptExports({required this.type, this.cache});

  final TfArg<String> type;

  final WorkersScriptCache? cache;

  @internal
  Map<String, Object?> encode() => {
    'type': type.toTfJson(),
    'cache': ?cache?.encode(),
  };
}

/// Typed helper for the `exports.cache` block of
/// `cloudflare_workers_script` (derived from provider schema).
@immutable
final class WorkersScriptCache {
  const WorkersScriptCache({required this.enabled});

  final TfArg<bool> enabled;

  @internal
  Map<String, Object?> encode() => {'enabled': enabled.toTfJson()};
}

/// Typed helper for the `files` block of
/// `cloudflare_workers_script` (derived from provider schema).
@immutable
final class WorkersScriptFiles {
  const WorkersScriptFiles({required this.content, required this.contentType});

  final WorkersScriptFilesContent content;

  final TfArg<String> contentType;

  @internal
  Map<String, Object?> encode() => {
    ...content.encode(),
    'content_type': contentType.toTfJson(),
  };
}

/// Exactly one of `content_base64`, `content_file` on the `files` block of `cloudflare_workers_script`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.contentBase64(...)`.
sealed class WorkersScriptFilesContent {
  const WorkersScriptFilesContent();

  /// Sets `content_base64`.
  const factory WorkersScriptFilesContent.contentBase64(
    TfArg<String> contentBase64,
  ) = WorkersScriptFilesContentBase64;

  /// Sets `content_file`.
  const factory WorkersScriptFilesContent.contentFile(
    TfArg<String> contentFile,
  ) = WorkersScriptFilesContentFile;

  /// The Terraform argument this choice sets.
  @internal
  String get blockKey;

  @internal
  Map<String, Object?> encode();
}

/// The [WorkersScriptFilesContent.contentBase64] choice: sets `content_base64`.
final class WorkersScriptFilesContentBase64 extends WorkersScriptFilesContent {
  const WorkersScriptFilesContentBase64(this.contentBase64);

  final TfArg<String> contentBase64;

  @internal
  @override
  String get blockKey => 'content_base64';

  @internal
  @override
  Map<String, Object?> encode() => {'content_base64': contentBase64.toTfJson()};
}

/// The [WorkersScriptFilesContent.contentFile] choice: sets `content_file`.
final class WorkersScriptFilesContentFile extends WorkersScriptFilesContent {
  const WorkersScriptFilesContentFile(this.contentFile);

  final TfArg<String> contentFile;

  @internal
  @override
  String get blockKey => 'content_file';

  @internal
  @override
  Map<String, Object?> encode() => {'content_file': contentFile.toTfJson()};
}

/// Typed helper for the `limits` block of
/// `cloudflare_workers_script` (derived from provider schema).
@immutable
final class WorkersScriptLimits {
  const WorkersScriptLimits({this.cpuMs, this.subrequests});

  final TfArg<num>? cpuMs;

  final TfArg<num>? subrequests;

  @internal
  Map<String, Object?> encode() => {
    'cpu_ms': ?cpuMs?.toTfJson(),
    'subrequests': ?subrequests?.toTfJson(),
  };
}

/// Typed helper for the `migrations` block of
/// `cloudflare_workers_script` (derived from provider schema).
@immutable
final class WorkersScriptMigrations {
  const WorkersScriptMigrations({
    this.deletedClasses,
    this.newClasses,
    this.newSqliteClasses,
    this.newTag,
    this.oldTag,
    this.renamedClasses,
    this.steps,
    this.transferredClasses,
  });

  final TfArg<List<String>>? deletedClasses;

  final TfArg<List<String>>? newClasses;

  final TfArg<List<String>>? newSqliteClasses;

  final TfArg<String>? newTag;

  final TfArg<String>? oldTag;

  final List<WorkersScriptRenamedClasses>? renamedClasses;

  final List<WorkersScriptSteps>? steps;

  final List<WorkersScriptTransferredClasses>? transferredClasses;

  @internal
  Map<String, Object?> encode() => {
    'deleted_classes': ?deletedClasses?.toTfJson(),
    'new_classes': ?newClasses?.toTfJson(),
    'new_sqlite_classes': ?newSqliteClasses?.toTfJson(),
    'new_tag': ?newTag?.toTfJson(),
    'old_tag': ?oldTag?.toTfJson(),
    if (renamedClasses != null)
      'renamed_classes': [for (final e in renamedClasses!) e.encode()],
    if (steps != null) 'steps': [for (final e in steps!) e.encode()],
    if (transferredClasses != null)
      'transferred_classes': [for (final e in transferredClasses!) e.encode()],
  };
}

/// Typed helper for the `migrations.renamed_classes` block of
/// `cloudflare_workers_script` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class WorkersScriptRenamedClasses {
  const WorkersScriptRenamedClasses({this.from, this.to});

  final TfArg<String>? from;

  final TfArg<String>? to;

  @internal
  Map<String, Object?> encode() => {
    'from': ?from?.toTfJson(),
    'to': ?to?.toTfJson(),
  };
}

/// Typed helper for the `migrations.steps` block of
/// `cloudflare_workers_script` (derived from provider schema).
@immutable
final class WorkersScriptSteps {
  const WorkersScriptSteps({
    this.deletedClasses,
    this.newClasses,
    this.newSqliteClasses,
    this.renamedClasses,
    this.transferredClasses,
  });

  final TfArg<List<String>>? deletedClasses;

  final TfArg<List<String>>? newClasses;

  final TfArg<List<String>>? newSqliteClasses;

  final List<WorkersScriptRenamedClasses>? renamedClasses;

  final List<WorkersScriptTransferredClasses>? transferredClasses;

  @internal
  Map<String, Object?> encode() => {
    'deleted_classes': ?deletedClasses?.toTfJson(),
    'new_classes': ?newClasses?.toTfJson(),
    'new_sqlite_classes': ?newSqliteClasses?.toTfJson(),
    if (renamedClasses != null)
      'renamed_classes': [for (final e in renamedClasses!) e.encode()],
    if (transferredClasses != null)
      'transferred_classes': [for (final e in transferredClasses!) e.encode()],
  };
}

/// Typed helper for the `migrations.transferred_classes` block of
/// `cloudflare_workers_script` (derived from provider schema).
/// Shared by every block of this shape in the resource.
@immutable
final class WorkersScriptTransferredClasses {
  const WorkersScriptTransferredClasses({this.from, this.fromScript, this.to});

  final TfArg<String>? from;

  final TfArg<String>? fromScript;

  final TfArg<String>? to;

  @internal
  Map<String, Object?> encode() => {
    'from': ?from?.toTfJson(),
    'from_script': ?fromScript?.toTfJson(),
    'to': ?to?.toTfJson(),
  };
}

/// Typed helper for the `observability` block of
/// `cloudflare_workers_script` (derived from provider schema).
@immutable
final class WorkersScriptObservability {
  const WorkersScriptObservability({
    required this.enabled,
    this.headSamplingRate,
    this.redactQueryString,
    this.agents,
    this.issues,
    this.logs,
    this.traces,
  });

  final TfArg<bool> enabled;

  final TfArg<num>? headSamplingRate;

  final TfArg<bool>? redactQueryString;

  final WorkersScriptAgents? agents;

  final WorkersScriptIssues? issues;

  final WorkersScriptLogs? logs;

  final WorkersScriptTraces? traces;

  @internal
  Map<String, Object?> encode() => {
    'enabled': enabled.toTfJson(),
    'head_sampling_rate': ?headSamplingRate?.toTfJson(),
    'redact_query_string': ?redactQueryString?.toTfJson(),
    'agents': ?agents?.encode(),
    'issues': ?issues?.encode(),
    'logs': ?logs?.encode(),
    'traces': ?traces?.encode(),
  };
}

/// Typed helper for the `observability.agents` block of
/// `cloudflare_workers_script` (derived from provider schema).
@immutable
final class WorkersScriptAgents {
  const WorkersScriptAgents({
    this.enabled,
    this.headSamplingRate,
    this.persist,
  });

  final TfArg<bool>? enabled;

  final TfArg<num>? headSamplingRate;

  final TfArg<bool>? persist;

  @internal
  Map<String, Object?> encode() => {
    'enabled': ?enabled?.toTfJson(),
    'head_sampling_rate': ?headSamplingRate?.toTfJson(),
    'persist': ?persist?.toTfJson(),
  };
}

/// Typed helper for the `observability.issues` block of
/// `cloudflare_workers_script` (derived from provider schema).
@immutable
final class WorkersScriptIssues {
  const WorkersScriptIssues({this.enabled});

  final TfArg<bool>? enabled;

  @internal
  Map<String, Object?> encode() => {'enabled': ?enabled?.toTfJson()};
}

/// Typed helper for the `observability.logs` block of
/// `cloudflare_workers_script` (derived from provider schema).
@immutable
final class WorkersScriptLogs {
  const WorkersScriptLogs({
    this.destinations,
    required this.enabled,
    this.headSamplingRate,
    required this.invocationLogs,
    this.persist,
  });

  final TfArg<List<String>>? destinations;

  final TfArg<bool> enabled;

  final TfArg<num>? headSamplingRate;

  final TfArg<bool> invocationLogs;

  final TfArg<bool>? persist;

  @internal
  Map<String, Object?> encode() => {
    'destinations': ?destinations?.toTfJson(),
    'enabled': enabled.toTfJson(),
    'head_sampling_rate': ?headSamplingRate?.toTfJson(),
    'invocation_logs': invocationLogs.toTfJson(),
    'persist': ?persist?.toTfJson(),
  };
}

/// Typed helper for the `observability.traces` block of
/// `cloudflare_workers_script` (derived from provider schema).
@immutable
final class WorkersScriptTraces {
  const WorkersScriptTraces({
    this.destinations,
    this.enabled,
    this.headSamplingRate,
    this.persist,
    this.propagationPolicy,
  });

  final TfArg<List<String>>? destinations;

  final TfArg<bool>? enabled;

  final TfArg<num>? headSamplingRate;

  final TfArg<bool>? persist;

  final WorkersScriptPropagationPolicy? propagationPolicy;

  @internal
  Map<String, Object?> encode() => {
    'destinations': ?destinations?.toTfJson(),
    'enabled': ?enabled?.toTfJson(),
    'head_sampling_rate': ?headSamplingRate?.toTfJson(),
    'persist': ?persist?.toTfJson(),
    'propagation_policy': ?propagationPolicy?.toTfJson(),
  };
}

/// `propagation_policy` — derived from the provider schema description.
extension type const WorkersScriptPropagationPolicy._(TfArg<String> _)
    implements TfArg<String> {
  WorkersScriptPropagationPolicy.variable(String name)
    : this._(TfArg.variable(name));
  WorkersScriptPropagationPolicy.expression(String template)
    : this._(TfArg.expression(template));
  const WorkersScriptPropagationPolicy.arg(TfArg<String> arg) : this._(arg);

  static const authenticated = WorkersScriptPropagationPolicy._(
    TfArgLiteral('authenticated'),
  );
  static const accept = WorkersScriptPropagationPolicy._(
    TfArgLiteral('accept'),
  );

  static const List<WorkersScriptPropagationPolicy> values = [
    authenticated,
    accept,
  ];
}

/// Typed helper for the `package_dependencies` block of
/// `cloudflare_workers_script` (derived from provider schema).
@immutable
final class WorkersScriptPackageDependencies {
  const WorkersScriptPackageDependencies({
    required this.installedVersion,
    required this.name,
    required this.packageJsonVersion,
  });

  final TfArg<String> installedVersion;

  final TfArg<String> name;

  final TfArg<String> packageJsonVersion;

  @internal
  Map<String, Object?> encode() => {
    'installed_version': installedVersion.toTfJson(),
    'name': name.toTfJson(),
    'package_json_version': packageJsonVersion.toTfJson(),
  };
}

/// Typed helper for the `placement` block of
/// `cloudflare_workers_script` (derived from provider schema).
@immutable
final class WorkersScriptPlacement {
  const WorkersScriptPlacement({
    this.host,
    this.hostname,
    this.mode,
    this.region,
    this.target,
  });

  final TfArg<String>? host;

  final TfArg<String>? hostname;

  final WorkersScriptPlacementMode? mode;

  final TfArg<String>? region;

  final List<WorkersScriptTarget>? target;

  @internal
  Map<String, Object?> encode() => {
    'host': ?host?.toTfJson(),
    'hostname': ?hostname?.toTfJson(),
    'mode': ?mode?.toTfJson(),
    'region': ?region?.toTfJson(),
    if (target != null) 'target': [for (final e in target!) e.encode()],
  };
}

/// `mode` — derived from the provider schema description.
extension type const WorkersScriptPlacementMode._(TfArg<String> _)
    implements TfArg<String> {
  WorkersScriptPlacementMode.variable(String name)
    : this._(TfArg.variable(name));
  WorkersScriptPlacementMode.expression(String template)
    : this._(TfArg.expression(template));
  const WorkersScriptPlacementMode.arg(TfArg<String> arg) : this._(arg);

  static const smart = WorkersScriptPlacementMode._(TfArgLiteral('smart'));
  static const targeted = WorkersScriptPlacementMode._(
    TfArgLiteral('targeted'),
  );

  static const List<WorkersScriptPlacementMode> values = [smart, targeted];
}

/// Typed helper for the `placement.target` block of
/// `cloudflare_workers_script` (derived from provider schema).
@immutable
final class WorkersScriptTarget {
  const WorkersScriptTarget({this.host, this.hostname, this.region});

  final TfArg<String>? host;

  final TfArg<String>? hostname;

  final TfArg<String>? region;

  @internal
  Map<String, Object?> encode() => {
    'host': ?host?.toTfJson(),
    'hostname': ?hostname?.toTfJson(),
    'region': ?region?.toTfJson(),
  };
}

/// Typed helper for the `tail_consumers` block of
/// `cloudflare_workers_script` (derived from provider schema).
@immutable
final class WorkersScriptTailConsumers {
  const WorkersScriptTailConsumers({
    this.environment,
    this.namespace,
    required this.service,
  });

  final TfArg<String>? environment;

  final TfArg<String>? namespace;

  final TfArg<String> service;

  @internal
  Map<String, Object?> encode() => {
    'environment': ?environment?.toTfJson(),
    'namespace': ?namespace?.toTfJson(),
    'service': service.toTfJson(),
  };
}

/// Factory wrapper for `cloudflare_workers_script`.
///
/// Accepted Permissions
///
/// - `Workers Scripts Read` - `Workers Scripts Write` - `Individual Workers
/// Admin` - `Individual Workers Content Read-Only` - `Individual Workers
/// Editor` - `Workers Admin` - `Workers Content Read-Only` - `Workers Editor` -
/// `Workers Tail Read`
final class CloudflareWorkersScript extends Resource {
  CloudflareWorkersScript(
    super.localName, {
    required RefTo<CloudflareAccount> accountId,
    WorkersScriptBindingsInherit? bindingsInherit,
    TfArg<String>? bodyPart,
    TfArg<String>? compatibilityDate,
    TfArg<List<String>>? compatibilityFlags,
    WorkersScriptContent? content,
    TfArg<String>? contentSha256,
    WorkersScriptContentType? contentType,
    TfArg<bool>? force,
    TfArg<bool>? keepAssets,
    TfArg<List<String>>? keepBindings,
    TfArg<bool>? logpush,
    TfArg<String>? mainModule,
    required TfArg<String> scriptName,
    WorkersScriptUsageModel? usageModel,
    WorkersScriptAnnotations? annotations,
    WorkersScriptAssets? assets,
    List<WorkersScriptBindings>? bindings,
    WorkersScriptCacheOptions? cacheOptions,
    WorkersScriptCodeUpdateStrategy? codeUpdateStrategy,
    Map<String, WorkersScriptExports>? exports,
    Map<String, WorkersScriptFiles>? files,
    WorkersScriptLimits? limits,
    WorkersScriptMigrations? migrations,
    WorkersScriptObservability? observability,
    List<WorkersScriptPackageDependencies>? packageDependencies,
    WorkersScriptPlacement? placement,
    List<WorkersScriptTailConsumers>? tailConsumers,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'account_id': accountId.encodeAs('id'),
           'bindings_inherit': ?bindingsInherit,
           'body_part': ?bodyPart,
           'compatibility_date': ?compatibilityDate,
           'compatibility_flags': ?compatibilityFlags,
           ...?content?.argMap,
           'content_sha256': ?contentSha256,
           'content_type': ?contentType,
           'force': ?force,
           'keep_assets': ?keepAssets,
           'keep_bindings': ?keepBindings,
           'logpush': ?logpush,
           'main_module': ?mainModule,
           'script_name': scriptName,
           'usage_model': ?usageModel,
           if (annotations != null)
             'annotations': TfArg.literal(annotations.encode()),
           if (assets != null) 'assets': TfArg.literal(assets.encode()),
           if (bindings != null)
             'bindings': TfArg.literal([for (final e in bindings) e.encode()]),
           if (cacheOptions != null)
             'cache_options': TfArg.literal(cacheOptions.encode()),
           if (codeUpdateStrategy != null)
             'code_update_strategy': TfArg.literal(codeUpdateStrategy.encode()),
           if (exports != null)
             'exports': TfArg.literal({
               for (final e in exports.entries) e.key: e.value.encode(),
             }),
           if (files != null)
             'files': TfArg.literal({
               for (final e in files.entries) e.key: e.value.encode(),
             }),
           if (limits != null) 'limits': TfArg.literal(limits.encode()),
           if (migrations != null)
             'migrations': TfArg.literal(migrations.encode()),
           if (observability != null)
             'observability': TfArg.literal(observability.encode()),
           if (packageDependencies != null)
             'package_dependencies': TfArg.literal([
               for (final e in packageDependencies) e.encode(),
             ]),
           if (placement != null)
             'placement': TfArg.literal(placement.encode()),
           if (tailConsumers != null)
             'tail_consumers': TfArg.literal([
               for (final e in tailConsumers) e.encode(),
             ]),
         },
       );

  static const String tfType = 'cloudflare_workers_script';

  @override
  Set<String> get sensitiveFields => _cloudflareWorkersScriptSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<CloudflareWorkersScript>`.
  RefTo<CloudflareWorkersScript> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `created_on` attribute.
  TfRef<String> get createdOn => TfRef.attribute<String>(this, 'created_on');

  /// Reference to `etag` attribute.
  TfRef<String> get etag => TfRef.attribute<String>(this, 'etag');

  /// Reference to `handlers` attribute.
  TfRef<List<String>> get handlers =>
      TfRef.attribute<List<String>>(this, 'handlers');

  /// Reference to `has_assets` attribute.
  TfRef<bool> get hasAssets => TfRef.attribute<bool>(this, 'has_assets');

  /// Reference to `has_modules` attribute.
  TfRef<bool> get hasModules => TfRef.attribute<bool>(this, 'has_modules');

  /// Reference to `last_deployed_from` attribute.
  TfRef<String> get lastDeployedFrom =>
      TfRef.attribute<String>(this, 'last_deployed_from');

  /// Reference to `migration_tag` attribute.
  TfRef<String> get migrationTag =>
      TfRef.attribute<String>(this, 'migration_tag');

  /// Reference to `modified_on` attribute.
  TfRef<String> get modifiedOn => TfRef.attribute<String>(this, 'modified_on');

  /// Reference to `placement_mode` attribute.
  TfRef<String> get placementMode =>
      TfRef.attribute<String>(this, 'placement_mode');

  /// Reference to `placement_status` attribute.
  TfRef<String> get placementStatus =>
      TfRef.attribute<String>(this, 'placement_status');

  /// Reference to `startup_time_ms` attribute.
  TfRef<num> get startupTimeMs => TfRef.attribute<num>(this, 'startup_time_ms');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `bindings_inherit` attribute.
  TfRef<String> get bindingsInherit =>
      TfRef.attribute<String>(this, 'bindings_inherit');

  /// Reference to `body_part` attribute.
  TfRef<String> get bodyPart => TfRef.attribute<String>(this, 'body_part');

  /// Reference to `compatibility_date` attribute.
  TfRef<String> get compatibilityDate =>
      TfRef.attribute<String>(this, 'compatibility_date');

  /// Reference to `compatibility_flags` attribute.
  TfRef<List<String>> get compatibilityFlags =>
      TfRef.attribute<List<String>>(this, 'compatibility_flags');

  /// Reference to `content` attribute.
  TfRef<String> get content => TfRef.attribute<String>(this, 'content');

  /// Reference to `content_file` attribute.
  TfRef<String> get contentFile =>
      TfRef.attribute<String>(this, 'content_file');

  /// Reference to `content_sha256` attribute.
  TfRef<String> get contentSha256 =>
      TfRef.attribute<String>(this, 'content_sha256');

  /// Reference to `content_type` attribute.
  TfRef<String> get contentType =>
      TfRef.attribute<String>(this, 'content_type');

  /// Reference to `force` attribute.
  TfRef<bool> get force => TfRef.attribute<bool>(this, 'force');

  /// Reference to `keep_assets` attribute.
  TfRef<bool> get keepAssets => TfRef.attribute<bool>(this, 'keep_assets');

  /// Reference to `keep_bindings` attribute.
  TfRef<List<String>> get keepBindings =>
      TfRef.attribute<List<String>>(this, 'keep_bindings');

  /// Reference to `logpush` attribute.
  TfRef<bool> get logpush => TfRef.attribute<bool>(this, 'logpush');

  /// Reference to `main_module` attribute.
  TfRef<String> get mainModule => TfRef.attribute<String>(this, 'main_module');

  /// Reference to `script_name` attribute.
  TfRef<String> get scriptName => TfRef.attribute<String>(this, 'script_name');

  /// Reference to `usage_model` attribute.
  TfRef<String> get usageModel => TfRef.attribute<String>(this, 'usage_model');
}
