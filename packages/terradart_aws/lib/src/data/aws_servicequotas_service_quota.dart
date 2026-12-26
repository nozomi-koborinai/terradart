// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../servicequotas/aws_servicequotas_service_quota.dart';

/// Sensitive field paths for `aws_servicequotas_service_quota`.
const Set<String> _awsServicequotasServiceQuotaSensitive = <String>{};

/// Exactly one of `quota_code`, `quota_name` on `data.aws_servicequotas_service_quota`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.quotaCode(...)`.
sealed class DataServicequotasServiceQuotaLookup {
  const DataServicequotasServiceQuotaLookup();

  /// Sets `quota_code`.
  const factory DataServicequotasServiceQuotaLookup.quotaCode(
    TfArg<String> quotaCode,
  ) = DataServicequotasServiceQuotaLookupQuotaCode;

  /// Sets `quota_name`.
  const factory DataServicequotasServiceQuotaLookup.quotaName(
    TfArg<String> quotaName,
  ) = DataServicequotasServiceQuotaLookupQuotaName;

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

/// The [DataServicequotasServiceQuotaLookup.quotaCode] choice: sets `quota_code`.
final class DataServicequotasServiceQuotaLookupQuotaCode
    extends DataServicequotasServiceQuotaLookup {
  const DataServicequotasServiceQuotaLookupQuotaCode(this.quotaCode);

  final TfArg<String> quotaCode;

  @internal
  @override
  String get blockKey => 'quota_code';

  @internal
  @override
  Map<String, Object?> encode() => {'quota_code': quotaCode.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'quota_code': quotaCode};
}

/// The [DataServicequotasServiceQuotaLookup.quotaName] choice: sets `quota_name`.
final class DataServicequotasServiceQuotaLookupQuotaName
    extends DataServicequotasServiceQuotaLookup {
  const DataServicequotasServiceQuotaLookupQuotaName(this.quotaName);

  final TfArg<String> quotaName;

  @internal
  @override
  String get blockKey => 'quota_name';

  @internal
  @override
  Map<String, Object?> encode() => {'quota_name': quotaName.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'quota_name': quotaName};
}

/// Factory wrapper for `aws_servicequotas_service_quota`.
final class DataAwsServicequotasServiceQuota extends Data {
  DataAwsServicequotasServiceQuota(
    super.localName, {
    required DataServicequotasServiceQuotaLookup lookup,
    TfArg<String>? region,
    required TfArg<String> serviceCode,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           ...lookup.argMap,
           'region': ?region,
           'service_code': serviceCode,
         },
       );

  static const String tfType = 'aws_servicequotas_service_quota';

  @override
  Set<String> get sensitiveFields => _awsServicequotasServiceQuotaSensitive;

  /// A reference to the `aws_servicequotas_service_quota` this data source reads, for
  /// arguments typed `RefTo<AwsServicequotasServiceQuota>`.
  RefTo<AwsServicequotasServiceQuota> get ref =>
      refAs<AwsServicequotasServiceQuota>();

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `adjustable` attribute.
  TfRef<bool> get adjustable => TfRef.attribute<bool>(this, 'adjustable');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `default_value` attribute.
  TfRef<num> get defaultValue => TfRef.attribute<num>(this, 'default_value');

  /// Reference to `global_quota` attribute.
  TfRef<bool> get globalQuota => TfRef.attribute<bool>(this, 'global_quota');

  /// Reference to `service_name` attribute.
  TfRef<String> get serviceName =>
      TfRef.attribute<String>(this, 'service_name');

  /// Reference to `usage_metric` attribute.
  TfRef<List<Map<String, Object?>>> get usageMetric =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'usage_metric');

  /// Reference to `value` attribute.
  TfRef<num> get value => TfRef.attribute<num>(this, 'value');

  /// Reference to `quota_code` attribute.
  TfRef<String> get quotaCode => TfRef.attribute<String>(this, 'quota_code');

  /// Reference to `quota_name` attribute.
  TfRef<String> get quotaName => TfRef.attribute<String>(this, 'quota_name');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `service_code` attribute.
  TfRef<String> get serviceCode =>
      TfRef.attribute<String>(this, 'service_code');
}
