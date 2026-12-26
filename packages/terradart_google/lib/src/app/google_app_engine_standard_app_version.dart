// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../compute/google_compute_network.dart' show GoogleComputeNetwork;
import '../compute/google_compute_subnetwork.dart' show GoogleComputeSubnetwork;
import '../iam/google_service_account.dart' show GoogleServiceAccount;
import '../service_networking/google_vpc_access_connector.dart'
    show GoogleVpcAccessConnector;

/// Sensitive field paths for `google_app_engine_standard_app_version`.
const Set<String> _googleAppEngineStandardAppVersionSensitive = <String>{};

/// App Engine Standard App Version App Engine Bundled enum for `app_engine_bundled_services`.
extension type const AppEngineStandardAppVersionAppEngineBundledServices._(
  TfArg<String> _
)
    implements TfArg<String> {
  AppEngineStandardAppVersionAppEngineBundledServices.variable(String name)
    : this._(TfArg.variable(name));
  AppEngineStandardAppVersionAppEngineBundledServices.expression(
    String template,
  ) : this._(TfArg.expression(template));
  const AppEngineStandardAppVersionAppEngineBundledServices.arg(
    TfArg<String> arg,
  ) : this._(arg);
  AppEngineStandardAppVersionAppEngineBundledServices.allOf(
    TfArg<List<String>> whole,
  ) : this._(TfArgAll(whole));

  static const bundledServiceTypeAppIdentityService =
      AppEngineStandardAppVersionAppEngineBundledServices._(
        TfArgLiteral('BUNDLED_SERVICE_TYPE_APP_IDENTITY_SERVICE'),
      );
  static const bundledServiceTypeBlobstore =
      AppEngineStandardAppVersionAppEngineBundledServices._(
        TfArgLiteral('BUNDLED_SERVICE_TYPE_BLOBSTORE'),
      );
  static const bundledServiceTypeCapabilityService =
      AppEngineStandardAppVersionAppEngineBundledServices._(
        TfArgLiteral('BUNDLED_SERVICE_TYPE_CAPABILITY_SERVICE'),
      );
  static const bundledServiceTypeDatastoreV3 =
      AppEngineStandardAppVersionAppEngineBundledServices._(
        TfArgLiteral('BUNDLED_SERVICE_TYPE_DATASTORE_V3'),
      );
  static const bundledServiceTypeImages =
      AppEngineStandardAppVersionAppEngineBundledServices._(
        TfArgLiteral('BUNDLED_SERVICE_TYPE_IMAGES'),
      );
  static const bundledServiceTypeMail =
      AppEngineStandardAppVersionAppEngineBundledServices._(
        TfArgLiteral('BUNDLED_SERVICE_TYPE_MAIL'),
      );
  static const bundledServiceTypeMemcache =
      AppEngineStandardAppVersionAppEngineBundledServices._(
        TfArgLiteral('BUNDLED_SERVICE_TYPE_MEMCACHE'),
      );
  static const bundledServiceTypeModules =
      AppEngineStandardAppVersionAppEngineBundledServices._(
        TfArgLiteral('BUNDLED_SERVICE_TYPE_MODULES'),
      );
  static const bundledServiceTypeSearch =
      AppEngineStandardAppVersionAppEngineBundledServices._(
        TfArgLiteral('BUNDLED_SERVICE_TYPE_SEARCH'),
      );
  static const bundledServiceTypeTaskqueues =
      AppEngineStandardAppVersionAppEngineBundledServices._(
        TfArgLiteral('BUNDLED_SERVICE_TYPE_TASKQUEUES'),
      );
  static const bundledServiceTypeUrlfetch =
      AppEngineStandardAppVersionAppEngineBundledServices._(
        TfArgLiteral('BUNDLED_SERVICE_TYPE_URLFETCH'),
      );
  static const bundledServiceTypeUsers =
      AppEngineStandardAppVersionAppEngineBundledServices._(
        TfArgLiteral('BUNDLED_SERVICE_TYPE_USERS'),
      );

  static const List<AppEngineStandardAppVersionAppEngineBundledServices>
  values = [
    bundledServiceTypeAppIdentityService,
    bundledServiceTypeBlobstore,
    bundledServiceTypeCapabilityService,
    bundledServiceTypeDatastoreV3,
    bundledServiceTypeImages,
    bundledServiceTypeMail,
    bundledServiceTypeMemcache,
    bundledServiceTypeModules,
    bundledServiceTypeSearch,
    bundledServiceTypeTaskqueues,
    bundledServiceTypeUrlfetch,
    bundledServiceTypeUsers,
  ];
}

