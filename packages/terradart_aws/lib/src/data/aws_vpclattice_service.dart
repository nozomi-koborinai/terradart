// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../vpclattice/aws_vpclattice_service.dart';

/// Sensitive field paths for `aws_vpclattice_service`.
const Set<String> _awsVpclatticeServiceSensitive = <String>{};

/// Exactly one of `name`, `service_identifier` on `data.aws_vpclattice_service`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.name(...)`.
sealed class DataVpclatticeServiceLookup {
  const DataVpclatticeServiceLookup();

  /// Sets `name`.
  const factory DataVpclatticeServiceLookup.name(TfArg<String> name) =
      DataVpclatticeServiceLookupName;

  /// Sets `service_identifier`.
  const factory DataVpclatticeServiceLookup.serviceIdentifier(
    TfArg<String> serviceIdentifier,
  ) = DataVpclatticeServiceLookupServiceIdentifier;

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

/// The [DataVpclatticeServiceLookup.name] choice: sets `name`.
final class DataVpclatticeServiceLookupName
    extends DataVpclatticeServiceLookup {
  const DataVpclatticeServiceLookupName(this.name);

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

/// The [DataVpclatticeServiceLookup.serviceIdentifier] choice: sets `service_identifier`.
final class DataVpclatticeServiceLookupServiceIdentifier
    extends DataVpclatticeServiceLookup {
  const DataVpclatticeServiceLookupServiceIdentifier(this.serviceIdentifier);

  final TfArg<String> serviceIdentifier;

  @internal
  @override
  String get blockKey => 'service_identifier';

  @internal
  @override
  Map<String, Object?> encode() => {
    'service_identifier': serviceIdentifier.toTfJson(),
  };

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'service_identifier': serviceIdentifier,
  };
}

/// Factory wrapper for `aws_vpclattice_service`.
final class DataAwsVpclatticeService extends Data {
  DataAwsVpclatticeService(
    super.localName, {
    required DataVpclatticeServiceLookup lookup,
    TfArg<String>? region,
    TfArg<Map<String, String>>? tags,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {...lookup.argMap, 'region': ?region, 'tags': ?tags},
       );

  static const String tfType = 'aws_vpclattice_service';

  @override
  Set<String> get sensitiveFields => _awsVpclatticeServiceSensitive;

  /// A reference to the `aws_vpclattice_service` this data source reads, for
  /// arguments typed `RefTo<AwsVpclatticeService>`.
  RefTo<AwsVpclatticeService> get ref => refAs<AwsVpclatticeService>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `auth_type` attribute.
  TfRef<String> get authType => TfRef.attribute<String>(this, 'auth_type');

  /// Reference to `certificate_arn` attribute.
  TfRef<String> get certificateArn =>
      TfRef.attribute<String>(this, 'certificate_arn');

  /// Reference to `custom_domain_name` attribute.
  TfRef<String> get customDomainName =>
      TfRef.attribute<String>(this, 'custom_domain_name');

  /// Reference to `dns_entry` attribute.
  TfRef<List<Map<String, Object?>>> get dnsEntry =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'dns_entry');

  /// Reference to `idle_timeout_seconds` attribute.
  TfRef<num> get idleTimeoutSeconds =>
      TfRef.attribute<num>(this, 'idle_timeout_seconds');

  /// Reference to `status` attribute.
  TfRef<String> get status => TfRef.attribute<String>(this, 'status');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `service_identifier` attribute.
  TfRef<String> get serviceIdentifier =>
      TfRef.attribute<String>(this, 'service_identifier');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');
}
