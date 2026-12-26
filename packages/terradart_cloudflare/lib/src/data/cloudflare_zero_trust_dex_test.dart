// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../account/cloudflare_account.dart' show CloudflareAccount;
import '../zero_trust/cloudflare_zero_trust_dex_test.dart';

/// Sensitive field paths for `cloudflare_zero_trust_dex_test`.
const Set<String> _cloudflareZeroTrustDexTestSensitive = <String>{};

/// Exactly one of `dex_test_id`, `filter` on `data.cloudflare_zero_trust_dex_test`: the provider rejects
/// none and more than one, so each variant sets one of them.
///
/// Pick one with a dot shorthand: `.dexTestId(...)`.
sealed class DataZeroTrustDexTestLookup {
  const DataZeroTrustDexTestLookup();

  /// Sets `dex_test_id`.
  const factory DataZeroTrustDexTestLookup.dexTestId(TfArg<String> dexTestId) =
      DataZeroTrustDexTestLookupDexTestId;

  /// Sets `filter`.
  const factory DataZeroTrustDexTestLookup.filter(
    DataZeroTrustDexTestFilter filter,
  ) = DataZeroTrustDexTestLookupFilter;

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

/// The [DataZeroTrustDexTestLookup.dexTestId] choice: sets `dex_test_id`.
final class DataZeroTrustDexTestLookupDexTestId
    extends DataZeroTrustDexTestLookup {
  const DataZeroTrustDexTestLookupDexTestId(this.dexTestId);

  final TfArg<String> dexTestId;

  @internal
  @override
  String get blockKey => 'dex_test_id';

  @internal
  @override
  Map<String, Object?> encode() => {'dex_test_id': dexTestId.toTfJson()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {'dex_test_id': dexTestId};
}

/// The [DataZeroTrustDexTestLookup.filter] choice: sets `filter`.
final class DataZeroTrustDexTestLookupFilter
    extends DataZeroTrustDexTestLookup {
  const DataZeroTrustDexTestLookupFilter(this.filter);

  final DataZeroTrustDexTestFilter filter;

  @internal
  @override
  String get blockKey => 'filter';

  @internal
  @override
  Map<String, Object?> encode() => {'filter': filter.encode()};

  @internal
  @override
  Map<String, TfArg<Object?>> get argMap => {
    'filter': TfArg.literal(filter.encode()),
  };
}

/// Typed helper for the `filter` block of
/// `cloudflare_zero_trust_dex_test` (derived from provider schema).
@immutable
final class DataZeroTrustDexTestFilter {
  const DataZeroTrustDexTestFilter({this.kind, this.testName});

  final DataZeroTrustDexTestKind? kind;

  final TfArg<String>? testName;

  @internal
  Map<String, Object?> encode() => {
    'kind': ?kind?.toTfJson(),
    'test_name': ?testName?.toTfJson(),
  };
}

/// `kind` — derived from the provider schema description.
extension type const DataZeroTrustDexTestKind._(TfArg<String> _)
    implements TfArg<String> {
  DataZeroTrustDexTestKind.variable(String name) : this._(TfArg.variable(name));
  DataZeroTrustDexTestKind.expression(String template)
    : this._(TfArg.expression(template));
  const DataZeroTrustDexTestKind.arg(TfArg<String> arg) : this._(arg);

  static const http = DataZeroTrustDexTestKind._(TfArgLiteral('http'));
  static const traceroute = DataZeroTrustDexTestKind._(
    TfArgLiteral('traceroute'),
  );

  static const List<DataZeroTrustDexTestKind> values = [http, traceroute];
}

/// Typed helper for the `target_policies` block of
/// `cloudflare_zero_trust_dex_test` (derived from provider schema).
@immutable
final class DataZeroTrustDexTestTargetPolicies {
  const DataZeroTrustDexTestTargetPolicies();

  @internal
  Map<String, Object?> encode() => {};
}

/// Factory wrapper for `cloudflare_zero_trust_dex_test`.
///
/// Accepted Permissions
///
/// - `Cloudflare DEX Read` - `Cloudflare DEX Write` - `Zero Trust Read` - `Zero
/// Trust Report`
final class DataCloudflareZeroTrustDexTest extends Data {
  DataCloudflareZeroTrustDexTest(
    super.localName, {
    RefTo<CloudflareAccount>? accountId,
    required DataZeroTrustDexTestLookup lookup,
    List<DataZeroTrustDexTestTargetPolicies>? targetPolicies,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'account_id': ?accountId?.encodeAs('id'),
           ...lookup.argMap,
           if (targetPolicies != null)
             'target_policies': TfArg.literal([
               for (final e in targetPolicies) e.encode(),
             ]),
         },
       );

  static const String tfType = 'cloudflare_zero_trust_dex_test';

  @override
  Set<String> get sensitiveFields => _cloudflareZeroTrustDexTestSensitive;

  /// A reference to the `cloudflare_zero_trust_dex_test` this data source reads, for
  /// arguments typed `RefTo<CloudflareZeroTrustDexTest>`.
  RefTo<CloudflareZeroTrustDexTest> get ref =>
      refAs<CloudflareZeroTrustDexTest>();

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `created` attribute.
  TfRef<String> get created => TfRef.attribute<String>(this, 'created');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `enabled` attribute.
  TfRef<bool> get enabled => TfRef.attribute<bool>(this, 'enabled');

  /// Reference to `interval` attribute.
  TfRef<String> get interval => TfRef.attribute<String>(this, 'interval');

  /// Reference to `targeted` attribute.
  TfRef<bool> get targeted => TfRef.attribute<bool>(this, 'targeted');

  /// Reference to `test_id` attribute.
  TfRef<String> get testId => TfRef.attribute<String>(this, 'test_id');

  /// Reference to `updated` attribute.
  TfRef<String> get updated => TfRef.attribute<String>(this, 'updated');

  /// Reference to `account_id` attribute.
  TfRef<String> get accountId => TfRef.attribute<String>(this, 'account_id');

  /// Reference to `dex_test_id` attribute.
  TfRef<String> get dexTestId => TfRef.attribute<String>(this, 'dex_test_id');
}