/// App Engine Standard App Version Inbound enum for `inbound_services`.
extension type const AppEngineStandardAppVersionInboundServices._(
  TfArg<String> _
)
    implements TfArg<String> {
  AppEngineStandardAppVersionInboundServices.variable(String name)
    : this._(TfArg.variable(name));
  AppEngineStandardAppVersionInboundServices.expression(String template)
    : this._(TfArg.expression(template));
  const AppEngineStandardAppVersionInboundServices.arg(TfArg<String> arg)
    : this._(arg);
  AppEngineStandardAppVersionInboundServices.allOf(TfArg<List<String>> whole)
    : this._(TfArgAll(whole));

  static const inboundServiceMail =
      AppEngineStandardAppVersionInboundServices._(
        TfArgLiteral('INBOUND_SERVICE_MAIL'),
      );
  static const inboundServiceMailBounce =
      AppEngineStandardAppVersionInboundServices._(
        TfArgLiteral('INBOUND_SERVICE_MAIL_BOUNCE'),
      );
  static const inboundServiceXmppError =
      AppEngineStandardAppVersionInboundServices._(
        TfArgLiteral('INBOUND_SERVICE_XMPP_ERROR'),
      );
  static const inboundServiceXmppMessage =
      AppEngineStandardAppVersionInboundServices._(
        TfArgLiteral('INBOUND_SERVICE_XMPP_MESSAGE'),
      );
  static const inboundServiceXmppSubscribe =
      AppEngineStandardAppVersionInboundServices._(
        TfArgLiteral('INBOUND_SERVICE_XMPP_SUBSCRIBE'),
      );
  static const inboundServiceXmppPresence =
      AppEngineStandardAppVersionInboundServices._(
        TfArgLiteral('INBOUND_SERVICE_XMPP_PRESENCE'),
      );
  static const inboundServiceChannelPresence =
      AppEngineStandardAppVersionInboundServices._(
        TfArgLiteral('INBOUND_SERVICE_CHANNEL_PRESENCE'),
      );
  static const inboundServiceWarmup =
      AppEngineStandardAppVersionInboundServices._(
        TfArgLiteral('INBOUND_SERVICE_WARMUP'),
      );

  static const List<AppEngineStandardAppVersionInboundServices> values = [
    inboundServiceMail,
    inboundServiceMailBounce,
    inboundServiceXmppError,
    inboundServiceXmppMessage,
    inboundServiceXmppSubscribe,
    inboundServiceXmppPresence,
    inboundServiceChannelPresence,
    inboundServiceWarmup,
  ];
}

/// App Engine Standard App Version Instance enum for `instance_class`.
extension type const AppEngineStandardAppVersionInstanceClass._(TfArg<String> _)
    implements TfArg<String> {
  AppEngineStandardAppVersionInstanceClass.variable(String name)
    : this._(TfArg.variable(name));
  AppEngineStandardAppVersionInstanceClass.expression(String template)
    : this._(TfArg.expression(template));
  const AppEngineStandardAppVersionInstanceClass.arg(TfArg<String> arg)
    : this._(arg);

  static const f1 = AppEngineStandardAppVersionInstanceClass._(
    TfArgLiteral('F1'),
  );
  static const f2 = AppEngineStandardAppVersionInstanceClass._(
    TfArgLiteral('F2'),
  );
  static const f4 = AppEngineStandardAppVersionInstanceClass._(
    TfArgLiteral('F4'),
  );
  static const f41g = AppEngineStandardAppVersionInstanceClass._(
    TfArgLiteral('F4_1G'),
  );
  static const b1 = AppEngineStandardAppVersionInstanceClass._(
    TfArgLiteral('B1'),
  );
  static const b2 = AppEngineStandardAppVersionInstanceClass._(
    TfArgLiteral('B2'),
  );
  static const b4 = AppEngineStandardAppVersionInstanceClass._(
    TfArgLiteral('B4'),
  );
  static const b8 = AppEngineStandardAppVersionInstanceClass._(
    TfArgLiteral('B8'),
  );
  static const b41g = AppEngineStandardAppVersionInstanceClass._(
    TfArgLiteral('B4_1G'),
  );

  static const List<AppEngineStandardAppVersionInstanceClass> values = [
    f1,
    f2,
    f4,
    f41g,
    b1,
    b2,
    b4,
    b8,
    b41g,
  ];
}

/// At most one of `app_engine_apis`, `app_engine_bundled_services` on `google_app_engine_standard_app_version`: the provider rejects
/// more than one, so each variant sets one of them and a
/// null choice sets none.
///
/// Pick one with a dot shorthand: `.appEngineApis(...)`.
sealed class AppEngineStandardAppVersionLegacyServices {
  const AppEngineStandardAppVersionLegacyServices();

  /// Sets `app_engine_apis`.
  const factory AppEngineStandardAppVersionLegacyServices.appEngineApis(
    TfArg<bool> appEngineApis,
  ) = AppEngineStandardAppVersionLegacyServicesAppEngineApis;

