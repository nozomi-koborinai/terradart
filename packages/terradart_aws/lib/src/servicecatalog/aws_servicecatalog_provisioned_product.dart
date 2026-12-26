// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../servicecatalog/aws_servicecatalog_product.dart'
    show AwsServicecatalogProduct;
import '../servicecatalog/aws_servicecatalog_provisioning_artifact.dart'
    show AwsServicecatalogProvisioningArtifact;

/// Sensitive field paths for `aws_servicecatalog_provisioned_product`.
const Set<String> _awsServicecatalogProvisionedProductSensitive = <String>{};

/// Servicecatalog Provisioned Product Accept enum for `accept_language`.
extension type const ServicecatalogProvisionedProductAcceptLanguage._(
  TfArg<String> _
)
    implements TfArg<String> {
  ServicecatalogProvisionedProductAcceptLanguage.variable(String name)
    : this._(TfArg.variable(name));
  ServicecatalogProvisionedProductAcceptLanguage.expression(String template)
    : this._(TfArg.expression(template));
  const ServicecatalogProvisionedProductAcceptLanguage.arg(TfArg<String> arg)
    : this._(arg);

  static const en = ServicecatalogProvisionedProductAcceptLanguage._(
    TfArgLiteral('en'),
  );
  static const jp = ServicecatalogProvisionedProductAcceptLanguage._(
    TfArgLiteral('jp'),
  );
  static const zh = ServicecatalogProvisionedProductAcceptLanguage._(
    TfArgLiteral('zh'),
  );

  static const List<ServicecatalogProvisionedProductAcceptLanguage> values = [
    en,
    jp,
    zh,
  ];
}

/// Exactly one of `product_id`, `product_name` on `aws_servicecatalog_provisioned_product`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.productId(...)`.
sealed class ServicecatalogProvisionedProductIdentifier {
  const ServicecatalogProvisionedProductIdentifier();

  /// Sets `product_id`.
  const factory ServicecatalogProvisionedProductIdentifier.productId(
    RefTo<AwsServicecatalogProduct> productId,
  ) = ServicecatalogProvisionedProductIdentifierProductId;

