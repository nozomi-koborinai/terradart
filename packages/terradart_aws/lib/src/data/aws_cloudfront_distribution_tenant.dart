// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../cloudfront/aws_cloudfront_distribution_tenant.dart';

/// Sensitive field paths for `aws_cloudfront_distribution_tenant`.
const Set<String> _awsCloudfrontDistributionTenantSensitive = <String>{};

/// Exactly one of `arn`, `domain`, `id`, `name` on `data.aws_cloudfront_distribution_tenant`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.arn(...)`.
sealed class DataCloudfrontDistributionTenantLookup {
  const DataCloudfrontDistributionTenantLookup();

  /// Sets `arn`.
  const factory DataCloudfrontDistributionTenantLookup.arn(TfArg<String> arn) =
      DataCloudfrontDistributionTenantLookupArn;

  /// Sets `domain`.
  const factory DataCloudfrontDistributionTenantLookup.domain(
    TfArg<String> domain,
  ) = DataCloudfrontDistributionTenantLookupDomain;

  /// Sets `id`.
  const factory DataCloudfrontDistributionTenantLookup.id(TfArg<String> id) =
      DataCloudfrontDistributionTenantLookupId;

  /// Sets `name`.
  const factory DataCloudfrontDistributionTenantLookup.name(
    TfArg<String> name,
  ) = DataCloudfrontDistributionTenantLookupName;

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

/// The [DataCloudfrontDistributionTenantLookup.arn] choice: sets `arn`.
final class DataCloudfrontDistributionTenantLookupArn
    extends DataCloudfrontDistributionTenantLookup {
  const DataCloudfrontDistributionTenantLookupArn(this.arn);

  final TfArg<String> arn;

  @internal
  @override
  String get blockKey => 'arn';

  @internal
  @override
  Map<String, Object?> encode() => {'arn': arn.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'arn': arn};
}

/// The [DataCloudfrontDistributionTenantLookup.domain] choice: sets `domain`.
final class DataCloudfrontDistributionTenantLookupDomain
    extends DataCloudfrontDistributionTenantLookup {
  const DataCloudfrontDistributionTenantLookupDomain(this.domain);

  final TfArg<String> domain;

  @internal
  @override
  String get blockKey => 'domain';

  @internal
  @override
  Map<String, Object?> encode() => {'domain': domain.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'domain': domain};
}

/// The [DataCloudfrontDistributionTenantLookup.id] choice: sets `id`.
final class DataCloudfrontDistributionTenantLookupId
    extends DataCloudfrontDistributionTenantLookup {
  const DataCloudfrontDistributionTenantLookupId(this.id);

  final TfArg<String> id;

  @internal
  @override
  String get blockKey => 'id';

  @internal
  @override
  Map<String, Object?> encode() => {'id': id.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'id': id};
}

/// The [DataCloudfrontDistributionTenantLookup.name] choice: sets `name`.
final class DataCloudfrontDistributionTenantLookupName
    extends DataCloudfrontDistributionTenantLookup {
  const DataCloudfrontDistributionTenantLookupName(this.name);

  final TfArg<String> name;

  @internal
  @override
  String get blockKey => 'name';

  @internal
  @override
  Map<String, Object?> encode() => {'name': name.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'name': name};
}

/// Factory wrapper for `aws_cloudfront_distribution_tenant`.
final class DataAwsCloudfrontDistributionTenant extends Data {
  DataAwsCloudfrontDistributionTenant(
    super.localName, {
    required DataCloudfrontDistributionTenantLookup lookup,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(terraformType: tfType, argMap: {...lookup.argMap});

  static const String tfType = 'aws_cloudfront_distribution_tenant';

  @override
  Set<String> get sensitiveFields => _awsCloudfrontDistributionTenantSensitive;

  /// A reference to the `aws_cloudfront_distribution_tenant` this data source reads, for
  /// arguments typed `RefTo<AwsCloudfrontDistributionTenant>`.
  RefTo<AwsCloudfrontDistributionTenant> get ref =>
      refAs<AwsCloudfrontDistributionTenant>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `connection_group_id` attribute.
  TfRef<String> get connectionGroupId =>
      TfRef.attribute<String>(this, 'connection_group_id');

  /// Reference to `customizations` attribute.
  TfRef<List<Map<String, Object?>>> get customizations =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'customizations');

  /// Reference to `distribution_id` attribute.
  TfRef<String> get distributionId =>
      TfRef.attribute<String>(this, 'distribution_id');

  /// Reference to `domains` attribute.
  TfRef<List<Map<String, Object?>>> get domains =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'domains');

  /// Reference to `enabled` attribute.
  TfRef<bool> get enabled => TfRef.attribute<bool>(this, 'enabled');

  /// Reference to `etag` attribute.
  TfRef<String> get etag => TfRef.attribute<String>(this, 'etag');

  /// Reference to `managed_certificate_request` attribute.
  TfRef<List<Map<String, Object?>>> get managedCertificateRequest =>
      TfRef.attribute<List<Map<String, Object?>>>(
        this,
        'managed_certificate_request',
      );

  /// Reference to `parameters` attribute.
  TfRef<List<Map<String, Object?>>> get parameters =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'parameters');

  /// Reference to `status` attribute.
  TfRef<String> get status => TfRef.attribute<String>(this, 'status');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `domain` attribute.
  TfRef<String> get domain => TfRef.attribute<String>(this, 'domain');
}