  /// Sets `app_engine_bundled_services`.
  const factory AppEngineStandardAppVersionLegacyServices.appEngineBundledServices(
    List<AppEngineStandardAppVersionAppEngineBundledServices>
    appEngineBundledServices,
  ) = AppEngineStandardAppVersionLegacyServicesAppEngineBundledServices;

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

/// The [AppEngineStandardAppVersionLegacyServices.appEngineApis] choice: sets `app_engine_apis`.
final class AppEngineStandardAppVersionLegacyServicesAppEngineApis
    extends AppEngineStandardAppVersionLegacyServices {
  const AppEngineStandardAppVersionLegacyServicesAppEngineApis(
    this.appEngineApis,
  );

  final TfArg<bool> appEngineApis;

  @internal
  @override
  String get blockKey => 'app_engine_apis';

  @internal
  @override
  Map<String, Object?> encode() => {
    'app_engine_apis': appEngineApis.toTfJson(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'app_engine_apis': appEngineApis};
}

/// The [AppEngineStandardAppVersionLegacyServices.appEngineBundledServices] choice: sets `app_engine_bundled_services`.
final class AppEngineStandardAppVersionLegacyServicesAppEngineBundledServices
    extends AppEngineStandardAppVersionLegacyServices {
  const AppEngineStandardAppVersionLegacyServicesAppEngineBundledServices(
    this.appEngineBundledServices,
  );

  final List<AppEngineStandardAppVersionAppEngineBundledServices>
  appEngineBundledServices;

  @internal
  @override
  String get blockKey => 'app_engine_bundled_services';

  @internal
  @override
  Map<String, Object?> encode() => {
    'app_engine_bundled_services': appEngineBundledServices.toTfJson(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'app_engine_bundled_services': appEngineBundledServices.encode(),
  };
}

/// At most one of `vpc_access_connector`, `vpc_access` on `google_app_engine_standard_app_version`: the provider rejects
/// more than one, so each variant sets one of them and a
/// null choice sets none.
///
/// Pick one with a dot shorthand: `.vpcAccessConnector(...)`.
sealed class AppEngineStandardAppVersionConnectivity {
  const AppEngineStandardAppVersionConnectivity();

  /// Sets `vpc_access_connector`.
  const factory AppEngineStandardAppVersionConnectivity.vpcAccessConnector(
    AppEngineStandardAppVersionVpcAccessConnector vpcAccessConnector,
  ) = AppEngineStandardAppVersionConnectivityVpcAccessConnector;

  /// Sets `vpc_access`.
  const factory AppEngineStandardAppVersionConnectivity.vpcAccess(
    AppEngineStandardAppVersionVpcAccess vpcAccess,
  ) = AppEngineStandardAppVersionConnectivityVpcAccess;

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

/// The [AppEngineStandardAppVersionConnectivity.vpcAccessConnector] choice: sets `vpc_access_connector`.
final class AppEngineStandardAppVersionConnectivityVpcAccessConnector
    extends AppEngineStandardAppVersionConnectivity {
  const AppEngineStandardAppVersionConnectivityVpcAccessConnector(
    this.vpcAccessConnector,
  );

  final AppEngineStandardAppVersionVpcAccessConnector vpcAccessConnector;

  @internal
  @override
  String get blockKey => 'vpc_access_connector';

  @internal
  @override
  Map<String, Object?> encode() => {
    'vpc_access_connector': vpcAccessConnector.encode(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'vpc_access_connector': TfArg.literal(vpcAccessConnector.encode()),
  };
}

/// The [AppEngineStandardAppVersionConnectivity.vpcAccess] choice: sets `vpc_access`.
final class AppEngineStandardAppVersionConnectivityVpcAccess
    extends AppEngineStandardAppVersionConnectivity {
  const AppEngineStandardAppVersionConnectivityVpcAccess(this.vpcAccess);

  final AppEngineStandardAppVersionVpcAccess vpcAccess;

  @internal
  @override
  String get blockKey => 'vpc_access';

  @internal
  @override
  Map<String, Object?> encode() => {'vpc_access': vpcAccess.encode()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'vpc_access': TfArg.literal(vpcAccess.encode()),
  };
}

/// At most one of `automatic_scaling`, `basic_scaling`, `manual_scaling` on `google_app_engine_standard_app_version`: the provider rejects
/// more than one, so each variant sets one of them and a
/// null choice sets none.
///
/// Pick one with a dot shorthand: `.automaticScaling(...)`.
sealed class AppEngineStandardAppVersionScaling {
  const AppEngineStandardAppVersionScaling();

  /// Sets `automatic_scaling`.
  const factory AppEngineStandardAppVersionScaling.automaticScaling(
    AppEngineStandardAppVersionAutomaticScaling automaticScaling,
  ) = AppEngineStandardAppVersionAutomaticScalingChoice;

  /// Sets `basic_scaling`.
  const factory AppEngineStandardAppVersionScaling.basicScaling(
    AppEngineStandardAppVersionBasicScaling basicScaling,
  ) = AppEngineStandardAppVersionBasicScalingChoice;

  /// Sets `manual_scaling`.
  const factory AppEngineStandardAppVersionScaling.manualScaling(
    AppEngineStandardAppVersionManualScaling manualScaling,
  ) = AppEngineStandardAppVersionManualScalingChoice;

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

/// The [AppEngineStandardAppVersionScaling.automaticScaling] choice: sets `automatic_scaling`.
final class AppEngineStandardAppVersionAutomaticScalingChoice
    extends AppEngineStandardAppVersionScaling {
  const AppEngineStandardAppVersionAutomaticScalingChoice(
    this.automaticScaling,
  );

  final AppEngineStandardAppVersionAutomaticScaling automaticScaling;

  @internal
  @override
  String get blockKey => 'automatic_scaling';

  @internal
  @override
  Map<String, Object?> encode() => {
    'automatic_scaling': automaticScaling.encode(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'automatic_scaling': TfArg.literal(automaticScaling.encode()),
  };
}

/// The [AppEngineStandardAppVersionScaling.basicScaling] choice: sets `basic_scaling`.
final class AppEngineStandardAppVersionBasicScalingChoice
    extends AppEngineStandardAppVersionScaling {
  const AppEngineStandardAppVersionBasicScalingChoice(this.basicScaling);

  final AppEngineStandardAppVersionBasicScaling basicScaling;

  @internal
  @override
  String get blockKey => 'basic_scaling';

  @internal
  @override
  Map<String, Object?> encode() => {'basic_scaling': basicScaling.encode()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'basic_scaling': TfArg.literal(basicScaling.encode()),
  };
}

/// The [AppEngineStandardAppVersionScaling.manualScaling] choice: sets `manual_scaling`.
final class AppEngineStandardAppVersionManualScalingChoice
    extends AppEngineStandardAppVersionScaling {
  const AppEngineStandardAppVersionManualScalingChoice(this.manualScaling);

  final AppEngineStandardAppVersionManualScaling manualScaling;

  @internal
  @override
  String get blockKey => 'manual_scaling';

  @internal
  @override
  Map<String, Object?> encode() => {'manual_scaling': manualScaling.encode()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'manual_scaling': TfArg.literal(manualScaling.encode()),
  };
}

/// Typed helper for the `automatic_scaling` block of
/// `google_app_engine_standard_app_version` (derived from provider schema).
@immutable
final class AppEngineStandardAppVersionAutomaticScaling {
  const AppEngineStandardAppVersionAutomaticScaling({
    this.maxConcurrentRequests,
    this.maxIdleInstances,
    this.maxPendingLatency,
    this.minIdleInstances,
    this.minPendingLatency,
    this.standardSchedulerSettings,
  });

  final TfArg<num>? maxConcurrentRequests;

  final TfArg<num>? maxIdleInstances;

  final TfArg<String>? maxPendingLatency;

  final TfArg<num>? minIdleInstances;

  final TfArg<String>? minPendingLatency;

  final AppEngineStandardAppVersionStandardSchedulerSettings?
  standardSchedulerSettings;

  @internal
  Map<String, Object?> encode() => {
    'max_concurrent_requests': ?maxConcurrentRequests?.toTfJson(),
    'max_idle_instances': ?maxIdleInstances?.toTfJson(),
    'max_pending_latency': ?maxPendingLatency?.toTfJson(),
    'min_idle_instances': ?minIdleInstances?.toTfJson(),
    'min_pending_latency': ?minPendingLatency?.toTfJson(),
    'standard_scheduler_settings': ?standardSchedulerSettings?.encode(),
  };
}

/// Typed helper for the `automatic_scaling.standard_scheduler_settings` block of
/// `google_app_engine_standard_app_version` (derived from provider schema).
@immutable
final class AppEngineStandardAppVersionStandardSchedulerSettings {
  const AppEngineStandardAppVersionStandardSchedulerSettings({
    this.maxInstances,
    this.minInstances,
    this.targetCpuUtilization,
    this.targetThroughputUtilization,
  });

  final TfArg<num>? maxInstances;

  final TfArg<num>? minInstances;

  final TfArg<num>? targetCpuUtilization;

  final TfArg<num>? targetThroughputUtilization;

  @internal
  Map<String, Object?> encode() => {
    'max_instances': ?maxInstances?.toTfJson(),
    'min_instances': ?minInstances?.toTfJson(),
    'target_cpu_utilization': ?targetCpuUtilization?.toTfJson(),
    'target_throughput_utilization': ?targetThroughputUtilization?.toTfJson(),
  };
}

/// Typed helper for the `basic_scaling` block of
/// `google_app_engine_standard_app_version` (derived from provider schema).
@immutable
final class AppEngineStandardAppVersionBasicScaling {
  const AppEngineStandardAppVersionBasicScaling({
    this.idleTimeout,
    required this.maxInstances,
  });

  final TfArg<String>? idleTimeout;

  final TfArg<num> maxInstances;

  @internal
  Map<String, Object?> encode() => {
    'idle_timeout': ?idleTimeout?.toTfJson(),
    'max_instances': maxInstances.toTfJson(),
  };
}

/// Typed helper for the `deployment` block of
/// `google_app_engine_standard_app_version` (derived from provider schema).
@immutable
final class AppEngineStandardAppVersionDeployment {
  const AppEngineStandardAppVersionDeployment({this.files, this.zip});

  final List<AppEngineStandardAppVersionFiles>? files;

  final AppEngineStandardAppVersionZip? zip;

  @internal
  Map<String, Object?> encode() => {
    if (files != null) 'files': [for (final e in files!) e.encode()],
    'zip': ?zip?.encode(),
  };
}

/// Typed helper for the `deployment.files` block of
/// `google_app_engine_standard_app_version` (derived from provider schema).
@immutable
final class AppEngineStandardAppVersionFiles {
  const AppEngineStandardAppVersionFiles({
    required this.name,
    this.sha1Sum,
    required this.sourceUrl,
  });

  final TfArg<String> name;

  final TfArg<String>? sha1Sum;

  final TfArg<String> sourceUrl;

  @internal
  Map<String, Object?> encode() => {
    'name': name.toTfJson(),
    'sha1_sum': ?sha1Sum?.toTfJson(),
    'source_url': sourceUrl.toTfJson(),
  };
}

/// Typed helper for the `deployment.zip` block of
/// `google_app_engine_standard_app_version` (derived from provider schema).
@immutable
final class AppEngineStandardAppVersionZip {
  const AppEngineStandardAppVersionZip({
    this.filesCount,
    required this.sourceUrl,
  });

  final TfArg<num>? filesCount;

  final TfArg<String> sourceUrl;

  @internal
  Map<String, Object?> encode() => {
    'files_count': ?filesCount?.toTfJson(),
    'source_url': sourceUrl.toTfJson(),
  };
}

/// Typed helper for the `entrypoint` block of
/// `google_app_engine_standard_app_version` (derived from provider schema).
@immutable
final class AppEngineStandardAppVersionEntrypoint {
  const AppEngineStandardAppVersionEntrypoint({required this.shell});

  final TfArg<String> shell;

  @internal
  Map<String, Object?> encode() => {'shell': shell.toTfJson()};
}

/// Typed helper for the `handlers` block of
/// `google_app_engine_standard_app_version` (derived from provider schema).
@immutable
final class AppEngineStandardAppVersionHandlers {
  const AppEngineStandardAppVersionHandlers({
    this.authFailAction,
    this.login,
    this.redirectHttpResponseCode,
    this.securityLevel,
    this.urlRegex,
    this.script,
    this.staticFiles,
  });

  final AppEngineStandardAppVersionAuthFailAction? authFailAction;

  final AppEngineStandardAppVersionLogin? login;

  final AppEngineStandardAppVersionRedirectHttpResponseCode?
  redirectHttpResponseCode;

  final AppEngineStandardAppVersionSecurityLevel? securityLevel;

  final TfArg<String>? urlRegex;

  final AppEngineStandardAppVersionScript? script;

  final AppEngineStandardAppVersionStaticFiles? staticFiles;

  @internal
  Map<String, Object?> encode() => {
    'auth_fail_action': ?authFailAction?.toTfJson(),
    'login': ?login?.toTfJson(),
    'redirect_http_response_code': ?redirectHttpResponseCode?.toTfJson(),
    'security_level': ?securityLevel?.toTfJson(),
    'url_regex': ?urlRegex?.toTfJson(),
    'script': ?script?.encode(),
    'static_files': ?staticFiles?.encode(),
  };
}

/// `auth_fail_action` — derived from the provider schema description.
extension type const AppEngineStandardAppVersionAuthFailAction._(
  TfArg<String> _
)
    implements TfArg<String> {
  AppEngineStandardAppVersionAuthFailAction.variable(String name)
    : this._(TfArg.variable(name));
  AppEngineStandardAppVersionAuthFailAction.expression(String template)
    : this._(TfArg.expression(template));
  const AppEngineStandardAppVersionAuthFailAction.arg(TfArg<String> arg)
    : this._(arg);

  static const authFailActionRedirect =
      AppEngineStandardAppVersionAuthFailAction._(
        TfArgLiteral('AUTH_FAIL_ACTION_REDIRECT'),
      );
  static const authFailActionUnauthorized =
      AppEngineStandardAppVersionAuthFailAction._(
        TfArgLiteral('AUTH_FAIL_ACTION_UNAUTHORIZED'),
      );

  static const List<AppEngineStandardAppVersionAuthFailAction> values = [
    authFailActionRedirect,
    authFailActionUnauthorized,
  ];
}

/// `login` — derived from the provider schema description.
extension type const AppEngineStandardAppVersionLogin._(TfArg<String> _)
    implements TfArg<String> {
  AppEngineStandardAppVersionLogin.variable(String name)
    : this._(TfArg.variable(name));
  AppEngineStandardAppVersionLogin.expression(String template)
    : this._(TfArg.expression(template));
  const AppEngineStandardAppVersionLogin.arg(TfArg<String> arg) : this._(arg);

  static const loginOptional = AppEngineStandardAppVersionLogin._(
    TfArgLiteral('LOGIN_OPTIONAL'),
  );
  static const loginAdmin = AppEngineStandardAppVersionLogin._(
    TfArgLiteral('LOGIN_ADMIN'),
  );
  static const loginRequired = AppEngineStandardAppVersionLogin._(
    TfArgLiteral('LOGIN_REQUIRED'),
  );

  static const List<AppEngineStandardAppVersionLogin> values = [
    loginOptional,
    loginAdmin,
    loginRequired,
  ];
}

/// `redirect_http_response_code` — derived from the provider schema description.
extension type const AppEngineStandardAppVersionRedirectHttpResponseCode._(
  TfArg<String> _
)
    implements TfArg<String> {
  AppEngineStandardAppVersionRedirectHttpResponseCode.variable(String name)
    : this._(TfArg.variable(name));
  AppEngineStandardAppVersionRedirectHttpResponseCode.expression(
    String template,
  ) : this._(TfArg.expression(template));
  const AppEngineStandardAppVersionRedirectHttpResponseCode.arg(
    TfArg<String> arg,
  ) : this._(arg);

  static const redirectHttpResponseCode301 =
      AppEngineStandardAppVersionRedirectHttpResponseCode._(
        TfArgLiteral('REDIRECT_HTTP_RESPONSE_CODE_301'),
      );
  static const redirectHttpResponseCode302 =
      AppEngineStandardAppVersionRedirectHttpResponseCode._(
        TfArgLiteral('REDIRECT_HTTP_RESPONSE_CODE_302'),
      );
  static const redirectHttpResponseCode303 =
      AppEngineStandardAppVersionRedirectHttpResponseCode._(
        TfArgLiteral('REDIRECT_HTTP_RESPONSE_CODE_303'),
      );
  static const redirectHttpResponseCode307 =
      AppEngineStandardAppVersionRedirectHttpResponseCode._(
        TfArgLiteral('REDIRECT_HTTP_RESPONSE_CODE_307'),
      );

  static const List<AppEngineStandardAppVersionRedirectHttpResponseCode>
  values = [
    redirectHttpResponseCode301,
    redirectHttpResponseCode302,
    redirectHttpResponseCode303,
    redirectHttpResponseCode307,
  ];
}

/// `security_level` — derived from the provider schema description.
extension type const AppEngineStandardAppVersionSecurityLevel._(TfArg<String> _)
    implements TfArg<String> {
  AppEngineStandardAppVersionSecurityLevel.variable(String name)
    : this._(TfArg.variable(name));
  AppEngineStandardAppVersionSecurityLevel.expression(String template)
    : this._(TfArg.expression(template));
  const AppEngineStandardAppVersionSecurityLevel.arg(TfArg<String> arg)
    : this._(arg);

  static const secureDefault = AppEngineStandardAppVersionSecurityLevel._(
    TfArgLiteral('SECURE_DEFAULT'),
  );
  static const secureNever = AppEngineStandardAppVersionSecurityLevel._(
    TfArgLiteral('SECURE_NEVER'),
  );
  static const secureOptional = AppEngineStandardAppVersionSecurityLevel._(
    TfArgLiteral('SECURE_OPTIONAL'),
  );
  static const secureAlways = AppEngineStandardAppVersionSecurityLevel._(
    TfArgLiteral('SECURE_ALWAYS'),
  );

  static const List<AppEngineStandardAppVersionSecurityLevel> values = [
    secureDefault,
    secureNever,
    secureOptional,
    secureAlways,
  ];
}

/// Typed helper for the `handlers.script` block of
/// `google_app_engine_standard_app_version` (derived from provider schema).
@immutable
final class AppEngineStandardAppVersionScript {
  const AppEngineStandardAppVersionScript({required this.scriptPath});

  final TfArg<String> scriptPath;

  @internal
  Map<String, Object?> encode() => {'script_path': scriptPath.toTfJson()};
}

/// Typed helper for the `handlers.static_files` block of
/// `google_app_engine_standard_app_version` (derived from provider schema).
@immutable
final class AppEngineStandardAppVersionStaticFiles {
  const AppEngineStandardAppVersionStaticFiles({
    this.applicationReadable,
    this.expiration,
    this.httpHeaders,
    this.mimeType,
    this.path,
    this.requireMatchingFile,
    this.uploadPathRegex,
  });

  final TfArg<bool>? applicationReadable;

  final TfArg<String>? expiration;

  final TfArg<Map<String, String>>? httpHeaders;

  final TfArg<String>? mimeType;

  final TfArg<String>? path;

  final TfArg<bool>? requireMatchingFile;

  final TfArg<String>? uploadPathRegex;

  @internal
  Map<String, Object?> encode() => {
    'application_readable': ?applicationReadable?.toTfJson(),
    'expiration': ?expiration?.toTfJson(),
    'http_headers': ?httpHeaders?.toTfJson(),
    'mime_type': ?mimeType?.toTfJson(),
    'path': ?path?.toTfJson(),
    'require_matching_file': ?requireMatchingFile?.toTfJson(),
    'upload_path_regex': ?uploadPathRegex?.toTfJson(),
  };
}

/// Typed helper for the `libraries` block of
/// `google_app_engine_standard_app_version` (derived from provider schema).
@immutable
final class AppEngineStandardAppVersionLibraries {
  const AppEngineStandardAppVersionLibraries({this.name, this.version});

  final TfArg<String>? name;

  final TfArg<String>? version;

  @internal
  Map<String, Object?> encode() => {
    'name': ?name?.toTfJson(),
    'version': ?version?.toTfJson(),
  };
}

/// Typed helper for the `manual_scaling` block of
/// `google_app_engine_standard_app_version` (derived from provider schema).
@immutable
final class AppEngineStandardAppVersionManualScaling {
  const AppEngineStandardAppVersionManualScaling({required this.instances});

  final TfArg<num> instances;

  @internal
  Map<String, Object?> encode() => {'instances': instances.toTfJson()};
}

/// Typed helper for the `vpc_access` block of
/// `google_app_engine_standard_app_version` (derived from provider schema).
@immutable
final class AppEngineStandardAppVersionVpcAccess {
  const AppEngineStandardAppVersionVpcAccess({
    this.vpcEgress,
    this.networkInterfaces,
  });

  final AppEngineStandardAppVersionVpcEgress? vpcEgress;

  final List<AppEngineStandardAppVersionNetworkInterfaces>? networkInterfaces;

  @internal
  Map<String, Object?> encode() => {
    'vpc_egress': ?vpcEgress?.toTfJson(),
    if (networkInterfaces != null)
      'network_interfaces': [for (final e in networkInterfaces!) e.encode()],
  };
}

/// `vpc_egress` — derived from the provider schema description.
extension type const AppEngineStandardAppVersionVpcEgress._(TfArg<String> _)
    implements TfArg<String> {
  AppEngineStandardAppVersionVpcEgress.variable(String name)
    : this._(TfArg.variable(name));
  AppEngineStandardAppVersionVpcEgress.expression(String template)
    : this._(TfArg.expression(template));
  const AppEngineStandardAppVersionVpcEgress.arg(TfArg<String> arg)
    : this._(arg);

  static const allTraffic = AppEngineStandardAppVersionVpcEgress._(
    TfArgLiteral('ALL_TRAFFIC'),
  );
  static const privateIpRanges = AppEngineStandardAppVersionVpcEgress._(
    TfArgLiteral('PRIVATE_IP_RANGES'),
  );

  static const List<AppEngineStandardAppVersionVpcEgress> values = [
    allTraffic,
    privateIpRanges,
  ];
}

/// Typed helper for the `vpc_access.network_interfaces` block of
/// `google_app_engine_standard_app_version` (derived from provider schema).
@immutable
final class AppEngineStandardAppVersionNetworkInterfaces {
  const AppEngineStandardAppVersionNetworkInterfaces({
    this.network,
    this.subnetwork,
    this.tags,
  });

  final RefTo<GoogleComputeNetwork>? network;

  final RefTo<GoogleComputeSubnetwork>? subnetwork;

  final TfArg<List<String>>? tags;

  @internal
  Map<String, Object?> encode() => {
    'network': ?network?.encodeAs('id').toTfJson(),
    'subnetwork': ?subnetwork?.encodeAs('id').toTfJson(),
    'tags': ?tags?.toTfJson(),
  };
}

/// Typed helper for the `vpc_access_connector` block of
/// `google_app_engine_standard_app_version` (derived from provider schema).
@immutable
final class AppEngineStandardAppVersionVpcAccessConnector {
  const AppEngineStandardAppVersionVpcAccessConnector({
    this.egressSetting,
    required this.name,
  });

  final AppEngineStandardAppVersionEgressSetting? egressSetting;

  final RefTo<GoogleVpcAccessConnector> name;

  @internal
  Map<String, Object?> encode() => {
    'egress_setting': ?egressSetting?.toTfJson(),
    'name': name.encodeAs('id').toTfJson(),
  };
}

/// `egress_setting` — derived from the provider schema description.
extension type const AppEngineStandardAppVersionEgressSetting._(TfArg<String> _)
    implements TfArg<String> {
  AppEngineStandardAppVersionEgressSetting.variable(String name)
    : this._(TfArg.variable(name));
  AppEngineStandardAppVersionEgressSetting.expression(String template)
    : this._(TfArg.expression(template));
  const AppEngineStandardAppVersionEgressSetting.arg(TfArg<String> arg)
    : this._(arg);

  static const allTraffic = AppEngineStandardAppVersionEgressSetting._(
    TfArgLiteral('ALL_TRAFFIC'),
  );
  static const privateIpRanges = AppEngineStandardAppVersionEgressSetting._(
    TfArgLiteral('PRIVATE_IP_RANGES'),
  );

  static const List<AppEngineStandardAppVersionEgressSetting> values = [
    allTraffic,
    privateIpRanges,
  ];
}

/// Factory wrapper for `google_app_engine_standard_app_version`.
///
/// Standard App Version resource to create a new version of standard GAE
/// Application. Learn about the differences between the standard environment
/// and the flexible environment at
/// https://cloud.google.com/appengine/docs/the-appengine-environments.
/// Currently supporting Zip and File Containers.
final class GoogleAppEngineStandardAppVersion extends Resource {
  GoogleAppEngineStandardAppVersion(
    super.localName, {
    required TfArg<String> service,
    TfArg<String>? versionId,
    required TfArg<String> runtime,
    TfArg<String>? runtimeApiVersion,
    AppEngineStandardAppVersionInstanceClass? instanceClass,
    TfArg<Map<String, String>>? envVariables,
    List<AppEngineStandardAppVersionHandlers>? handlers,
    required AppEngineStandardAppVersionDeployment deployment,
    required AppEngineStandardAppVersionEntrypoint entrypoint,
    AppEngineStandardAppVersionScaling? scaling,
    AppEngineStandardAppVersionConnectivity? connectivity,
    AppEngineStandardAppVersionLegacyServices? legacyServices,
    TfArg<bool>? deleteServiceOnDestroy,
    TfArg<String>? deletionPolicy,
    TfArg<bool>? noopOnDestroy,
    RefTo<GoogleServiceAccount>? serviceAccount,
    TfArg<bool>? threadsafe,
    List<AppEngineStandardAppVersionInboundServices>? inboundServices,
    TfArg<String>? project,
    List<AppEngineStandardAppVersionLibraries>? libraries,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'service': service,
           'version_id': ?versionId,
           'runtime': runtime,
           'runtime_api_version': ?runtimeApiVersion,
           'instance_class': ?instanceClass,
           'env_variables': ?envVariables,
           if (handlers != null)
             'handlers': TfArg.literal([for (final e in handlers) e.encode()]),
           'deployment': TfArg.literal(deployment.encode()),
           'entrypoint': TfArg.literal(entrypoint.encode()),
           ...?scaling?.argMap,
           ...?connectivity?.argMap,
           ...?legacyServices?.argMap,
           'delete_service_on_destroy': ?deleteServiceOnDestroy,
           'deletion_policy': ?deletionPolicy,
           'noop_on_destroy': ?noopOnDestroy,
           'service_account': ?serviceAccount?.encodeAs('email'),
           'threadsafe': ?threadsafe,
           'inbound_services': ?inboundServices?.encode(),
           'project': ?project,
           if (libraries != null)
             'libraries': TfArg.literal([
               for (final e in libraries) e.encode(),
             ]),
         },
       );

  static const String tfType = 'google_app_engine_standard_app_version';

  @override
  Set<String> get sensitiveFields =>
      _googleAppEngineStandardAppVersionSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleAppEngineStandardAppVersion>`.
  RefTo<GoogleAppEngineStandardAppVersion> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `app_engine_apis` attribute.
  TfRef<bool> get appEngineApis =>
      TfRef.attribute<bool>(this, 'app_engine_apis');

  /// Reference to `app_engine_bundled_services` attribute.
  TfRef<List<String>> get appEngineBundledServices =>
      TfRef.attribute<List<String>>(this, 'app_engine_bundled_services');

  /// Reference to `delete_service_on_destroy` attribute.
  TfRef<bool> get deleteServiceOnDestroy =>
      TfRef.attribute<bool>(this, 'delete_service_on_destroy');

  /// Reference to `deletion_policy` attribute.
  TfRef<String> get deletionPolicy =>
      TfRef.attribute<String>(this, 'deletion_policy');

  /// Reference to `env_variables` attribute.
  TfRef<Map<String, String>> get envVariables =>
      TfRef.attribute<Map<String, String>>(this, 'env_variables');

  /// Reference to `inbound_services` attribute.
  TfRef<List<String>> get inboundServices =>
      TfRef.attribute<List<String>>(this, 'inbound_services');

  /// Reference to `instance_class` attribute.
  TfRef<String> get instanceClass =>
      TfRef.attribute<String>(this, 'instance_class');

  /// Reference to `noop_on_destroy` attribute.
  TfRef<bool> get noopOnDestroy =>
      TfRef.attribute<bool>(this, 'noop_on_destroy');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');

  /// Reference to `runtime` attribute.
  TfRef<String> get runtime => TfRef.attribute<String>(this, 'runtime');

  /// Reference to `runtime_api_version` attribute.
  TfRef<String> get runtimeApiVersion =>
      TfRef.attribute<String>(this, 'runtime_api_version');

  /// Reference to `service` attribute.
  TfRef<String> get service => TfRef.attribute<String>(this, 'service');

  /// Reference to `service_account` attribute.
  TfRef<String> get serviceAccount =>
      TfRef.attribute<String>(this, 'service_account');

  /// Reference to `threadsafe` attribute.
  TfRef<bool> get threadsafe => TfRef.attribute<bool>(this, 'threadsafe');

  /// Reference to `version_id` attribute.
  TfRef<String> get versionId => TfRef.attribute<String>(this, 'version_id');
}