  /// Sets `product_name`.
  const factory ServicecatalogProvisionedProductIdentifier.productName(
    RefTo<AwsServicecatalogProduct> productName,
  ) = ServicecatalogProvisionedProductIdentifierProductName;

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

/// The [ServicecatalogProvisionedProductIdentifier.productId] choice: sets `product_id`.
final class ServicecatalogProvisionedProductIdentifierProductId
    extends ServicecatalogProvisionedProductIdentifier {
  const ServicecatalogProvisionedProductIdentifierProductId(this.productId);

  final RefTo<AwsServicecatalogProduct> productId;

  @internal
  @override
  String get blockKey => 'product_id';

  @internal
  @override
  Map<String, Object?> encode() => {
    'product_id': productId.encodeAs('id').toTfJson(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'product_id': productId.encodeAs('id'),
  };
}

/// The [ServicecatalogProvisionedProductIdentifier.productName] choice: sets `product_name`.
final class ServicecatalogProvisionedProductIdentifierProductName
    extends ServicecatalogProvisionedProductIdentifier {
  const ServicecatalogProvisionedProductIdentifierProductName(this.productName);

  final RefTo<AwsServicecatalogProduct> productName;

  @internal
  @override
  String get blockKey => 'product_name';

  @internal
  @override
  Map<String, Object?> encode() => {
    'product_name': productName.encodeAs('name').toTfJson(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'product_name': productName.encodeAs('name'),
  };
}

/// Exactly one of `provisioning_artifact_id`, `provisioning_artifact_name` on `aws_servicecatalog_provisioned_product`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.provisioningArtifactId(...)`.
sealed class ServicecatalogProvisionedProductProvisioningArtifact {
  const ServicecatalogProvisionedProductProvisioningArtifact();

  /// Sets `provisioning_artifact_id`.
  const factory ServicecatalogProvisionedProductProvisioningArtifact.provisioningArtifactId(
    RefTo<AwsServicecatalogProvisioningArtifact> provisioningArtifactId,
  ) = ServicecatalogProvisionedProductProvisioningArtifactId;

  /// Sets `provisioning_artifact_name`.
  const factory ServicecatalogProvisionedProductProvisioningArtifact.provisioningArtifactName(
    TfArg<String> provisioningArtifactName,
  ) = ServicecatalogProvisionedProductProvisioningArtifactName;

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

/// The [ServicecatalogProvisionedProductProvisioningArtifact.provisioningArtifactId] choice: sets `provisioning_artifact_id`.
final class ServicecatalogProvisionedProductProvisioningArtifactId
    extends ServicecatalogProvisionedProductProvisioningArtifact {
  const ServicecatalogProvisionedProductProvisioningArtifactId(
    this.provisioningArtifactId,
  );

  final RefTo<AwsServicecatalogProvisioningArtifact> provisioningArtifactId;

  @internal
  @override
  String get blockKey => 'provisioning_artifact_id';

  @internal
  @override
  Map<String, Object?> encode() => {
    'provisioning_artifact_id': provisioningArtifactId
        .encodeAs('provisioning_artifact_id')
        .toTfJson(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'provisioning_artifact_id': provisioningArtifactId.encodeAs(
      'provisioning_artifact_id',
    ),
  };
}

/// The [ServicecatalogProvisionedProductProvisioningArtifact.provisioningArtifactName] choice: sets `provisioning_artifact_name`.
final class ServicecatalogProvisionedProductProvisioningArtifactName
    extends ServicecatalogProvisionedProductProvisioningArtifact {
  const ServicecatalogProvisionedProductProvisioningArtifactName(
    this.provisioningArtifactName,
  );

  final TfArg<String> provisioningArtifactName;

  @internal
  @override
  String get blockKey => 'provisioning_artifact_name';

  @internal
  @override
  Map<String, Object?> encode() => {
    'provisioning_artifact_name': provisioningArtifactName.toTfJson(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'provisioning_artifact_name': provisioningArtifactName,
  };
}

/// At most one of `path_id`, `path_name` on `aws_servicecatalog_provisioned_product`: the provider rejects
/// more than one, so each variant sets one of them and a
/// null choice sets none.
///
/// Pick one with a dot shorthand: `.pathId(...)`.
sealed class ServicecatalogProvisionedProductPath {
  const ServicecatalogProvisionedProductPath();

  /// Sets `path_id`.
  const factory ServicecatalogProvisionedProductPath.pathId(
    TfArg<String> pathId,
  ) = ServicecatalogProvisionedProductPathId;

  /// Sets `path_name`.
  const factory ServicecatalogProvisionedProductPath.pathName(
    TfArg<String> pathName,
  ) = ServicecatalogProvisionedProductPathName;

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

/// The [ServicecatalogProvisionedProductPath.pathId] choice: sets `path_id`.
final class ServicecatalogProvisionedProductPathId
    extends ServicecatalogProvisionedProductPath {
  const ServicecatalogProvisionedProductPathId(this.pathId);

  final TfArg<String> pathId;

  @internal
  @override
  String get blockKey => 'path_id';

  @internal
  @override
  Map<String, Object?> encode() => {'path_id': pathId.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'path_id': pathId};
}

/// The [ServicecatalogProvisionedProductPath.pathName] choice: sets `path_name`.
final class ServicecatalogProvisionedProductPathName
    extends ServicecatalogProvisionedProductPath {
  const ServicecatalogProvisionedProductPathName(this.pathName);

  final TfArg<String> pathName;

  @internal
  @override
  String get blockKey => 'path_name';

  @internal
  @override
  Map<String, Object?> encode() => {'path_name': pathName.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'path_name': pathName};
}

/// Typed helper for the `provisioning_parameters` block of
/// `aws_servicecatalog_provisioned_product` (derived from provider schema).
@immutable
final class ServicecatalogProvisionedProductProvisioningParameters {
  const ServicecatalogProvisionedProductProvisioningParameters({
    required this.key,
    this.usePreviousValue,
    this.value,
  });

  final TfArg<String> key;

  final TfArg<bool>? usePreviousValue;

  final TfArg<String>? value;

  @internal
  Map<String, Object?> encode() => {
    'key': key.toTfJson(),
    'use_previous_value': ?usePreviousValue?.toTfJson(),
    'value': ?value?.toTfJson(),
  };
}

/// Typed helper for the `stack_set_provisioning_preferences` block of
/// `aws_servicecatalog_provisioned_product` (derived from provider schema).
@immutable
final class ServicecatalogProvisionedProductStackSetProvisioningPreferences {
  const ServicecatalogProvisionedProductStackSetProvisioningPreferences({
    this.accounts,
    required this.failureTolerance,
    required this.maxConcurrency,
    this.regions,
  });

  final TfArg<List<String>>? accounts;

  final ServicecatalogProvisionedProductFailureTolerance failureTolerance;

  final ServicecatalogProvisionedProductMaxConcurrency maxConcurrency;

  final TfArg<List<String>>? regions;

  @internal
  Map<String, Object?> encode() => {
    'accounts': ?accounts?.toTfJson(),
    ...failureTolerance.encode(),
    ...maxConcurrency.encode(),
    'regions': ?regions?.toTfJson(),
  };
}

/// Exactly one of `failure_tolerance_count`, `failure_tolerance_percentage` on the `stack_set_provisioning_preferences` block of `aws_servicecatalog_provisioned_product`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.failureToleranceCount(...)`.
sealed class ServicecatalogProvisionedProductFailureTolerance {
  const ServicecatalogProvisionedProductFailureTolerance();

  /// Sets `failure_tolerance_count`.
  const factory ServicecatalogProvisionedProductFailureTolerance.failureToleranceCount(
    TfArg<num> failureToleranceCount,
  ) = ServicecatalogProvisionedProductFailureToleranceCount;

  /// Sets `failure_tolerance_percentage`.
  const factory ServicecatalogProvisionedProductFailureTolerance.failureTolerancePercentage(
    TfArg<num> failureTolerancePercentage,
  ) = ServicecatalogProvisionedProductFailureTolerancePercentage;

  /// The Terraform argument this choice sets.
  @internal
  String get blockKey;

  @internal
  Map<String, Object?> encode();
}

/// The [ServicecatalogProvisionedProductFailureTolerance.failureToleranceCount] choice: sets `failure_tolerance_count`.
final class ServicecatalogProvisionedProductFailureToleranceCount
    extends ServicecatalogProvisionedProductFailureTolerance {
  const ServicecatalogProvisionedProductFailureToleranceCount(
    this.failureToleranceCount,
  );

  final TfArg<num> failureToleranceCount;

  @internal
  @override
  String get blockKey => 'failure_tolerance_count';

  @internal
  @override
  Map<String, Object?> encode() => {
    'failure_tolerance_count': failureToleranceCount.toTfJson(),
  };
}

/// The [ServicecatalogProvisionedProductFailureTolerance.failureTolerancePercentage] choice: sets `failure_tolerance_percentage`.
final class ServicecatalogProvisionedProductFailureTolerancePercentage
    extends ServicecatalogProvisionedProductFailureTolerance {
  const ServicecatalogProvisionedProductFailureTolerancePercentage(
    this.failureTolerancePercentage,
  );

  final TfArg<num> failureTolerancePercentage;

  @internal
  @override
  String get blockKey => 'failure_tolerance_percentage';

  @internal
  @override
  Map<String, Object?> encode() => {
    'failure_tolerance_percentage': failureTolerancePercentage.toTfJson(),
  };
}

/// Exactly one of `max_concurrency_count`, `max_concurrency_percentage` on the `stack_set_provisioning_preferences` block of `aws_servicecatalog_provisioned_product`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.maxConcurrencyCount(...)`.
sealed class ServicecatalogProvisionedProductMaxConcurrency {
  const ServicecatalogProvisionedProductMaxConcurrency();

  /// Sets `max_concurrency_count`.
  const factory ServicecatalogProvisionedProductMaxConcurrency.maxConcurrencyCount(
    TfArg<num> maxConcurrencyCount,
  ) = ServicecatalogProvisionedProductMaxConcurrencyCount;

  /// Sets `max_concurrency_percentage`.
  const factory ServicecatalogProvisionedProductMaxConcurrency.maxConcurrencyPercentage(
    TfArg<num> maxConcurrencyPercentage,
  ) = ServicecatalogProvisionedProductMaxConcurrencyPercentage;

  /// The Terraform argument this choice sets.
  @internal
  String get blockKey;

  @internal
  Map<String, Object?> encode();
}

/// The [ServicecatalogProvisionedProductMaxConcurrency.maxConcurrencyCount] choice: sets `max_concurrency_count`.
final class ServicecatalogProvisionedProductMaxConcurrencyCount
    extends ServicecatalogProvisionedProductMaxConcurrency {
  const ServicecatalogProvisionedProductMaxConcurrencyCount(
    this.maxConcurrencyCount,
  );

  final TfArg<num> maxConcurrencyCount;

  @internal
  @override
  String get blockKey => 'max_concurrency_count';

  @internal
  @override
  Map<String, Object?> encode() => {
    'max_concurrency_count': maxConcurrencyCount.toTfJson(),
  };
}

/// The [ServicecatalogProvisionedProductMaxConcurrency.maxConcurrencyPercentage] choice: sets `max_concurrency_percentage`.
final class ServicecatalogProvisionedProductMaxConcurrencyPercentage
    extends ServicecatalogProvisionedProductMaxConcurrency {
  const ServicecatalogProvisionedProductMaxConcurrencyPercentage(
    this.maxConcurrencyPercentage,
  );

  final TfArg<num> maxConcurrencyPercentage;

  @internal
  @override
  String get blockKey => 'max_concurrency_percentage';

  @internal
  @override
  Map<String, Object?> encode() => {
    'max_concurrency_percentage': maxConcurrencyPercentage.toTfJson(),
  };
}

/// Factory wrapper for `aws_servicecatalog_provisioned_product`.
final class AwsServicecatalogProvisionedProduct extends Resource {
  AwsServicecatalogProvisionedProduct(
    super.localName, {
    ServicecatalogProvisionedProductAcceptLanguage? acceptLanguage,
    TfArg<bool>? ignoreErrors,
    required TfArg<String> name,
    TfArg<List<String>>? notificationArns,
    ServicecatalogProvisionedProductPath? path,
    required ServicecatalogProvisionedProductIdentifier identifier,
    required ServicecatalogProvisionedProductProvisioningArtifact
    provisioningArtifact,
    TfArg<String>? region,
    TfArg<bool>? retainPhysicalResources,
    TfArg<Map<String, String>>? tags,
    List<ServicecatalogProvisionedProductProvisioningParameters>?
    provisioningParameters,
    ServicecatalogProvisionedProductStackSetProvisioningPreferences?
    stackSetProvisioningPreferences,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'accept_language': ?acceptLanguage,
           'ignore_errors': ?ignoreErrors,
           'name': name,
           'notification_arns': ?notificationArns,
           ...?path?.argMap,
           ...identifier.argMap,
           ...provisioningArtifact.argMap,
           'region': ?region,
           'retain_physical_resources': ?retainPhysicalResources,
           'tags': ?tags,
           if (provisioningParameters != null)
             'provisioning_parameters': TfArg.literal([
               for (final e in provisioningParameters) e.encode(),
             ]),
           if (stackSetProvisioningPreferences != null)
             'stack_set_provisioning_preferences': TfArg.literal(
               stackSetProvisioningPreferences.encode(),
             ),
         },
       );

  static const String tfType = 'aws_servicecatalog_provisioned_product';

  @override
  Set<String> get sensitiveFields =>
      _awsServicecatalogProvisionedProductSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsServicecatalogProvisionedProduct>`.
  RefTo<AwsServicecatalogProvisionedProduct> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `cloudwatch_dashboard_names` attribute.
  TfRef<List<String>> get cloudwatchDashboardNames =>
      TfRef.attribute<List<String>>(this, 'cloudwatch_dashboard_names');

  /// Reference to `created_time` attribute.
  TfRef<String> get createdTime =>
      TfRef.attribute<String>(this, 'created_time');

  /// Reference to `last_provisioning_record_id` attribute.
  TfRef<String> get lastProvisioningRecordId =>
      TfRef.attribute<String>(this, 'last_provisioning_record_id');

  /// Reference to `last_record_id` attribute.
  TfRef<String> get lastRecordId =>
      TfRef.attribute<String>(this, 'last_record_id');

  /// Reference to `last_successful_provisioning_record_id` attribute.
  TfRef<String> get lastSuccessfulProvisioningRecordId =>
      TfRef.attribute<String>(this, 'last_successful_provisioning_record_id');

  /// Reference to `launch_role_arn` attribute.
  TfRef<String> get launchRoleArn =>
      TfRef.attribute<String>(this, 'launch_role_arn');

  /// Reference to `outputs` attribute.
  TfRef<List<Map<String, Object?>>> get outputs =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'outputs');

  /// Reference to `status` attribute.
  TfRef<String> get status => TfRef.attribute<String>(this, 'status');

  /// Reference to `status_message` attribute.
  TfRef<String> get statusMessage =>
      TfRef.attribute<String>(this, 'status_message');

  /// Reference to `type` attribute.
  TfRef<String> get type => TfRef.attribute<String>(this, 'type');

  /// Reference to `accept_language` attribute.
  TfRef<String> get acceptLanguage =>
      TfRef.attribute<String>(this, 'accept_language');

  /// Reference to `ignore_errors` attribute.
  TfRef<bool> get ignoreErrors => TfRef.attribute<bool>(this, 'ignore_errors');

  /// Reference to `notification_arns` attribute.
  TfRef<List<String>> get notificationArns =>
      TfRef.attribute<List<String>>(this, 'notification_arns');

  /// Reference to `path_id` attribute.
  TfRef<String> get pathId => TfRef.attribute<String>(this, 'path_id');

  /// Reference to `path_name` attribute.
  TfRef<String> get pathName => TfRef.attribute<String>(this, 'path_name');

  /// Reference to `product_id` attribute.
  TfRef<String> get productId => TfRef.attribute<String>(this, 'product_id');

  /// Reference to `product_name` attribute.
  TfRef<String> get productName =>
      TfRef.attribute<String>(this, 'product_name');

  /// Reference to `provisioning_artifact_id` attribute.
  TfRef<String> get provisioningArtifactId =>
      TfRef.attribute<String>(this, 'provisioning_artifact_id');

  /// Reference to `provisioning_artifact_name` attribute.
  TfRef<String> get provisioningArtifactName =>
      TfRef.attribute<String>(this, 'provisioning_artifact_name');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `retain_physical_resources` attribute.
  TfRef<bool> get retainPhysicalResources =>
      TfRef.attribute<bool>(this, 'retain_physical_resources');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');
}
